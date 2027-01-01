const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Bucket = require("@s/listeners/state").Items.Shower
const MeteorBucket = require("@s/listeners/state").Items.Meteor
const Route = require("@s/tasks/farm/falling/route")
const Farm = require("@s/tasks/farm/falling/farm")
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const MeteorShowers = require("@s/features/meteor_showers")

const function get_target(pos: Vector3, data: Types.ShowerData): (Vector3?, number, number)
	return pos, math.min(data.Start + 1.75, data.End), 1
end

Manager.Add("showers", function(context, background: boolean?)
	const stars = StateConfig.showers == true and next(Bucket) ~= nil
	const meteors = MeteorShowers.Active() and next(MeteorBucket) ~= nil
	if not stars and not meteors then
		Manager.EnabledTasks.showers = nil
		return true
	end

	-- stylua: ignore start
	local field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const now = os.clock()
	const root = State.Root
	const speed = math.max(1, State.Humanoid.WalkSpeed)

	if MeteorShowers.Active() then
		const target = MeteorShowers.NextMeteor(field, root.Position, speed, now)
		if target then
			const physical_field = Field.Find(root.Position)
			if physical_field ~= target.Field then
				-- The shower is in another field: walk/glide there with the
				-- normal pathfinder, then catch subsequent meteors while there.
				if field ~= target.Field then
					Field.Set(target.Field, true, true)
				end
				const arrived = Movement.Move(target.Position, "Meteor Shower", nil, true)
				return if arrived then true else false
			end
			if target.Reachable then
				if field ~= target.Field then
					Field.Set(target.Field, true, true)
				end
				const result = Farm(
					context,
					MeteorBucket,
					target.Position,
					math.max(4, (target.Radius - 0.75) ^ 2),
					true
				)
				if result then
					MeteorShowers.OnCatchFinished(target.Field, target.Position, target.Radius)
				end
				return result
			end
			-- Already in the right field, but this impact is too soon. Wait
			-- for the next meteor event instead of leaving the shower field.
			return true
		end
	end

	if not stars then
		return true
	end
	return Route(context, Bucket, field, get_target, 25, true, background)
end, { "NoFarm", "NoWait" })
return nil
