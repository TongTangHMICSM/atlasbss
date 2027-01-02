-- Positions the player for Wild Windy Bee's red wind-gust warning.
local State = require("@s/state")
local Listeners = require("@s/core/listeners")

-- Stay on the gust's outer side instead of sitting directly below the bee.
const STAND_OFFSET = 18
const MIN_WIND_CLEARANCE = 10
-- Gust warnings are the large red disks (radius 36). The smaller disks
-- (diameter 39) mark the tornado attack and must not be entered on purpose.
const MIN_GUST_DIAMETER = 48
const NEARBY = 240
const FIELD_MARGIN = 4
const RING_STEPS = 32

type Candidate = { Part: BasePart, Position: Vector3 }

const candidates: { [BasePart]: boolean? } = {}

const function consider(instance: Instance)
	if not instance:IsA("BasePart") then
		return
	end
	const color = instance.Color
	if color.R >= 0.55 and color.G <= 0.4 and color.B <= 0.4 then
		candidates[instance] = true
	end
end

-- Templates already in ReplicatedStorage are not warning instances. Catch any
-- warning already alive when this module is loaded, then follow new additions.
for _, instance in workspace:GetChildren() do
	consider(instance)
end
const particles = workspace:FindFirstChild("Particles")
if particles then
	for _, instance in particles:GetChildren() do
		consider(instance)
	end
end
Listeners.Add("windyGustCandidates", workspace.DescendantAdded:Connect(consider))

const function horizontal_distance_sq(a: Vector3, b: Vector3): number
	const dx, dz = a.X - b.X, a.Z - b.Z
	return dx * dx + dz * dz
end

const function is_red_area(part: BasePart, windy_position: Vector3): boolean
	if not part.Parent or not part:IsDescendantOf(workspace) then
		return false
	end
	if part:IsDescendantOf(State.Character) then
		return false
	end
	const color = part.Color
	if color.R < 0.55 or color.G > 0.42 or color.B > 0.42 then
		return false
	end
	if part.Transparency >= 0.999 then
		return false
	end
	const size = part.Size
	if size.Y > 3 or math.abs(part.CFrame.UpVector.Y) < 0.8 then
		return false
	end
	if part:FindFirstChildOfClass("CylinderMesh") then
		-- Circular ground warning. Only the larger gust indicator is useful.
		if math.min(size.X, size.Z) < MIN_GUST_DIAMETER then
			return false
		end
	elseif math.max(size.X, size.Z) < 8 or math.min(size.X, size.Z) < 1.2 then
		-- Flat rectangular warning.
		return false
	end
	if math.abs(part.Position.Y - windy_position.Y) > 80 then
		return false
	end
	return horizontal_distance_sq(part.Position, windy_position) <= NEARBY * NEARBY
end

--- Nearest point inside the red warning that is not directly under Windy Bee.
const function inside_point(part: BasePart, windy_position: Vector3, player_position: Vector3): Vector3?
	const margin = math.min(2, math.min(part.Size.X, part.Size.Z) * 0.15)
	const half_x = math.max(part.Size.X / 2 - margin, 0)
	const half_z = math.max(part.Size.Z / 2 - margin, 0)
	const circular = part:FindFirstChildOfClass("CylinderMesh") ~= nil
	const step = if circular then 3 else 2.5
	const steps_x = math.clamp(math.ceil(half_x * 2 / step), 1, 32)
	const steps_z = math.clamp(math.ceil(half_z * 2 / step), 1, 32)

	local nearest: Vector3?
	local nearest_travel = math.huge
	local clear_fallback: Vector3?
	local clearest = MIN_WIND_CLEARANCE * MIN_WIND_CLEARANCE

	for ix = 0, steps_x do
		const x = -half_x + 2 * half_x * ix / steps_x
		for iz = 0, steps_z do
			const z = -half_z + 2 * half_z * iz / steps_z
			-- Elliptical scaling still lies within the unit circle.
			const inside_circle = half_x > 0
				and half_z > 0
				and x * x / (half_x * half_x) + z * z / (half_z * half_z) <= 1
			if not circular or inside_circle then
				const point = part.CFrame:PointToWorldSpace(Vector3.new(x, 0, z))
				const clearance = horizontal_distance_sq(point, windy_position)
				const travel = horizontal_distance_sq(point, player_position)
				if clearance > clearest then
					clearest = clearance
					clear_fallback = point
				end
				if clearance >= MIN_WIND_CLEARANCE * MIN_WIND_CLEARANCE and travel < nearest_travel then
					nearest_travel = travel
					nearest = point
				end
			end
		end
	end

	-- If the whole warning is close to the bee, use its furthest red point.
	return nearest or clear_fallback
