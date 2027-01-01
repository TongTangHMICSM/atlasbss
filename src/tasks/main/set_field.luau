const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")
const Fireflies = require("@s/features/fireflies")
const MeteorShowers = require("@s/features/meteor_showers")

Fireflies.Setup()

Manager.Add("set_field", function(context)
	local field = StateConfig.field
	const night = Fireflies.Active()
	local meteor_shower = false
	if MeteorShowers.Active() then
		const meteor_target = MeteorShowers.NextMeteor(
			State.FieldName,
			State.Root.Position,
			State.Humanoid.WalkSpeed,
			os.clock()
		)
		if meteor_target then
			field = meteor_target.Field
			meteor_shower = true
			context.SkipConvert = true
			context.SkipSprinklers = true
			context.SkipMats = true
		end
	end
	if night and not meteor_shower then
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
	if meteor_shower then
		console.Status(true, `Meteor Shower: heading to {field}`)
	elseif night and field ~= StateConfig.field then
		console.Status(true, `Night: farming {field} for fireflies`)
	else
		console.Status(true, `Farming {field}`)
	end
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return nil
