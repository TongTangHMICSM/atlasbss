export type FieldZone = {
	read Position: Vector3,
	read Size: Vector3,
}

export type AnomalyNode = {
	read name: string?,
	read position: Vector3,
	read index: number?,
	read on: boolean?,
	read radius: number?,
	read solid: boolean?,
	read locked: boolean?,
	read up: boolean?,
	read tenacious: boolean?,
	read need: number?,
	read meter: number?,
	read token: boolean?,
}

-- A normal jump from the field floor reaches about 18.8 studs of root height.
-- A jump from a solid shoot triggers the minigame spring and carries the
-- player roughly 23-24 studs sideways before landing back on a shoot.
const BAMBOO_GROUND_RISE = 18.5
const BAMBOO_JUMP_GAP = 24
const BAMBOO_SPRING_RISE = 35
const BAMBOO_DROP = 60
-- Measured horizontal air-control acceleration during a shoot spring jump
-- (0 -> ~60 studs/s in about 0.45s). Used to brake before overshooting.
const BAMBOO_AIR_ACCEL = 135

const Plan = {
	Folders = {
		["Bamboo Field"] = "BambooMinigame",
		["Sunflower Field"] = "SunflowerBeamsAnomaly",
		["Rose Field"] = "BrambleAnomaly",
	},

	Fields = {
		BambooMinigame = "Bamboo Field",
		SunflowerBeamsAnomaly = "Sunflower Field",
		BrambleAnomaly = "Rose Field",
	},

	Names = {
		BambooMinigame = "Bamboo Shoots",
		SunflowerBeamsAnomaly = "Sunflower Beams",
		BrambleAnomaly = "Rose Bud Brambles",
	},

	Order = { "BambooMinigame", "SunflowerBeamsAnomaly", "BrambleAnomaly" },
}

const function gap(a: Vector3, b: Vector3): number
	const dx, dz = a.X - b.X, a.Z - b.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function limits(field: FieldZone, margin: number): (number, number)
	const half_x, half_z = field.Size.X * 0.5, field.Size.Z * 0.5
	const inset_x = math.min(margin, math.max(0, half_x - 1))
	const inset_z = math.min(margin, math.max(0, half_z - 1))
	return half_x - inset_x, half_z - inset_z
end

const function contains(field: FieldZone, position: Vector3, margin: number?): boolean
	const x, z = limits(field, margin or 2)
	return math.abs(position.X - field.Position.X) <= x and math.abs(position.Z - field.Position.Z) <= z
end

const function clamp(field: FieldZone, position: Vector3): Vector3
	const x, z = limits(field, 2)
	return Vector3.new(
		math.clamp(position.X, field.Position.X - x, field.Position.X + x),
		field.Position.Y + 3,
		math.clamp(position.Z, field.Position.Z - z, field.Position.Z + z)
	)
end

const function same_beam(index: number?, good: number?): boolean
	if good == nil or index == nil then
		return false
	end
	return index == good or tostring(index) == tostring(good)
end

const function clear_of_red(position: Vector3, nodes: { AnomalyNode }, good: number?): boolean
	for _, node in nodes do
		if not same_beam(node.index, good) and node.on and gap(position, node.position) < (node.radius or 13.5) + 3 then
			return false
		end
	end
	return true
end

const function recover(field: FieldZone, me: Vector3, clear: (Vector3) -> boolean): Vector3?
	const preferred = clamp(field, me)
	local best: Vector3?
	local best_score: number?

	const function consider(position: Vector3)
		const candidate = clamp(field, position)
		if not clear(candidate) then
			return
		end

		const px, pz = candidate.X - preferred.X, candidate.Z - preferred.Z
		const mx, mz = candidate.X - me.X, candidate.Z - me.Z
		const score = px * px + pz * pz + 0.15 * (mx * mx + mz * mz)

		if not best_score or score < best_score then
			best, best_score = candidate, score
		end
	end

	consider(preferred)
	if best then
		return best
	end

	for _, radius in { 8, 16, 24, 40 } do
		for i = 0, 15 do
			const angle = i * math.pi / 8
			consider(
				Vector3.new(
					preferred.X + math.cos(angle) * radius,
					preferred.Y,
					preferred.Z + math.sin(angle) * radius
				)
			)
		end
	end

	for x = 1, 5 do
		for z = 1, 5 do
			consider(
				Vector3.new(
					field.Position.X + field.Size.X * (x / 6 - 0.5),
					preferred.Y,
					field.Position.Z + field.Size.Z * (z / 6 - 0.5)
				)
			)
		end
	end

	return best
end

