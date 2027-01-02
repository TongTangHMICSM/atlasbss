const Types = require("@s/types")
const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const Player = Services.LocalPlayer
const Field = require("@s/movement/field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Farm = require("@s/tasks").Farm

const LOOT_BUCKETS = { "Token", "BuffToken", "TreatToken", "PriorityToken", "PriorityTokenLoot", "TokenLink", "ItemToken" }
--- Buckets used by dropped rewards. Loot-only token collection targets these,
--- unlike ambient honey/pollen tokens in `Token` and ability buffs.
const DROP_BUCKETS = { "ItemToken", "Sticker", "TreatToken" }

const function has_loot(field: string, drops_only: boolean?): boolean
	const bucket = (Items.Field :: any)[field]
	if bucket then
		const names = if drops_only then DROP_BUCKETS else LOOT_BUCKETS
		for _, name in names do
			if bucket[name] and next(bucket[name]) ~= nil then
				return true
			end
		end
	end
	return false
end

--- Fork anomaly/boss loot mode: collects dropped loot in a field until none is
--- left for `quiet` seconds. `PrioritizeSwapper` makes a dropped Hive/Slot
--- Swapper item the highest-priority target. Returns false when cancelled/dead.
const function collect_near(
	field: string,
	max_seconds: number,
	quiet: number,
	options: { PrioritizeSwapper: boolean?, DropsOnly: boolean?, AllTokens: boolean? }?
): boolean
	Field.Set(field)

	const start = os.clock()
	local last_seen = start
	const prioritize_swapper = options ~= nil and options.PrioritizeSwapper == true
	const drops_only = options ~= nil and options.DropsOnly == true
	const all_tokens = options ~= nil and options.AllTokens == true

	while os.clock() - start < max_seconds and Heartbeat:Wait() do
		--Farm clears the context, so a cancel that came during the wait has to be seen first
		if not State.Active or not StateConfig.autofarm or Context.Cancelled and State.Humanoid.Health > 0 then
			return false
		end

		if State.Humanoid.Health == 0 then
			Player.CharacterAdded:Wait()
			task.wait(1)
			return false
		end

		const loot_context = {
			LootOnly = true,
			LootAllTokens = all_tokens,
			LootTreats = true,
			IgnorePrio = not prioritize_swapper and not all_tokens,
			IgnorePrioBuff = not all_tokens,
			IgnoreTokenLink = not all_tokens,
			PrioritizeSwapper = prioritize_swapper,
			SkipFlower = true,
			SkipConvert = true,
			SkipSprinklers = true,
			SkipMats = true,
		}
		Farm(loot_context)

		--dying cancels too; the top of the loop waits for the respawn
		if Context.Cancelled and State.Humanoid.Health > 0 then
			return false
		end

		if has_loot(field, drops_only) then
			last_seen = os.clock()
		elseif os.clock() - last_seen > quiet then
			break
		end
	end
	return true
end

-- Upstream loot mode: stay near supplied origins (or the current field when no
-- origins are given), resetting the quiet window while nearby loot exists.
const range_options: Types.Context = {
	NoFarm = true,
	LootOnly = true,
	LootTreats = true,
	IgnorePrioBuff = true,

	SkipFlower = true,
	SkipMask = true,
	SkipMats = true,
	SkipConvert = true,
	SkipStatus = true,
	SkipAvoidMobs = true,
}

const range_only_options = table.clone(range_options)
range_only_options.NoField = true
range_only_options.IgnorePrio = true
range_only_options.IgnoreTokenLink = true
range_only_options.IgnoreHeight = true

const LOOT_RANGE = 60
range_only_options.Range = LOOT_RANGE

const function has_range_loot(origin: Vector3): boolean
	for _, field_bucket in Items.Field do
		for _, bucket in { field_bucket.Sticker, field_bucket.ItemToken } do
			for _, pos in bucket do
				if CheckRange(pos, origin, LOOT_RANGE) then
					return true
				end
			end
		end
	end

	return false
end

const function collect_upstream(
	field: string,
	wait_time: number,
	time_limit: number?,
	origins: { Vector3 }?
): boolean
	Field.Set(field)
	const bucket = assert(Items.Field[field])

	const loot_options = if origins then range_only_options else range_options
	range_only_options.Origin = if origins then origins[1] else nil

	const start = os.clock()
	const max_time = start + (time_limit or math.huge)
	local end_time = start + wait_time

	while not Context.Cancelled and os.clock() < max_time do
		local found = false

		if origins then
			for _, origin in origins do
				if has_range_loot(origin) then
					range_only_options.Origin = origin
					found = true
					break
				end
			end
		else
			found = next(bucket.Sticker) ~= nil or next(bucket.ItemToken) ~= nil
		end

		if found then
			end_time = os.clock() + 2
		elseif os.clock() >= end_time then
			break
		end

		Farm(loot_options)
		Heartbeat:Wait()
	end
	return true
end

-- Upstream uses (field, wait_time, time_limit?, origins?), while the fork's
-- anomaly/boss callers use (field, max_seconds, quiet, { PrioritizeSwapper }?).
-- A Vector3 origins array is unambiguous; the two-argument upstream form has
-- no quiet argument and uses the quiet-window loot mode.
return function(field: string, a: number, b: number?, c: any?): boolean
	if b == nil then
		return collect_upstream(field, a, nil, nil)
	end
	if type(c) == "table" and typeof(c[1]) == "Vector3" then
		return collect_upstream(field, a, b, c)
	end
	return collect_near(field, a, b, c)
end
