const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")
const Fireflies = require("@s/features/fireflies")

Fireflies.Setup()

Manager.Add("set_field", function(context)
	local field = StateConfig.field
	const night = Fireflies.Active()
	if night then
		const firefly_field = Fireflies.Choose(State.FieldName)
		if firefly_field then
			field = firefly_field
			context.SkipConvert = true
			context.SkipSprinklers = true
			context.SkipMats = true
		end
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	if night and field ~= StateConfig.field then
		console.Status(true, `Night: farming {field} for fireflies`)
	else
		console.Status(true, `Farming {field}`)
	end
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return true
