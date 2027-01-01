const Manager = require("@s/core/manager")
const State = require("@s/state")

const Field = require("@s/movement/field")
const IsMobReady = require("@s/remotes").IsMobReady

const Config = require("@s/core/config")
const StateConfig = Config.State

const Fireflies = require("@s/features/fireflies")
const MeteorShowers = require("@s/features/meteor_showers")
const Boosters = require("@s/features/boosters")

Fireflies.Setup()

Manager.Add("set_field", function(context)
	local field = StateConfig.field
	const console = assert(State.Console)

	local reason: string?
	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		field = "Spider Field"
		reason = "Coconut Crab is alive"
	elseif field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		field = "Pine Tree Forest"
		reason = "Stump Snail is alive"
	end

	if reason then
		const previous = StateConfig.field
		Config.Set("field", field, true)

		const notify = assert(State.Notify)
		notify("Field switched", `Switched from {previous} to {field} because {reason}.`, { Persistent = true })
		console.Log(`Switched from {previous} to {field} ({reason})`)
	end

	const night = Fireflies.Active()
	local meteor_shower = false
	local firefly_farming = false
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
		const chosen = Fireflies.Choose(State.FieldName)
		if chosen then
			field = chosen
			firefly_farming = true
			context.SkipConvert = true
			context.SkipSprinklers = true
			context.SkipMats = true
		end
	end

	local boost: Boosters.BoostInfo?
	if not meteor_shower and not firefly_farming then
		boost = Boosters.BestField()
		if boost then
			field = boost.Field
		end
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	if meteor_shower then
		console.Status(true, `Meteor Shower: heading to {field}`)
	elseif night and field ~= StateConfig.field then
		console.Status(true, `Night: farming {field} for fireflies`)
	elseif boost then
		console.Status(true, `Farming {field} (field boost x{boost.Stacks})`)
	else
		console.Status(true, `Farming {field}`)
	end
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return nil
