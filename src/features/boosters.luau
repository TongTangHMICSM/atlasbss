const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const FieldAvailable = require("@s/features/field_available")

export type BoostInfo = {
	Field: string,
	Stacks: number,
	TimeLeft: number,
}

export type Machine = {
	Name: string,
	Targets: { [string]: number },
}

export type BoosterItem = {
	Name: string,
	Egg: string,
	Cooldown: number,
}

const MACHINES: { Machine } = {
	{
		Name = "Field Booster",
		Targets = {
			["Sunflower Field"] = 3,
			["Dandelion Field"] = 3,
			["Clover Field"] = 2,
			["Spider Field"] = 2,
			["Pineapple Patch"] = 2,
			["Pumpkin Patch"] = 2,
			["Cactus Field"] = 1,
		},
	},
	{
		Name = "Blue Field Booster",
		Targets = {
			["Blue Flower Field"] = 3,
			["Bamboo Field"] = 1,
			["Pine Tree Forest"] = 1,
			["Stump Field"] = 1,
		},
	},
	{
		Name = "Red Field Booster",
		Targets = {
			["Mushroom Field"] = 3,
			["Strawberry Field"] = 1,
			["Rose Field"] = 1,
			["Pepper Patch"] = 1,
		},
	},
}

-- Highest-value dice first. Glitter is handled separately because it only affects the current field.
const ITEMS: { BoosterItem } = {
	{ Name = "Loaded Dice", Egg = "LoadedDice", Cooldown = 2 },
	{ Name = "Smooth Dice", Egg = "SmoothDice", Cooldown = 2 },
	{ Name = "Field Dice", Egg = "FieldDice", Cooldown = 1 },
	{ Name = "Glitter", Egg = "Glitter", Cooldown = 905 },
}

const BOOST_DURATION = 900
const MAX_STACKS = 4

const function NumberSetting(value: any, default: number): number
	return if type(value) == "number" then math.clamp(value, 1, MAX_STACKS) else default
end

const function Enabled(): boolean
	return StateConfig.boosters_enabled == true
end

const function Allowed(name: string): boolean
	const allowed = StateConfig.boosters_allowed
	return type(allowed) == "table" and allowed[name] == true
end

const function Blocked(field: string): boolean
	const blacklist = StateConfig.boosters_fields_bl
	return type(blacklist) == "table" and blacklist[field] == true
end

const function WantedStacks(): number
	return NumberSetting(StateConfig.boosters_wanted, 1)
end

const function MinimumStacks(): number
	return NumberSetting(StateConfig.boosters_min, 1)
end

const function GetBoost(field: string): BoostInfo?
	const tile = Remotes.GetBuffTile(`{field} Boost`)
	if not tile then
		return nil
	end

	const start = tile.TimerStart
	const duration = if type(tile.TimerDur) == "number" then tile.TimerDur else BOOST_DURATION
	if type(start) ~= "number" then
		return nil
	end

	const time_left = duration - (workspace:GetServerTimeNow() - start)
	if time_left <= 0 then
		return nil
	end

	return {
		Field = field,
		Stacks = math.clamp(tonumber(tile.Combo) or 1, 1, MAX_STACKS),
		TimeLeft = time_left,
	}
end

--- Best farmable field whose active Field Boost meets the configured minimum.
const function BestField(min_stacks: number?): BoostInfo?
	if not Enabled() then
		return nil
	end

	const minimum = if type(min_stacks) == "number" then min_stacks else MinimumStacks()
	const current = State.FarmingFieldName or StateConfig.field
	local best: BoostInfo?

	for field in Field.FieldNames do
		if Blocked(field) or not FieldAvailable(field) then
			continue
		end

		const boost = GetBoost(field)
		if not boost or boost.Stacks < minimum then
			continue
		end

		if
			not best
			or boost.Stacks > best.Stacks
			or boost.Stacks == best.Stacks
				and (
					field == current and best.Field ~= current
					or field ~= current and best.Field ~= current and boost.TimeLeft > best.TimeLeft
				)
		then
			best = boost
		end
	end

	return best
end

--- Whether a machine can still raise at least one usable, non-blacklisted field toward the target.
const function MachineUseful(machine: Machine, wanted: number?): boolean
	const target = if type(wanted) == "number" then wanted else WantedStacks()
	local useful = false

	for field in machine.Targets do
		if Blocked(field) or not FieldAvailable(field) then
			continue
		end

		const boost = GetBoost(field)
		if not boost or boost.Stacks < target then
			useful = true
			break
		end
	end

	return useful
end

return {
	MACHINES = MACHINES,
	ITEMS = ITEMS,

	Enabled = Enabled,
	Allowed = Allowed,
	Blocked = Blocked,
	WantedStacks = WantedStacks,
	MinimumStacks = MinimumStacks,
	GetBoost = GetBoost,
	BestField = BestField,
	MachineUseful = MachineUseful,
}
