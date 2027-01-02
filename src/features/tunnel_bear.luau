-- Tunnel Bear lives beneath Instant Converter B. The chimney has no walkable
-- approach from the ground, so enter by running off the high east ramp onto the
-- converter's side table, then jumping over the rim with active air control.
const State = require("@s/state")
const Context = State.Context
const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const Reach = require("@s/features/reach")

const APPROACH = Vector3.new(284, 68.3, -70)
const RAMP_ENTRY = Vector3.new(310.5, 0, -133)
const LAUNCH = Vector3.new(315, 98.2, -45)
const RAMP_DIRECTION = Vector3.new(-1, 0, -0.03).Unit
const SHAFT_CENTER = Vector3.new(284.25, 0, -45.2)

const function Inside(): boolean
	const pos = State.Root.Position
	return pos.Y < 30 and pos.X >= 270 and pos.X <= 415 and pos.Z >= -75 and pos.Z <= -10
end

const function Stopped(): boolean
	return Context.Cancelled == true or State.Humanoid.Health <= 0
end

const function stop_moving()
	State.Humanoid:Move(Vector3.zero, false)
end

const function near_approach(): boolean
	const pos = State.Root.Position
	return pos.Y >= 60
		and pos.Y <= 104
		and pos.X >= 250
		and pos.X <= 335
		and pos.Z >= -160
		and pos.Z <= -50
end

--- Closed-loop ground steering avoids carrying full walk speed past a waypoint.
const function steer_to(target: Vector3, radius: number, max_seconds: number): boolean
	const humanoid, root = State.Humanoid, State.Root
	const speed = math.max(humanoid.WalkSpeed, 16)
	const deadline = os.clock() + max_seconds
	local last = root.Position
	local stalled = 0

	while os.clock() < deadline and not Stopped() do
		const pos = root.Position
		const tx, tz = target.X - pos.X, target.Z - pos.Z
		const target_distance = math.sqrt(tx * tx + tz * tz)
		if target_distance <= radius then
			stop_moving()
			return true
		end

		const desired_speed = math.min(speed, target_distance * 4)
		const desired = Vector3.new(tx / target_distance * desired_speed, 0, tz / target_distance * desired_speed)
		const velocity = root.AssemblyLinearVelocity
		const correction = desired - Vector3.new(velocity.X, 0, velocity.Z)
		humanoid:Move(if correction.Magnitude > 0.6 then correction.Unit else Vector3.zero, false)

		if (pos - last).Magnitude < 0.03 then
			stalled += 1
		else
			last = pos
			stalled = 0
		end
		if stalled >= 12 and humanoid.FloorMaterial ~= Enum.Material.Air then
			humanoid.Jump = true
			stalled = 0
		end

		Heartbeat:Wait()
	end

	stop_moving()
	return false
end

const function wait_until_inside(): boolean
	const humanoid, root = State.Humanoid, State.Root
	const deadline = os.clock() + 4

	while os.clock() < deadline and not Stopped() do
		if Inside() and humanoid.FloorMaterial ~= Enum.Material.Air and root.Position.Y < 15 then
			stop_moving()
			return true
		end
		Heartbeat:Wait()
	end

	return Inside()
end

const function wait_until_running(): boolean
	const humanoid, root = State.Humanoid, State.Root
	const deadline = os.clock() + 2

	while os.clock() < deadline and not Stopped() do
		const velocity = root.AssemblyLinearVelocity
		if humanoid:GetState() == Enum.HumanoidStateType.Running and math.abs(velocity.Y) < 1 then
			return true
		end
		Heartbeat:Wait()
	end

	return false
end

--- Run west off the ramp and stop after landing on the converter's side table.
const function drop_to_table(): boolean
	const humanoid, root = State.Humanoid, State.Root
	const deadline = os.clock() + 6
	local airborne = false

	humanoid:Move(RAMP_DIRECTION, false)
	while os.clock() < deadline and not Stopped() do
		Heartbeat:Wait()

		const pos = root.Position
		const floor = humanoid.FloorMaterial
		if floor == Enum.Material.Air then
			airborne = true
		elseif airborne then
			break
		end

		if Inside() or pos.Y < 65 then
			break
		end
		humanoid:Move(RAMP_DIRECTION, false)
	end

	stop_moving()
	const pos = root.Position
	if pos.Y < 80 or pos.Y > 85 or pos.X < 288 or pos.X > 298 or pos.Z < -52 or pos.Z > -39 then
		return false
	end

	return wait_until_running()
end

--- Jump from the table and actively brake over the shaft until gravity takes over.
const function jump_into_shaft(): boolean
	const humanoid, root = State.Humanoid, State.Root
	if not wait_until_running() then
		return false
	end

	const start = root.Position
	const dx, dz = SHAFT_CENTER.X - start.X, SHAFT_CENTER.Z - start.Z
	if dx * dx + dz * dz > 12 * 12 then
		return false
	end

	const speed = math.max(humanoid.WalkSpeed, 16)
	humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
	humanoid.Jump = true
	Heartbeat:Wait()
	humanoid.Jump = false

	for _ = 1, 180 do
		if Stopped() then
			return false
		end

		const pos = root.Position
		if pos.Y < 20 then
			stop_moving()
			return true
		end

		const to_x, to_z = SHAFT_CENTER.X - pos.X, SHAFT_CENTER.Z - pos.Z
		const distance = math.sqrt(to_x * to_x + to_z * to_z)
		const desired_speed = math.min(speed, distance * 5)
		const desired = if distance > 0.01
			then Vector3.new(to_x / distance * desired_speed, 0, to_z / distance * desired_speed)
			else Vector3.zero

		const velocity = root.AssemblyLinearVelocity
		const correction = desired - Vector3.new(velocity.X, 0, velocity.Z)
		humanoid:Move(if correction.Magnitude > 0.8 then correction.Unit else Vector3.zero, false)
		Heartbeat:Wait()
	end

	stop_moving()
	return false
end

const function Enter(): boolean
	const console = assert(State.Console)
	if Inside() then
		return true
	end

	for _ = 1, 3 do
		if Stopped() then
			stop_moving()
			return false
		end
		if Inside() then
			return true
		end

		if not near_approach() then
			console.Status(nil, "Heading to Tunnel Bear ramp")
			if not Reach(LAUNCH, "Tunnel Bear") then
				if not Reach(APPROACH, "Tunnel Bear") then
					stop_moving()
					return false
				end
			end
		end

		console.Status(nil, "Climbing to Tunnel Bear tunnel")
		const current = State.Root.Position
		const launch_x, launch_z = LAUNCH.X - current.X, LAUNCH.Z - current.Z
		const at_launch = current.Y >= 95 and launch_x * launch_x + launch_z * launch_z <= 25
		if not at_launch then
			if not steer_to(RAMP_ENTRY, 1.5, 15) then
				continue
			end
			if not steer_to(LAUNCH, 1.2, 20) or State.Root.Position.Y < 95 then
				continue
			end
		end

		console.Status(nil, "Jumping into Tunnel Bear tunnel")
		if not drop_to_table() then
			continue
		end
		if jump_into_shaft() and wait_until_inside() then
			return true
		end
	end

	stop_moving()
	return Inside()
end

return {
	LAUNCH = LAUNCH,
	Inside = Inside,
	Enter = Enter,
}
