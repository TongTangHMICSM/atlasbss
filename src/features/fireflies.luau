-- Night-time firefly round tracker and farmer.
--
-- A round moves through three observable stages per flower:
--   1. landing: a firefly is sitting on a sparkling flower. Collect pollen
--      there until it rises.
--   2. chased: it flew up and leaves a spark / reward token on that flower.
--      Stay with the flower and collect that token too.
--   3. done: the spark was collected (or the effect vanished). Once every
--      firefly in the field has finished, move to the field with fresh
--      landings. A Moon Charm reward token is always picked up immediately.
const Services = require("@s/services")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items
const FlowersToggle = require("@s/listeners/events/flowers")

const Lighting = Services.Lighting

-- How long a chased flower can wait for its scrap/spark token to appear.
const REWARD_WAIT = 8
-- Tokens this close to a recently chased flower belong to that firefly.
const REWARD_RADIUS = 12
-- Completed traces are removed after this long to keep the table small.
const TRACE_MEMORY = 45
const REFRESH_INTERVAL = 0.08

export type FireflyToken = {
	Id: number,
	Bucket: any,
	Position: Vector3,
	ItemName: string?,
}

type Trace = {
	flower: BasePart,
	position: Vector3,
	field: string?,
	active: boolean,
	state: "landing" | "chased" | "done" | "missed",
	first_seen: number,
	last_seen: number,
	chased_at: number?,
	reward_id: number?,
	ended_at: number?,
}

type TrackedToken = {
	id: number,
	bucket: any,
	position: Vector3,
	field: string,
	flower: BasePart?,
	claimed: boolean?,
}

const traces: { [BasePart]: Trace } = {}
const tracked_tokens: { [number]: TrackedToken } = {}
local last_refresh = -math.huge

--- Night is the dark clock window, with the darkened outdoor light as a fallback.
const function IsNight(): boolean
	const clock = Lighting.ClockTime
	if clock < 6 or clock >= 18 then
		return true
	end
	const ambient = Lighting.OutdoorAmbient
	return Lighting.Brightness < 1 and ambient.R + ambient.G + ambient.B < 0.9
end

const function Active(): boolean
	return StateConfig.fireflies == true and IsNight()
end

const function horizontal_sq(a: Vector3, b: Vector3): number
	const dx, dz = a.X - b.X, a.Z - b.Z
	return dx * dx + dz * dz
end

const function reward_name(info: any): boolean
	if type(info) ~= "table" then
		return false
	end
	for _, raw in { info.ItemName, info.TokenName } do
		if type(raw) == "string" then
			const name = string.lower(raw)
			if
				string.find(name, "mooncharm", 1, true)
				or string.find(name, "moon charm", 1, true)
				or string.find(name, "moon_charm", 1, true)
				or string.find(name, "spark", 1, true)
				or string.find(name, "firefl", 1, true)
			then
				return true
			end
		end
	end
	return false
end

const function token_location(info: any, id: number): (Vector3?, any?)
	for _, bucket in { info.Bucket1, info.Bucket2 } do
		const value = if bucket then bucket[id] else nil
		if typeof(value) == "Vector3" then
			return value, bucket
		end
	end
	return nil, nil
end

const function refresh(now: number)
	if now - last_refresh < REFRESH_INTERVAL then
		return
	end
	last_refresh = now

	-- Discover firefly landings. Items.Sparkles only contains flowers that
	-- currently have the game-created Sparkles effect, so its appearance and
	-- disappearance mark each landing epoch.
	const shown: { [BasePart]: boolean } = {}
	for flower, data in Items.Sparkles do
		if typeof(flower) == "Instance" and flower:IsA("BasePart") and flower.Parent then
			const field = Field.Find(flower.Position)
			if field then
				shown[flower] = true
				const trace = traces[flower]
				if not trace or not trace.active then
					table.clear((data :: any) or {})
					traces[flower] = {
						flower = flower,
						position = flower.Position,
						field = field,
						active = true,
						state = "landing",
						first_seen = now,
						last_seen = now,
					}
				else
					trace.position = flower.Position
					trace.field = field
					trace.last_seen = now
				end
			end
		end
	end
	for flower, trace in traces do
		if trace.active and not shown[flower] then
			trace.active = false
			trace.ended_at = now
			if trace.state == "landing" then
				-- The firefly left before this flower could be chased.
				trace.state = "missed"
			end
		end
	end

	-- Follow the reward tokens left behind by chased fireflies. These are
	-- normally the new tokens nearest a chased flower; Moon Charm and sparkle
	-- named tokens are always treated as rewards.
	const seen_tokens: { [number]: boolean } = {}
	for id, info in Items.TokensIdMap do
		if id ~= nil and info then
			const position, bucket = token_location(info, id)
			if position and bucket then
				const field = Field.Find(position)
				if field then
					local tracked = tracked_tokens[id]
					if not tracked then
						local association: Trace? = nil
						if not reward_name(info) then
							local best = math.huge
							for _, trace in traces do
								if
									trace.state == "chased"
									and trace.reward_id == nil
									and trace.field == field
									and trace.chased_at
									and now - trace.chased_at <= REWARD_WAIT
								then
									const distance = horizontal_sq(trace.position, position)
									if distance <= REWARD_RADIUS * REWARD_RADIUS and distance < best then
										best = distance
										association = trace
									end
								end
							end
						end
						if reward_name(info) or association then
							tracked = {
								id = id,
								bucket = bucket,
								position = position,
								field = field,
								flower = if association then association.flower else nil,
							}
							tracked_tokens[id] = tracked
							if association then
								association.reward_id = id
							end
						end
					end
					if tracked then
						tracked.position = position
						tracked.bucket = bucket
						tracked.field = field
						tracked.flower = if tracked.flower and tracked.flower.Parent then tracked.flower else tracked.flower
						seen_tokens[id] = true
					end
				end
			end
		end
	end
	for id, tracked in tracked_tokens do
		if not seen_tokens[id] then
			-- The token was collected (possibly by the generic token task) or
			-- expired. Either way its chased flower no longer needs waiting.
			if tracked.flower then
				const trace = traces[tracked.flower]
				if trace and trace.reward_id == id then
					trace.reward_id = nil
					trace.state = "done"
				end
			end
			tracked_tokens[id] = nil
		end
	end

	-- If no separate spark token appeared, the chase still completes after
	-- the reaction window so a residual particle cannot stall the round.
	for flower, trace in traces do
		if trace.state == "chased" and trace.reward_id == nil and now - (trace.chased_at or now) > REWARD_WAIT then
			trace.state = "done"
		end
		if trace.state == "done" or trace.state == "missed" then
			const ended = trace.ended_at or trace.last_seen
			if not trace.active and now - ended > TRACE_MEMORY then
				traces[flower] = nil
			elseif trace.active and trace.state == "done" and now - trace.last_seen > TRACE_MEMORY then
				traces[flower] = nil
				table.clear((Items.Sparkles[flower] :: any) or {})
			end
		end
	end
