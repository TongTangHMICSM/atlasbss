const Manager = require("@s/core/manager")
const State = require("@s/state")

const CheckOverlap = require("@s/tasks/farm/overlap")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")
const WaitWhile = require("@s/services").WaitWhile

const GetMesh = require("@s/movement/pathfinding/mesh_cache")
const GetPath = require("@s/movement/pathfinding").GetPath
const FarmParticle = require("@s/movement").FarmParticle
const Fireflies = require("@s/features/fireflies")

const StateConfig = require("@s/core/config").State
const ATTEMPTS = 100

Manager.Add("flower", function(context)
	const field = State.FieldName
	const field_pos = State.FieldPosition
	const field_size = State.FieldSize

	if not field or not field_pos or not field_size then
		return false
	end

	const start_pos = State.Root.Position
	const x, z = field_size.X, field_size.Z

	if Fireflies.Active() then
		-- A chased firefly leaves a spark / reward token on the flower. Pick
		-- that up before moving to another landing; Moon Charm tokens spawned
		-- after the swarm is chased away are handled here as well.
		const reward = Fireflies.NearestRewardToken(field, start_pos)
		if reward then
			const collected = FarmParticle(reward.Position, 4, reward.Bucket, reward.Id, true)
			if collected then
				Fireflies.MarkTokenTaken(reward.Id)
			end
			return collected
		end

		-- Prefer the live landed firefly itself. Walking onto its flower
		-- position collects pollen and makes it rise before Sparkles may be
		-- exposed as a flower child.
		const live_firefly = Fireflies.NearestLiveFirefly(field, start_pos)
		if live_firefly then
			const reached = FarmParticle(live_firefly, 2.2, nil, nil, nil, nil, true)
			if reached then
				-- Dwell on top of the firefly long enough for the pollen pickup
				-- to register and trigger its rise.
				State.Humanoid:Move(Vector3.zero, false)
				task.wait(0.25)
				Fireflies.MarkLiveFirefly(live_firefly)
			end
			return reached
		end

		const sparkle = Fireflies.NearestSparkle(field, start_pos)
		if sparkle then
			Fireflies.MarkSparkle(sparkle)
			return FarmParticle(sparkle.Position, 3)
		end
	end

	--mobs move too much for a path to be worth it
	const avoid = context.Avoid

	if avoid and not context.AvoidMobs then
		const mesh = GetMesh(field_pos, field_size, avoid)
		const ids = mesh.PointIds
		const count = #ids

		if count > 0 then
			for _ = 1, ATTEMPTS do
				const flower = mesh.Waypoints[ids[math.random(1, count)]]
				const dx = flower.X - start_pos.X
				const dz = flower.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				if distance < 36 or not CheckRange(flower, context.Origin, context.Range) then
					continue
				end

				-- stylua: ignore
				const path = GetPath(start_pos, flower, nil, nil, mesh.Waypoints, mesh.Connections)

				if context.Cancelled or context.Cancelled2 then
					return false
				end

				if not path then
					continue
				end

				for _, point in path do
					if not FarmParticle(point.Position, 4) then
						return false
					end
				end

				return true
			end
		end
	else
		const range = if context.Origin then context.Range else nil
		const range_sq = if range then range * range else math.huge

		const origin = if range then context.Origin or start_pos else start_pos
		const skip_overlap = context.NoFarm or avoid or not StateConfig.balloons and not StateConfig.marks
		const half_x, half_z = x / 2, z / 2

		for _ = 1, ATTEMPTS do
			const flower_x = field_pos.X + math.random(-half_x, half_x)
			const flower_z = field_pos.Z + math.random(-half_z, half_z)

			const dx = flower_x - origin.X
			const dz = flower_z - origin.Z
			const distance = dx * dx + dz * dz

			if distance > 36 and distance < range_sq then
				const flower = Vector3.new(flower_x, field_pos.Y, flower_z)
				if avoid and Hit(avoid, start_pos, flower) then
					continue
				end

				if skip_overlap or CheckOverlap(flower) then
					return FarmParticle(flower, 4)
				end
			end
		end
	end

	context.Priority = Manager.Priorities.precise_avoid
	WaitWhile(function()
		return not context.Cancelled and not context.Cancelled2
	end, 0.25)

	return true
end, { "SkipFlower" })

Manager.EnabledTasks.flower = true
return nil