end

const function in_fight_field(part: BasePart, field: string?): boolean
	if not field or State.FieldName ~= field or not State.FieldPosition or not State.FieldSize then
		return true
	end
	const margin = 8
	return math.abs(part.Position.X - State.FieldPosition.X) <= State.FieldSize.X / 2 + margin
		and math.abs(part.Position.Z - State.FieldPosition.Z) <= State.FieldSize.Z / 2 + margin
end

--- A visible red gust warning at the current fight, if one is active.
const function FindWarning(windy_root: BasePart, field: string?): Candidate?
	const windy_position = windy_root.Position
	const player_position = State.Root.Position
	local best: Vector3?
	local best_part: BasePart?
	local best_travel = math.huge

	for part in candidates do
		if not part.Parent then
			candidates[part] = nil
		elseif in_fight_field(part, field) and is_red_area(part, windy_position) then
			const point = inside_point(part, windy_position, player_position)
			if point then
				const travel = horizontal_distance_sq(point, player_position)
				if travel < best_travel then
					best_travel = travel
					best = point
					best_part = part
				end
			end
		end
	end

	if best and best_part then
		return { Part = best_part, Position = best }
	end
	return nil
end

const function inside_field(position: Vector3, field_position: Vector3, field_size: Vector3): boolean
	return math.abs(position.X - field_position.X) <= field_size.X / 2 - FIELD_MARGIN
		and math.abs(position.Z - field_position.Z) <= field_size.Z / 2 - FIELD_MARGIN
end

--- A waiting point in the field, 18 studs from Windy Bee and not underneath it.
const function stand_point(windy_root: BasePart, field: string): Vector3
	const windy_position = windy_root.Position
	const player_position = State.Root.Position
	const field_position = if State.FieldName == field and State.FieldPosition then State.FieldPosition else windy_position
	const field_size = if State.FieldName == field and State.FieldSize then State.FieldSize else Vector3.new(48, 0, 48)

	local best: Vector3?
	local best_travel = math.huge
	for step = 0, RING_STEPS - 1 do
		const angle = step / RING_STEPS * math.pi * 2
		const point = Vector3.new(
			windy_position.X + math.cos(angle) * STAND_OFFSET,
			windy_position.Y,
			windy_position.Z + math.sin(angle) * STAND_OFFSET
		)
		if inside_field(point, field_position, field_size) then
			const travel = horizontal_distance_sq(point, player_position)
			if travel < best_travel then
				best_travel = travel
				best = point
			end
		end
	end
	if best then
		return best
	end

	-- Field smaller than the ring or Windy very close to a corner.
	const dx, dz = field_position.X - windy_position.X, field_position.Z - windy_position.Z
	const length = math.sqrt(dx * dx + dz * dz)
	if length > 0.1 then
		const distance = math.min(STAND_OFFSET, length)
		return Vector3.new(windy_position.X + dx / length * distance, windy_position.Y, windy_position.Z + dz / length * distance)
	end
	return Vector3.new(field_position.X, windy_position.Y, field_position.Z)
end

--- Moves into the red gust area when shown, otherwise waits in field at range.
--- Returns the status phrase for the hunt task.
const function Guide(windy_root: BasePart, field: string): string
	const warning = FindWarning(windy_root, field)
	const target = if warning then warning.Position else stand_point(windy_root, field)
	const me = State.Root.Position
	const dx, dz = target.X - me.X, target.Z - me.Z
	const distance = math.sqrt(dx * dx + dz * dz)
	const stop_distance = if warning then 1 else 2.5
	if distance > stop_distance then
		State.Humanoid:Move(Vector3.new(dx / distance, 0, dz / distance), false)
	else
		State.Humanoid:Move(Vector3.zero, false)
	end
	return if warning then "Entering Windy Bee red gust area in" else "Getting blown away by Windy Bee in"
end

return {
	Guide = Guide,
	FindWarning = FindWarning,
	StandPoint = stand_point,
	InsidePoint = inside_point,
	IsRedArea = is_red_area,
}
