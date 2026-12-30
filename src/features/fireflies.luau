-- Night-time firefly farming: choose a firefly field and walk to their sparkling flowers.
const Services = require("@s/services")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items
const FlowersToggle = require("@s/listeners/events/flowers")

const Lighting = Services.Lighting
const ORDER = { "Rose Field", "Cactus Field", "Pineapple Patch", "Spider Field", "Strawberry Field", "Bamboo Field" }
const VISIT_COOLDOWN = 2.5

const recent: { [BasePart]: number } = setmetatable({}, { __mode = "k" }) :: any
local remembered: string? = nil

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

const function sparkle_counts(): { [string]: number }
	const counts: { [string]: number } = {}
	for flower in Items.Sparkles do
		if typeof(flower) == "Instance" and flower:IsA("BasePart") and flower.Parent then
			const field = Field.Find(flower.Position)
			if field then
				counts[field] = (counts[field] or 0) + 1
			end
		end
	end
	return counts
end

--- The firefly field to farm now. Sparkling flowers show where a swarm landed.
const function Choose(current: string?): string?
	const available: { string } = {}
	for _, name in ORDER do
		if Field.FieldNames[name] then
			table.insert(available, name)
		end
	end
	if #available == 0 then
		return nil
	end

	const counts = sparkle_counts()
	local best: string? = nil
	local best_count = 0
	for _, name in ORDER do
		if Field.FieldNames[name] then
			const count = counts[name] or 0
			if count > best_count or count == best_count and count > 0 and name == current then
				best, best_count = name, count
			end
		end
	end
	if best then
		remembered = best
		return best
	end

	if remembered and Field.FieldNames[remembered] then
		return remembered
	end
	if current and table.find(ORDER, current) and Field.FieldNames[current] then
		remembered = current
		return current
	end
	if table.find(ORDER, StateConfig.field) and Field.FieldNames[StateConfig.field] then
		remembered = StateConfig.field
		return remembered
	end
	remembered = available[1]
	return remembered
end

--- Nearest sparkling flower in a field that has not been checked just now.
const function NearestSparkle(field: string, from: Vector3): BasePart?
	const now = os.clock()
	local best: BasePart? = nil
	local best_distance: number? = nil
	for flower in Items.Sparkles do
		if typeof(flower) == "Instance" and flower:IsA("BasePart") and flower.Parent then
			const last = recent[flower]
			if (not last or now - last >= VISIT_COOLDOWN) and Field.Find(flower.Position) == field then
				const dx, dz = flower.Position.X - from.X, flower.Position.Z - from.Z
				const distance = dx * dx + dz * dz
				if not best_distance or distance < best_distance then
					best, best_distance = flower, distance
				end
			end
		end
	end
	return best
end

const function MarkSparkle(flower: BasePart)
	recent[flower] = os.clock()
end

const function Setup()
	FlowersToggle()
	Config.OnChange("fireflies", FlowersToggle)
end

return {
	Active = Active,
	IsNight = IsNight,
	Choose = Choose,
	NearestSparkle = NearestSparkle,
	MarkSparkle = MarkSparkle,
	Setup = Setup,
	Fields = ORDER,
}