const function point(
	kind: string,
	field: FieldZone,
	me: Vector3,
	nodes: { AnomalyNode },
	good: number?,
	safe: ((Vector3) -> boolean)?,
	tenacious: boolean?
): (Vector3?, string?)
	const is_safe = safe or function()
		return true
	end

	local best: Vector3?
	local best_score: number?
	local action: string?

	const function consider(position: Vector3, score: number, description: string)
		if not contains(field, position, 2) or not is_safe(position) then
			return
		end

		if not best_score or score > best_score then
			best, best_score, action = position, score, description
		end
	end

	if kind == "BambooMinigame" then
		for _, node in nodes do
			if not node.locked and not node.solid and node.position.Y <= me.Y + 8 then
				const progress = (node.meter or 0) / math.max(1, node.need or 1)
				consider(
					Vector3.new(node.position.X, me.Y, node.position.Z),
					1000 + progress * 30 - gap(me, node.position),
					"Grow Bamboo Shoot"
				)
			end
		end

		if not best then
			for _, node in nodes do
				const rise = node.position.Y - me.Y
				if node.solid and rise >= -5 and rise <= 26 then
					consider(
						node.position,
						rise * 5 - gap(me, node.position),
						if rise > 2 then "Jump to Bamboo Shoot" else "Stand on Bamboo Shoot"
					)
				end
			end
		end
	elseif kind == "BrambleAnomaly" then
		const ground_y = field.Position.Y + 3
		for _, node in nodes do
			if node.up then
				const progress = (node.meter or 0) / math.max(1, node.need or 1)
				const priority = if tenacious and node.tenacious then 1000 else 0
				consider(
					Vector3.new(node.position.X, ground_y, node.position.Z),
					priority + progress * 30 - gap(me, node.position),
					"Gather pollen beside " .. (if node.tenacious then "Tenacious Bramble" else "Bramble")
				)
			end
		end
	elseif kind == "SunflowerBeamsAnomaly" then
		const function clear(position: Vector3): boolean
			return is_safe(position) and clear_of_red(position, nodes, good)
		end

		for _, node in nodes do
			if same_beam(node.index, good) and node.on then
				for i = 0, 12 do
					const angle = i * math.pi / 6
					const radius = if i == 0 then 0 else math.max(0, (node.radius or 13.5) - 5)
					const position = Vector3.new(
						node.position.X + math.cos(angle) * radius,
						field.Position.Y + 3,
						node.position.Z + math.sin(angle) * radius
					)
					if clear(position) then
						consider(position, 100 - gap(me, position), "Gather in white Sunflower Beam")
					end
				end
			end
		end

		if not best then
			const position = recover(field, me, clear)
			if position then
				consider(position, -100, "Avoid red Sunflower Beams")
			end
		end
	end

	return best, action
end

--- Picks the first shoot on a shortest reachable path to the token shoot.
--- `fromName` is the solid shoot the player last stood on; nil means the field
--- floor at `fromY`. The path only climbs or moves sideways between shoots, and
--- every edge is a jump the player can actually make.
const function bamboo_target(
	nodes: { AnomalyNode },
	fromName: string?,
	fromY: number
): (Vector3?, string?)
	const solids: { AnomalyNode } = {}
	local token_index: number? = nil
	for _, node in nodes do
		if node.solid then
			table.insert(solids, node)
			if node.token then
				token_index = #solids
			end
		end
	end
	if #solids == 0 then
		return nil, nil
	end
	if not token_index then
		local highest = -math.huge
		for i, node in ipairs(solids) do
			if node.position.Y > highest then
				token_index, highest = i, node.position.Y
			end
		end
	end

	local start_index: number? = nil
	if fromName then
		for i, node in ipairs(solids) do
			if node.name == fromName then
				start_index = i
				break
			end
		end
	end

	const parent: { [number]: number } = {}
	const queue: { number } = {}
	if start_index then
		parent[start_index] = 0
		table.insert(queue, start_index)
	else
		for i, node in ipairs(solids) do
			const rise = node.position.Y - fromY
			if rise >= -1 and rise <= BAMBOO_GROUND_RISE then
				parent[i] = 0
				table.insert(queue, i)
			end
		end
	end

	local found = false
	local head = 1
	while head <= #queue do
		const i = queue[head]
		head += 1
		if i == token_index then
			found = true
			break
		end
		const a = solids[i]
		for j, b in ipairs(solids) do
			if parent[j] == nil then
				const rise = b.position.Y - a.position.Y
				if rise >= -1 and gap(a.position, b.position) <= BAMBOO_JUMP_GAP then
					parent[j] = i
					table.insert(queue, j)
				end
			end
		end
	end
	if not found then
		return nil, nil
	end
	if start_index and token_index == start_index then
		return nil, "On Token Bamboo Shoot"
	end

	local current = token_index
	if start_index then
		while parent[current] ~= start_index do
			current = parent[current]
		end
	else
		while parent[current] ~= nil and parent[current] ~= 0 do
			current = parent[current]
		end
	end

	const target = solids[current]
	return target.position, "Jump to Bamboo Shoot"
end

--- Horizontal steering while flying between shoots. Accelerate toward the
--- target until the remaining distance equals the stopping distance, then
--- brake directly against the current horizontal velocity. Returns nil when
--- the player is already parked above the target and should not push at all.
const function bamboo_air_direction(position: Vector3, velocity: Vector3, target: Vector3): Vector3?
	const dx, dz = target.X - position.X, target.Z - position.Z
	const distance = math.sqrt(dx * dx + dz * dz)
	const vx, vz = velocity.X, velocity.Z
	const speed = math.sqrt(vx * vx + vz * vz)

	if distance < 0.35 and speed < 1.5 then
		return nil
	end

	if distance > 0.01 then
		const ux, uz = dx / distance, dz / distance
		const along = vx * ux + vz * uz
		const stopping = if along > 0 then along * along / (2 * BAMBOO_AIR_ACCEL) else 0
		if along <= 0 or distance > stopping + 0.15 then
			return Vector3.new(ux, 0, uz)
		end
	end

	if speed > 0.5 then
		return Vector3.new(-vx / speed, 0, -vz / speed)
	end
	return nil
