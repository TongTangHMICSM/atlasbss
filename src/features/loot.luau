-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Farm = require("@s/tasks").Farm

const LOOT_BUCKETS = { "Token", "BuffToken", "TreatToken", "PriorityToken", "PriorityTokenLoot", "TokenLink", "ItemToken" }

const function has_loot(field: string): boolean
	const bucket = (Items.Field :: any)[field]
	if bucket then
		for _, name in LOOT_BUCKETS do
			if bucket[name] and next(bucket[name]) ~= nil then
				return true
			end
		end
	end
	return false
end

--- Collects dropped loot in a field until none is left for `quiet` seconds.
--- `options.PrioritizeSwapper` makes a dropped Hive/Slot Swapper item the
--- highest-priority target. Returns false when cancelled or dead.
return function(field: string, max_seconds: number, quiet: number, options: { PrioritizeSwapper: boolean? }?): boolean
	Field.Set(field)

	const start = os.clock()
	local last_seen = start
	const prioritize_swapper = options ~= nil and options.PrioritizeSwapper == true

	while os.clock() - start < max_seconds and RunService.Heartbeat:Wait() do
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
			LootTreats = true,
			IgnorePrio = not prioritize_swapper,
			IgnorePrioBuff = true,
			IgnoreTokenLink = true,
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

		if has_loot(field) then
			last_seen = os.clock()
		elseif os.clock() - last_seen > quiet then
			break
		end
	end
	return true
end
