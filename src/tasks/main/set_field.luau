const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Field = require("@s/movement/field")
const IsMobReady = require("@s/remotes").IsMobReady

const Fireflies = require("@s/features/fireflies")
const MeteorShowers = require("@s/features/meteor_showers")
const Boosters = require("@s/features/boosters")

Fireflies.Setup()

local last_reason: string?
local dismiss: (() -> ())?

const function avoid_boss(field: string): (string, string?)
	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		return "Spider Field", "Coconut Crab is alive"
	elseif field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		return "Pine Tree Forest", "Stump Snail is alive"
	end

	return field, nil
end

Manager.Add("set_field", function(context)
	const wanted = StateConfig.field
	const resolved, reason = avoid_boss(wanted)
	local field = resolved
	const console = assert(State.Console)

	if reason ~= last_reason then
		last_reason = reason

		if dismiss then
			dismiss()
			dismiss = nil
		end

		if reason then
			const message = `Farming {field} instead of {wanted}: {reason}`
			const notify = assert(State.Notify)

			dismiss = notify("Field switched", message, { Persistent = true })
			console.Log(message)
		end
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
	elseif night and field ~= wanted then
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
