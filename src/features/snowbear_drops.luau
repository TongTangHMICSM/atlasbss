-- Collects only the Snowflake tokens released by an active Snowbear.
const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const RunService = require("@s/services").RunService
const FarmParticle = require("@s/movement").FarmParticle
const Field = require("@s/movement/field")
const KeepAway = require("@s/features/keep_away")

const SNOWFLAKE_ICON = "rbxassetid://6087969886"
const LOOT_SECONDS = 25
const LOOT_QUIET = 3
const COLLECT_RANGE = 4
-- Snowflake rings land around the bear, so match a token to its recent path
-- instead of collecting pre-existing or unrelated tokens in the field.
const DROP_RADIUS = 40
const SAFE_DISTANCE = 42
const WAIT_SECONDS = 75
const WAIT_FIELD = "Spider Field"

export type Tracker = {
	Before: { [number]: boolean? },
	Path: { Vector3 },
	Last: Vector3?,
	Handled: { [number]: boolean? },
	Failed: { [number]: boolean? },
	Collected: number,
}

const function is_snowflake(info: any): boolean
	if type(info) ~= "table" then
		return false
	end
	return info.Icon == SNOWFLAKE_ICON or info.TokenName == "Snowflake" or info.ItemName == "Snowflake"
end

const function locate(info: any, id: number): (Vector3?, { [number]: any }?)
	for _, bucket in { info.Bucket1, info.Bucket2 } do
		if type(bucket) ~= "table" then
			continue
		end
		const entry = bucket[id]
		if typeof(entry) == "Vector3" then
			return entry, bucket
		elseif type(entry) == "table" and typeof(entry.Pos) == "Vector3" then
			return entry.Pos, bucket
		end
	end
	return nil, nil
end

const function bear_root(bear: Model): BasePart?
	for _, name in { "HumanoidRootPart", "PrimaryPart", "Torso" } do
		const part = bear:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			return part
		end
	end
	return nil
end

--- Remembers where the bear has been while it takes damage.
const function Sample(tracker: Tracker, bear: Model)
	const root = bear_root(bear)
	if not root then
		return
	end
	const position = root.Position
	if not tracker.Last or (position - tracker.Last).Magnitude >= 2 then
		table.insert(tracker.Path, position)
		tracker.Last = position
	end
end

--- Starts a drop tracker. Tokens that already existed are not part of this fight.
const function Watch(bear: Model): Tracker
	const before: { [number]: boolean? } = {}
	for id, info in Items.TokensIdMap do
		if is_snowflake(info) then
			before[id] = true
		end
	end
	const tracker: Tracker = {
		Before = before,
		Path = {},
		Last = nil,
		Handled = {},
		Failed = {},
		Collected = 0,
	}
	Sample(tracker, bear)
	return tracker
end

const function belongs_to_bear(tracker: Tracker, position: Vector3): boolean
	for _, point in tracker.Path do
		const dx, dz = position.X - point.X, position.Z - point.Z
		if dx * dx + dz * dz <= DROP_RADIUS * DROP_RADIUS then
			return true
		end
	end
	return false
end

--- Walks over new Snowflake drops from the watched Snowbear.
--- Returns how many tokens were reached during this call.
const function Collect(tracker: Tracker): number
	const started = os.clock()
	local last_seen = started
	local reached = 0
	const failed_tries: { [number]: number? } = {}

	while os.clock() - started < LOOT_SECONDS and os.clock() - last_seen < LOOT_QUIET do
		const humanoid = State.Humanoid
		if
			not humanoid
			or humanoid.Health <= 0
			or humanoid.Parent == nil
			or Context.Cancelled
			or not State.Active
			or not StateConfig.autofarm
		then
			break
		end

		local best_id: number?
		local best_bucket: any
		local best_pos: Vector3?
		local best_distance = math.huge
		for id, info in Items.TokensIdMap do
			if tracker.Before[id] or tracker.Handled[id] or tracker.Failed[id] or not is_snowflake(info) then
				continue
			end
			const position, bucket = locate(info, id)
			if not position or not bucket or not belongs_to_bear(tracker, position) then
				continue
			end
			const distance = (position - State.Root.Position).Magnitude
			if distance < best_distance then
				best_id, best_bucket, best_pos, best_distance = id, bucket, position, distance
			end
		end

		if best_id and best_bucket and best_pos then
			if FarmParticle(best_pos, COLLECT_RANGE, best_bucket, best_id, true) then
				tracker.Handled[best_id] = true
				tracker.Collected += 1
				reached += 1
				last_seen = os.clock()
			else
				const tries = (failed_tries[best_id] or 0) + 1
				failed_tries[best_id] = tries
				if tries >= 2 then
					tracker.Failed[best_id] = true
				end
				RunService.Heartbeat:Wait()
			end
		else
			RunService.Heartbeat:Wait()
		end
	end

	State.Humanoid:Move(Vector3.zero, false)
	return reached
end

--- Keeps the player away from a bear left alive until it melts or the task is cancelled.
--- Returns true if the player died while waiting.
const function HoldBack(bear: Model): boolean
	-- KeepAway escapes inside State's current field. The Snowbear roams Spider Field.
	if State.FieldName ~= WAIT_FIELD then
		Field.Set(WAIT_FIELD)
	end
	const started = os.clock()
	local died = false

	while bear.Parent and os.clock() - started < WAIT_SECONDS do
		const humanoid = State.Humanoid
		if
			not humanoid
			or humanoid.Health <= 0
			or humanoid.Parent == nil
			or Context.Cancelled
			or not State.Active
			or not StateConfig.autofarm
		then
			died = humanoid ~= nil and humanoid.Health <= 0
			break
		end

		const root = bear_root(bear)
		if root then
			KeepAway(root, SAFE_DISTANCE)
		end
		RunService.Heartbeat:Wait()
	end

	State.Humanoid:Move(Vector3.zero, false)
	return died
end

return {
	Watch = Watch,
	Sample = Sample,
	Collect = Collect,
	HoldBack = HoldBack,
	IsSnowflake = is_snowflake,
}
