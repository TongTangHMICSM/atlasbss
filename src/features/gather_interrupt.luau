const StateConfig = require("@s/core/config").State

const CATEGORIES: { [string]: string } = {
	anomalies = "Combat",
	bosses = "Combat",
	planters = "Planters",
	planter_field = "Planters",
	quests = "Quests",
	claim_quests = "Quests",
	toys = "Toys",
}

const function Allowed(category: string): boolean
	if StateConfig.toys_interrupt ~= true then
		return false
	end

	const whitelist = StateConfig.toys_int_wl
	if type(whitelist) ~= "table" or next(whitelist) == nil then
		return true
	end

	return whitelist[category] == true
end

const function AllowedTask(name: string): boolean
	const category = CATEGORIES[name]
	return if category then Allowed(category) else true
end

return {
	Allowed = Allowed,
	AllowedTask = AllowedTask,
	CATEGORIES = CATEGORIES,
}
