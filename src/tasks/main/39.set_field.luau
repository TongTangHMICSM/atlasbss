const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")

Manager.Add("set_field", function(context)
	if context.WaitingBabyLove then
		const console = assert(State.Console)
		console.Status(true, "Waiting for Baby Love")
		return false
	end

	const field = StateConfig.field

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return true
