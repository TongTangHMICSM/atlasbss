-- Collects visible hidden stickers. The auto collector walks to a reachable
-- waypoint within the sticker's ClickDetector range before clicking it, and
-- keeps direct ClickDetector firing as a fallback when no walk is possible.
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Movement = require("@s/movement")
const Pathfinding = require("@s/movement/pathfinding")
const Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")
const Walk = require("@s/movement/walk")

const RETRY_SECONDS = 3
const DIRECT_RADIUS = 8
const MAX_WALK_ATTEMPTS = 2
const APPROACH_MARGIN = 0.5

const clicked_at: { [BasePart]: number } = setmetatable({}, { __mode = "k" }) :: any

const function click_detector_of(part: Instance): ClickDetector?
	if not part:IsA("BasePart") then
		return nil
	end

	const detector = part:FindFirstChild("ClickDetector")
	if not detector or not detector:IsA("ClickDetector") then
		return nil
	end
	if detector.MaxActivationDistance <= 0 then
		return nil
	end
	return detector
end

const function fire(detector: ClickDetector): boolean
	if type(getconnections) == "function" then
		const ok, connections = pcall(getconnections, detector.MouseClick)
		if ok and type(connections) == "table" then
			local fired = false
			for _, connection in ipairs(connections) do
				const callback = connection.Function
				if type(callback) == "function" and pcall(callback) then
					fired = true
				end
			end
			if fired then
				return true
			end
		end
	end

	if type(fireclickdetector) == "function" then
		return (pcall(fireclickdetector, detector, 1000000000))
	end

	return false
end

const function visible_entries(folder: Instance, time: number): { { part: BasePart, detector: ClickDetector, distance: number } }
	local root = State.Root
	const origin = if root then root.Position else Vector3.zero
	local entries = {}

	for _, part in ipairs(folder:GetChildren()) do
		if not part:IsA("BasePart") then
			continue
		end
		if clicked_at[part] and time - clicked_at[part] < RETRY_SECONDS then
			continue
		end

		const detector = click_detector_of(part)
		if detector then
			table.insert(entries, {
				part = part,
				detector = detector,
				distance = (part.Position - origin).Magnitude,
			})
		end
	end

	table.sort(entries, function(a, b)
		return a.distance < b.distance
	end)
	return entries
end

const function collect_direct(folder: Instance, time: number): number
	local clicked = 0

	for _, part in ipairs(folder:GetChildren()) do
		if not part:IsA("BasePart") then
			continue
		end
		if clicked_at[part] and time - clicked_at[part] < RETRY_SECONDS then
			continue
		end

		const detector = click_detector_of(part)
		if detector and fire(detector) then
			clicked_at[part] = time
			clicked += 1
		end
	end

	return clicked
end

--- Immediate collection used by the "Collect Hidden Stickers Now" button.
const function CollectHiddenDirect(now: number?): number
	const folder = workspace:FindFirstChild("HiddenStickers")
	if not folder then
		return 0
	end
	return collect_direct(folder, now or os.clock())
end

const function approach_candidates(sticker: Vector3, max_distance: number): { { position: Vector3, distance: number } }
	const limit = math.max(0, max_distance - APPROACH_MARGIN)
	const candidates = {}
	for _, position in pairs(Waypoints) do
		const distance = (position - sticker).Magnitude
		if distance <= limit then
			table.insert(candidates, { position = position, distance = distance })
		end
	end
	table.sort(candidates, function(a, b)
		return a.distance < b.distance
	end)
	return candidates
end

const function still_ready(character: Model, humanoid: Humanoid): boolean
	return character.Parent ~= nil
		and humanoid.Parent ~= nil
		and humanoid.Health > 0
		and State.Character == character
		and State.Context.Cancelled ~= true
		and not Walk.Stopped(humanoid)
end

--- Walks to the closest reachable waypoint that is inside the sticker's
--- activation range. Returns true only after the character is actually near it.
const function walk_to_sticker(part: BasePart, detector: ClickDetector): boolean
	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root
	if not character or not humanoid or not root then
		return false
	end

	const max_distance = detector.MaxActivationDistance
	const candidates = approach_candidates(part.Position, max_distance)
	const console = State.Console
	local attempts = 0

	for _, candidate in ipairs(candidates) do
		if attempts >= MAX_WALK_ATTEMPTS or not still_ready(character, humanoid) then
			break
		end

		const path = Pathfinding.GetPath(root.Position, candidate.position, StateConfig.cannon, StateConfig.jump_shortcuts)
		if not path then
			continue
		end
		attempts += 1

		if console then
			const distance = (part.Position - root.Position).Magnitude
			console.Log(`Walking to hidden sticker ({math.floor(distance + 0.5)} studs away)`)
		end

		const arrived = Movement.Move(candidate.position, "Hidden Sticker", path, true)
		if not still_ready(character, humanoid) then
			return false
		end
		if arrived and part.Parent and (root.Position - part.Position).Magnitude <= max_distance then
			return true
		end
	end

	return false
end

--- Auto collector: walk up to each sticker when possible, then collect it.
--- Unreachable or stuck stickers still fall back to the legacy direct click.
const function CollectHidden(now: number?): number
	const folder = workspace:FindFirstChild("HiddenStickers")
	if not folder then
		return 0
	end

	const time = now or os.clock()
	const entries = visible_entries(folder, time)
	local clicked = 0
	const console = State.Console

	for _, entry in ipairs(entries) do
		const part, detector = entry.part, entry.detector
		if not part.Parent then
			continue
		end
		if clicked_at[part] and time - clicked_at[part] < RETRY_SECONDS then
			continue
		end

		const character = State.Character
		const humanoid = State.Humanoid
		const root = State.Root
		if not character or not humanoid or not root or humanoid.Health <= 0 or State.Context.Cancelled == true then
			break
		end

		local collected = false
		const distance = (root.Position - part.Position).Magnitude
		local tried_walk = false
		local reached = false

		if distance > DIRECT_RADIUS then
			tried_walk = true
			reached = walk_to_sticker(part, detector)
			if not still_ready(character, humanoid) then
				break
			end
			reached = reached and part.Parent ~= nil
		end

		if reached then
			collected = fire(detector)
		end

		if not collected and not reached and part.Parent then
			collected = fire(detector)
			if collected and tried_walk and console then
				console.Log("Hidden sticker not reached on foot; collected directly")
			end
		end

		if collected then
			clicked_at[part] = time
			clicked += 1
		end
	end

	return clicked
end

return {
	CollectHidden = CollectHidden,
	CollectHiddenDirect = CollectHiddenDirect,
}
