const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Shower
const MeteorBucket = require("@s/listeners/state").Items.Meteor
const Route = require("@s/tasks/farm/falling/route")
const Farm = require("@s/tasks/farm/falling/farm")
const Field = require("@s/movement/field")

const function get_target(pos: Vector3, data: Types.ShowerData): (Vector3?, number, number)
	return pos, math.min(data.Start + 1.75, data.End), 1
end

Manager.Add("showers", function(context, background: boolean?)
	if not next(Bucket) and not next(MeteorBucket) then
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
	local meteor_pos: Vector3?, meteor_data: any

	for pos, data in MeteorBucket do
		const impact = data and data.Impact
		if not impact or impact <= now + 0.1 then
			continue
		end

		const dx, dz = pos.X - root.Position.X, pos.Z - root.Position.Z
		const eta = math.sqrt(dx * dx + dz * dz) / speed
		if now + eta > impact - 0.15 then
			continue
		end

		if not meteor_data or impact < meteor_data.Impact then
			meteor_pos, meteor_data = pos, data
		end
	end

	if meteor_pos and meteor_data then
		const meteor_field = Field.Find(meteor_pos)
		if meteor_field then
			if meteor_field ~= field then
				Field.Set(meteor_field, true)
			end
			const radius = math.clamp(tonumber(meteor_data.Radius) or 4, 1.5, 12)
			return Farm(context, MeteorBucket, meteor_pos, math.max(4, (radius - 0.75) ^ 2), true)
		end
	end

	return Route(context, Bucket, field, get_target, 25, true, background)
end, { "NoFarm", "NoWait" })
return nil
