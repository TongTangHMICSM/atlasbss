const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")
const StateQuests = require("@s/features/quests").State

const FieldAvailable = require("@s/features/field_available")
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const RARITIES: { [string]: number? } = {
	Common = 1,
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

--2 hours + 5 minutes
const BLESSING_REFRESH = 2 * 3600 + 5 * 60

const function is_quest_field(field: string): boolean
	if not (StateConfig.quest_enabled and StateConfig.quest_puffs) then
		return false
	end

	for _, quest in StateQuests.Puffshrooms do
		if not quest.Field or quest.Field == field then
			return true
		end
	end

	return false
end

const function already_maintained(): boolean
	if not StateConfig.puffs_maintain then
		return false
	end

	const start, combo = GetBuffInfo("Puffshroom Blessing")
	return start ~= nil and combo == 100 and workspace:GetServerTimeNow() - start < BLESSING_REFRESH
end

--- "4:32" or "32s"
const function get_time_left(text: string): number
	const mins, secs = string.match(text, "(%d+):(%d+)")
	if mins and secs then
		return (tonumber(mins) or 0) * 60 + (tonumber(secs) or 0)
	end

	return tonumber(string.match(text, "(%d+)s")) or 0
end

const function IsPriorityField(field: string): boolean
	if StateConfig.puffs_priority_fields[field] then
		return true
	end

	if StateConfig.quest_enabled and StateConfig.quest_puffs then
		for _, quest in StateQuests.Puffshrooms do
			if quest.Field == field then
				return true
			end
		end
	end

	return false
end

const function IsFieldAllowed(field: string): boolean
	if StateConfig.puffs_fields_bl[field] or not FieldAvailable(field) then
		return false
	end

	return StateConfig.puffs_enabled and not already_maintained() or is_quest_field(field)
end

const function IsAllowed(data: Types.Puffshroom): boolean
	if
		data.Level < StateConfig.puffs_min_lvl
		or data.Level > StateConfig.puffs_max_lvl
		or data.Rarity < (RARITIES[StateConfig.puffs_min_rarity] or 1)
		or get_time_left(data.TimeLabel.Text) < StateConfig.puffs_min_time
		or not IsFieldAllowed(data.Field)
	then
		return false
	end
	-- Do not commit to a puff that expires while we are still travelling.
	const root = State.Root
	if root then
		const dx, dz = data.Pos.X - root.Position.X, data.Pos.Z - root.Position.Z
		const speed = math.max(1, State.Humanoid.WalkSpeed)
		const eta = math.sqrt(dx * dx + dz * dz) / speed
		if get_time_left(data.TimeLabel.Text) <= eta + 4 then
			return false
		end
	end
	return true
end

--- Rarity/priority ordering used both for choosing the next puff and deciding
--- whether a newly spawned one should pre-empt the current target.
const function IsMoreValuable(a: Types.Puffshroom, b: Types.Puffshroom): boolean
	if a.Rarity ~= b.Rarity then
		return a.Rarity > b.Rarity
	end
	const prio_a = IsPriorityField(a.Field)
	const prio_b = IsPriorityField(b.Field)
	if prio_a ~= prio_b then
		return prio_a
	end
	if StateConfig.puffs_high_lvl_priority and a.Level ~= b.Level then
		return a.Level > b.Level
	end
	return false
end

const function IsBetter(a: Types.Puffshroom, b: Types.Puffshroom): boolean
	if IsMoreValuable(a, b) then
		return true
	elseif IsMoreValuable(b, a) then
		return false
	end
	const root = State.Root
	if root then
		const ax, az = a.Pos.X - root.Position.X, a.Pos.Z - root.Position.Z
		const bx, bz = b.Pos.X - root.Position.X, b.Pos.Z - root.Position.Z
		return ax * ax + az * az < bx * bx + bz * bz
	end
	return false
end

return {
	Rarities = RARITIES,
	TimeLeft = get_time_left,
	IsPriorityField = IsPriorityField,
	IsFieldAllowed = IsFieldAllowed,
	IsAllowed = IsAllowed,
	IsMoreValuable = IsMoreValuable,
	IsBetter = IsBetter,
}