end

--- Shortest covering jump route from the current shoot (or field floor when
--- `fromName` is nil) through every unvisited non-peak shoot, ending at the
--- TokenShoot. `visited` is a set of shoot names whose token was collected.
const function bamboo_tour(
	nodes: { AnomalyNode },
	visited: { [string]: boolean? },
	fromName: string?,
	fromY: number
): { string }?
	const solids: { AnomalyNode } = {}
	local peak_index: number? = nil
	for _, node in nodes do
		if node.solid then
			table.insert(solids, node)
			if node.token then
				peak_index = #solids
			end
		end
	end
	if not peak_index then
		return nil
	end

	local start_index: number? = nil
	if fromName then
		for i, node in ipairs(solids) do
			if node.name == fromName then
				start_index = i
				break
			end
		end
	end

	const targets: { AnomalyNode } = {}
	for i, node in ipairs(solids) do
		if i ~= peak_index and i ~= start_index and node.name and not visited[node.name] then
			table.insert(targets, node)
		end
	end

	const peak = solids[peak_index]
	const m = #targets
	if m == 0 then
		return { peak.name :: string }
	end

	const function can_jump(a: AnomalyNode, b: AnomalyNode): boolean
		const rise = b.position.Y - a.position.Y
		return rise >= -BAMBOO_DROP and rise <= BAMBOO_SPRING_RISE and gap(a.position, b.position) <= BAMBOO_JUMP_GAP
	end

	const full = bit32.lshift(1, m) - 1
	const INF = 1e30
	const dp = table.create(full + 1)
	const parent = table.create(full + 1)
	for mask = 0, full do
		dp[mask] = table.create(m, INF)
		parent[mask] = table.create(m, -1)
	end

	const start_node = if start_index then solids[start_index] else nil
	for j = 1, m do
		const target = targets[j]
		const bit = bit32.lshift(1, j - 1)
		if start_node then
			if can_jump(start_node, target) then
				dp[bit][j] = gap(start_node.position, target.position)
			end
		else
			const rise = target.position.Y - fromY
			if rise >= -1 and rise <= BAMBOO_GROUND_RISE then
				dp[bit][j] = 0
			end
		end
	end

	for mask = 1, full do
		const row = dp[mask]
		for last = 1, m do
			const current = row[last]
			if current < INF then
				const a = targets[last]
				for nxt = 1, m do
					const bit = bit32.lshift(1, nxt - 1)
					if bit32.band(mask, bit) == 0 then
						const b = targets[nxt]
						if can_jump(a, b) then
							const next_mask = mask + bit
							const cost = current + gap(a.position, b.position)
							if cost < dp[next_mask][nxt] then
								dp[next_mask][nxt] = cost
								parent[next_mask][nxt] = last
							end
						end
					end
				end
			end
		end
	end

	local best_cost, best_last = INF, nil
	for last = 1, m do
		const current = dp[full][last]
		if current < INF and can_jump(targets[last], peak) then
			const cost = current + gap(targets[last].position, peak.position)
			if cost < best_cost then
				best_cost, best_last = cost, last
			end
		end
	end
	if not best_last then
		return nil
	end

	const route: { string } = {}
	local mask = full
	local current = best_last
	while current ~= -1 do
		table.insert(route, 1, targets[current].name :: string)
		const previous = parent[mask][current]
		mask -= bit32.lshift(1, current - 1)
		current = previous
	end
	table.insert(route, peak.name :: string)
	return route
end

const function path_clear(
	field: FieldZone,
	from: Vector3,
	to: Vector3,
	nodes: { AnomalyNode }?,
	good: number?,
	safe: ((Vector3) -> boolean)?
): boolean
	if not contains(field, to, 2) then
		return false
	end

	const is_safe = safe or function()
		return true
	end
	const distance = gap(from, to)
	const steps = math.max(1, math.ceil(distance / 3))
	const beams = nodes or {}
	local escaped = false

	for i = 0, steps do
		const t = i / steps
		const position = Vector3.new(from.X + (to.X - from.X) * t, from.Y, from.Z + (to.Z - from.Z) * t)
		const clear = is_safe(position) and clear_of_red(position, beams, good)

		if clear then
			escaped = true
		elseif escaped or i == steps then
			return false
		end
	end

	return true
end

return {
	Folders = Plan.Folders,
	Fields = Plan.Fields,
	Names = Plan.Names,
	Order = Plan.Order,

	contains = contains,
	clamp = clamp,
	point = point,
	bamboo_target = bamboo_target,
	bamboo_air_direction = bamboo_air_direction,
	bamboo_tour = bamboo_tour,
	path_clear = path_clear,
	recover = recover,
}
