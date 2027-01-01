const Manager = require("@s/core/manager")
const State = require("@s/state")
const Context = State.Context
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const FarmParticle = Movement.FarmParticle
const MobLoot = require("@s/features/mob_loot")

local next_scan = 0

Manager.Add("mob_loot", function(context)
	if not MobLoot.Enabled() then
		return true
	end

	const now = os.clock()
	if now < next_scan then
		return true
	end
	next_scan = now + 0.12

	const root = State.Root
	const target = MobLoot.FindTarget(root.Position, State.Humanoid.WalkSpeed, now)
	if not target then
		return true
	end

	const console = assert(State.Console)
	console.Status(true, "Collecting mob loot", target.Name, "in", target.Field)

	local collected = false
	if target.Direct then
		collected = FarmParticle(target.Position, 4, target.Bucket, target.Id, true)
	else
		if not Movement.Move(target.Position, "Mob Loot") then
			if Context.Cancelled then
				return false
			end

			MobLoot.MarkFailed(target.Id, target.End)
			return false
		end

		collected = FarmParticle(target.Position, 4, target.Bucket, target.Id, true)
	end

	if Context.Cancelled then
		return false
	end

	if collected then
		MobLoot.MarkHandled(target.Id)
		console.Log("Collected mob loot:", target.Name, "in", target.Field)
	elseif target.Bucket[target.Id] == nil then
		MobLoot.MarkHandled(target.Id)
	else
		MobLoot.MarkFailed(target.Id, target.End)
	end

	return false
end)

const function refresh()
	next_scan = 0
	const enabled = MobLoot.Enabled()
	Manager.Cancel("mob_loot", enabled, State.Task1, "Cancelled", true)
	Manager.EnabledTasks.mob_loot = if enabled then true else nil
end

refresh()
Config.OnChange("mob_loot_enabled", refresh)
return nil
