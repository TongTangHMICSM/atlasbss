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
const InstantConvert = require("@s/features/instant_convert")

const Lighting = Services.Lighting

-- How long a chased flower can wait for its scrap/spark token to appear.
const REWARD_WAIT = 8
-- Tokens this close to a recently chased flower belong to that firefly.
const REWARD_RADIUS = 12
-- Completed traces are removed after this long to keep the table small.
const TRACE_MEMORY = 45
const REFRESH_INTERVAL = 0.08
-- A landed firefly hovers about two studs above the flower part center.
const LANDED_MAX_ABOVE_ZONE = 5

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
const live_chased: { [BasePart]: number } = {}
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

const function BackpackFull(): boolean
	const ok, percentage = pcall(InstantConvert.GetBagPercentage)
	return ok and type(percentage) == "number" and percentage >= 100
end

const function Active(): boolean
	return StateConfig.fireflies == true and IsNight() and not BackpackFull()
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
	for part, at in live_chased do
		if now - at > 30 or not part.Parent then
			live_chased[part] = nil
		end
	end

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

--- Pending chased flowers and live reward tokens in a field. These must be
--- finished before following the swarm away, because they are already earned.
const function reward_work(field: string, now: number): number
	local count = 0
	for _, trace in traces do
		if
			trace.field == field
			and trace.state == "chased"
			and (trace.reward_id ~= nil or now - (trace.chased_at or 0) <= REWARD_WAIT)
		then
			count += 1
		end
	end
	for _, token in tracked_tokens do
		if token.field == field and not token.claimed and Items.TokensIdMap[token.id] ~= nil and token.bucket[token.id] ~= nil then
			count += 1
		end
	end
	return count
end

const function field_work(field: string, now: number): (number, number)
	local count = 0
	local freshest = 0
	for _, trace in traces do
		if trace.active and trace.state == "landing" and trace.field == field then
			count += 1
			freshest = math.max(freshest, trace.first_seen)
		end
	end
	const reward = reward_work(field, now)
	count += reward
	for _, trace in traces do
		if trace.field == field and trace.state == "chased" then
			freshest = math.max(freshest, trace.chased_at or trace.first_seen)
		end
	end
	return count, freshest
end

--- Field occupied by the live firefly swarm. NPCBees.Firefly parts move between
--- fields in transit, so their current positions lead the selection before
--- any flower has been landed on or sparked.
const function live_swarm_field(current: string?): (string?, number, number)
	const counts: { [string]: number } = {}
	const npc = workspace:FindFirstChild("NPCBees")
	if npc then
		for _, firefly in npc:GetChildren() do
			if firefly.Name == "Firefly" and firefly:IsA("BasePart") then
				const field = Field.Find(firefly.Position)
				if field then
					counts[field] = (counts[field] or 0) + 1
				end
			end
		end
	end
	local best: string? = nil
	local best_count = 0
	for field, count in counts do
		if
			count > best_count
			or count == best_count and count > 0 and field == current
		then
			best, best_count = field, count
		end
	end
	return best, best_count, counts[current or ""] or 0
end

--- The firefly field to farm now. Stay only while this field has active work;
--- or while live fireflies occupy it. As soon as the swarm is in another field,
--- follow it there (after collecting pending sparks from the old field).
const function Choose(current: string?): string?
	const now = os.clock()
	refresh(now)

	const swarm_field = live_swarm_field(current)
	if swarm_field then
		if swarm_field == current or not current or not Field.FieldNames[current] then
			return swarm_field
		end
		-- Never abandon an earned spark / reward token left on an old flower.
		if reward_work(current, now) > 0 then
			return current
		end
		return swarm_field
	end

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

--- A firefly is catchable when its live part is hovering just above the
--- flower surface (about 2.1 studs over the ground in the live night data),
--- not when it is in transit tens of studs above the field.
const function NearestLiveFirefly(field: string, from: Vector3): BasePart?
	const npc = workspace:FindFirstChild("NPCBees")
	const zones = workspace:FindFirstChild("FlowerZones")
	const zone = if zones then zones:FindFirstChild(field) else nil
	if not npc or not zone or not zone:IsA("BasePart") then
		return nil
	end
	const ceiling = zone.Position.Y + LANDED_MAX_ABOVE_ZONE
	const now = os.clock()
	local best: BasePart? = nil
	local best_distance = math.huge
	for _, part in npc:GetChildren() do
		if
			part.Name == "Firefly"
			and part:IsA("BasePart")
			and part.Position.Y <= ceiling
			and Field.Find(part.Position) == field
		then
			const last = live_chased[part]
			if not last or now - last > 30 then
				const distance = horizontal_sq(part.Position, from)
				if distance < best_distance then
					best, best_distance = part, distance
				end
			end
		end
	end
	return best
end

--- Call once the farmer has reached a live firefly and collected pollen on
--- its flower. This starts the spark/reward-token waiting stage even if no
--- Sparkles child was visible on the flower before the firefly rose.
const function MarkLiveFirefly(part: BasePart)
	const now = os.clock()
	refresh(now)
	live_chased[part] = now
	const position = part.Position
	const field = Field.Find(position)
	for _, trace in traces do
		if
			trace.state == "landing"
			and trace.field == field
			and horizontal_sq(trace.position, position) <= 9
		then
			trace.state = "chased"
			trace.chased_at = now
			return
		end
	end
	-- No Sparkles trace was present: keep our own chased marker at the live
	-- firefly position so the nearby spark/Moon Charm token is still linked.
	traces[part] = {
		flower = part,
		position = position,
		field = field,
		active = false,
		state = "chased",
		first_seen = now,
		last_seen = now,
		chased_at = now,
		ended_at = now,
	}
end

const function Setup()
	FlowersToggle()
	Config.OnChange("fireflies", FlowersToggle)
end

return {
	Active = Active,
	IsNight = IsNight,
	BackpackFull = BackpackFull,
	Choose = Choose,
	NearestRewardToken = NearestRewardToken,
	MarkTokenTaken = MarkTokenTaken,
	NearestSparkle = NearestSparkle,
	NearestLiveFirefly = NearestLiveFirefly,
	MarkSparkle = MarkSparkle,
	MarkLiveFirefly = MarkLiveFirefly,
	Setup = Setup,
}