end

const function field_work(field: string, now: number): (number, number)
	local count = 0
	local freshest = 0
	for _, trace in traces do
		if trace.field == field then
			if trace.active and trace.state == "landing" then
				count += 1
				freshest = math.max(freshest, trace.first_seen)
			elseif trace.state == "chased" and (trace.reward_id ~= nil or now - (trace.chased_at or 0) <= REWARD_WAIT) then
				count += 1
				freshest = math.max(freshest, trace.chased_at or trace.first_seen)
			end
		end
	end
	for _, token in tracked_tokens do
		if token.field == field and not token.claimed and Items.TokensIdMap[token.id] ~= nil and token.bucket[token.id] ~= nil then
			count += 1
		end
	end
	return count, freshest
end

--- The firefly field to farm now. Stay only while this field has active work;
--- as soon as the swarm lands in another field, follow those fresh landings.
const function Choose(current: string?): string?
	const now = os.clock()
	refresh(now)

	if current and Field.FieldNames[current] then
		const count = field_work(current, now)
		if count > 0 then
			return current
		end
	end

	local best: string? = nil
	local best_count, best_fresh = 0, -math.huge
	for name in pairs(Field.FieldNames) do
		if type(name) == "string" then
			const count, fresh = field_work(name, now)
			if count > best_count or count == best_count and count > 0 and fresh > best_fresh then
				best, best_count, best_fresh = name, count, fresh
			end
		end
	end
	if best then
		return best
	end

	if current and Field.FieldNames[current] then
		return current
	end
	if Field.FieldNames[StateConfig.field] then
		return StateConfig.field
	end
	for name in pairs(Field.FieldNames) do
		if type(name) == "string" then
			return name
		end
	end
	return nil
end

--- A ready spark / Moon Charm token left by a chased firefly, nearest first.
const function NearestRewardToken(field: string, from: Vector3): FireflyToken?
	const now = os.clock()
	refresh(now)
	local best: TrackedToken? = nil
	local best_distance = math.huge
	for id, token in tracked_tokens do
		if
			token.field == field
			and not token.claimed
			and Items.TokensIdMap[id] ~= nil
			and token.bucket[id] ~= nil
		then
			const distance = horizontal_sq(token.position, from)
			if distance < best_distance then
				best, best_distance = token, distance
			end
		end
	end
	if not best then
		return nil
	end
	const info = Items.TokensIdMap[best.id]
	return {
		Id = best.id,
		Bucket = best.bucket,
		Position = best.position,
		ItemName = if info then info.ItemName or info.TokenName else nil,
	}
end

--- Call after the reward token was successfully collected by FarmParticle.
const function MarkTokenTaken(id: number)
	const token = tracked_tokens[id]
	if not token then
		return
	end
	token.claimed = true
	if token.flower then
		const trace = traces[token.flower]
		if trace and trace.reward_id == id then
			trace.reward_id = nil
			trace.state = "done"
		end
	end
	tracked_tokens[id] = nil
end

--- Nearest sparkling flower where a firefly is currently sitting and has not
--- been chased yet.
const function NearestSparkle(field: string, from: Vector3): BasePart?
	const now = os.clock()
	refresh(now)
	local best: Trace? = nil
	local best_distance = math.huge
	for _, trace in traces do
		if trace.active and trace.state == "landing" and trace.field == field then
			const distance = horizontal_sq(trace.position, from)
			if distance < best_distance then
				best, best_distance = trace, distance
			end
		end
	end
	return if best then best.flower else nil
end

--- Mark a landing as chased as soon as the farmer reaches it. From now on the
--- flower stays in the work queue until its spark/reward token is collected or
--- the reaction timeout expires.
const function MarkSparkle(flower: BasePart)
	const now = os.clock()
	refresh(now)
	const trace = traces[flower]
	if trace and trace.state == "landing" then
		trace.state = "chased"
		trace.chased_at = now
	end
end

const function Setup()
	FlowersToggle()
	Config.OnChange("fireflies", FlowersToggle)
end

return {
	Active = Active,
	IsNight = IsNight,
	Choose = Choose,
	NearestRewardToken = NearestRewardToken,
	MarkTokenTaken = MarkTokenTaken,
	NearestSparkle = NearestSparkle,
	MarkSparkle = MarkSparkle,
	Setup = Setup,
}
