-- The six field-mob kill switches; farming the field lets the bees clear its ready spawners.
-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Context = State.Context
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const Core = require("@s/features/mobs_core")
const Quests = require("@s/features/quests")
const WantedMobs = Core.WantedMobs

const CHECK_SECONDS = 3
const SETTINGS = { "ladybug", "beetle", "spider", "mantis", "scorpion", "werewolf" }

local next_check = 0
const blocked_until: { [string]: number? } = {}

const function get_blocked(): { [string]: boolean? }
	const now = os.clock()
	const blocked = {}
	for spawner, stamp in blocked_until do
		blocked[spawner] = if stamp and stamp > now then true else nil
	end
	return blocked
end

Manager.Add("mobs", function(context)
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	local wanted = {}
	if StateConfig.quest_enabled and StateConfig.quest_mobs then
		Quests.Refresh()
		wanted = WantedMobs(Quests.State.Priority :: any)
	end

	const target = Core.Next(
		StateConfig :: any,
		wanted,
		Remotes.IsMobReady,
		get_blocked(),
		State.Root.Position,
		function(field: string)
			const zone = if Field.FieldNames[field] then workspace.FlowerZones:FindFirstChild(field) else nil
			return if zone and zone:IsA("BasePart") then zone.Position else nil
		end
	)
	if not target then
		return true
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {target.Field} for ready mobs`)
	if State.FieldName ~= target.Field then
		Field.Set(target.Field, true)
	end
	return "farm"
end)

const function refresh()
	next_check = 0
	local enabled = StateConfig.quest_enabled and StateConfig.quest_mobs
	for _, id in SETTINGS do
		enabled = enabled or (StateConfig :: any)[id] == true
	end
	Manager.Cancel("mobs", enabled, State.Task1, "Cancelled", true)
end

refresh()
for _, id in SETTINGS do
	Config.OnChange(id, refresh)
end
Config.Subscribe("quest_enabled", refresh)
Config.OnChange("quest_mobs", refresh)
return nil
