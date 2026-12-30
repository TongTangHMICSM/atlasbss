export type FieldZone = {
	read Position: Vector3,
	read Size: Vector3,
}

export type AnomalyNode = {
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
}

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
				if node.solid and not node.locked and rise >= -5 and rise <= 26 then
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
	path_clear = path_clear,
	recover = recover,
}
