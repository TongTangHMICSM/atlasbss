const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")
const Services = require("@s/services")
const Remotes = require("@s/remotes")
const Listeners = require("@s/core/listeners")
const GatherInterrupt = require("@s/features/gather_interrupt")
const Field = require("@s/movement/field")
const Bamboo = require("@s/features/bamboo")
const Bramble = require("@s/features/bramble")
const InstantConvert = require("@s/features/instant_convert")
const Loot = require("@s/features/loot")
const Farm = require("@s/tasks").Farm
const Sprinklers = require("@s/tasks/farm/sprinklers")
const Items = require("@s/listeners/state").Items

const Movement = require("@s/movement")
const Pathfinding = require("@s/movement/pathfinding")
const Walk = require("@s/movement/walk")
const Plan = require("@s/features/anomalies_plan")
const Webhook = require("@s/integrations/webhook")

const RunService = Services.RunService
const Player = Services.LocalPlayer
const ReplicatedStorage = Services.ReplicatedStorage

const MAX_DURATION = 240
const PROGRESS_TIMEOUT = 55
const RUNE_RETRY = 60
const RUNE_LIST_INTERVAL = 10
const RUNE_SCAN_INTERVAL = 2
const RUNE_START_TIMEOUT = 25
const RUNE_API_RETRY = 5
const SHAPE_CHANGE_CONFIRM = 3
const SHAPE_CHANGE_RETRY = 300
-- Dropped anomaly rewards take priority over lower main-queue tasks (planters).
const POST_LOOT_SECONDS = 40
const POST_LOOT_QUIET = 4
const EMERGENCY_PEAK_SECONDS = 20
const GROW_FARM_RANGE = 18
const GROW_HOLD_SECONDS = 1.2

local rune_api: { runes: any, localRunes: any, events: any }?
local rune_api_checked_at = -math.huge
local rune_api_error = ""
local rune_listener_ready = false
local rune_entries_loaded = false
local last_rune_list = -math.huge
local last_rune_scan = -math.huge
local last_rune_notice = -math.huge
local last_rune_error = ""
const rune_entries: { [any]: any } = {}
const rune_retry: { [any]: number } = {}
const shape_change_retry: { [any]: number } = {}
const rune_states: { [string]: string } = {}
const ready_seen: { [string]: boolean } = {}
const ignored_folders: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
const looted_folders: { [Instance]: boolean } = setmetatable({}, { __mode = "k" }) :: any
type PendingLoot = { Field: string, Folder: Instance }
local pending_loot: PendingLoot? = nil
-- Per BambooMinigame folder: current round id, token-collection visited set
-- and cached shortest covering route.
const bamboo_climbs: { [Instance]: any } = setmetatable({}, { __mode = "k" }) :: any
local worker_status = "Idle"

const function optional_require(name: string): (any?, string?)
	const module = ReplicatedStorage:FindFirstChild(name)
	if not module or not module:IsA("ModuleScript") then
		return nil, `{name} module missing`
	end

	const ok, result = pcall(require, module)
	if ok then
		return result
	end
	return nil, tostring(result)
end

const function GetRuneAPI()
	if rune_api then
		return rune_api
	end
	const now = os.clock()
	if now - rune_api_checked_at < RUNE_API_RETRY then
		return nil
	end
	rune_api_checked_at = now

	const events, events_error = optional_require("Events")
	const runes, runes_error = optional_require("Runes")
	const localRunes, local_rune_error = optional_require("LocalRunes")

	if events and runes and localRunes then
		rune_api_error = ""
		rune_api = {
			runes = runes,
			localRunes = localRunes,
			events = events,
		}
	else
		const errors = {}
		if events_error then
			table.insert(errors, events_error)
		end
		if runes_error then
			table.insert(errors, runes_error)
		end
		if local_rune_error then
			table.insert(errors, local_rune_error)
		end
		rune_api_error = table.concat(errors, "; ")
	end

	return rune_api
end

const function RequestRuneList(api: { runes: any, localRunes: any, events: any })
	const now = os.clock()
	if now - last_rune_list < RUNE_LIST_INTERVAL then
		return
	end
	last_rune_list = now
	pcall(function()
		if type(api.events.ClientCall) == "function" then
			api.events.ClientCall("RuneEvent", "List")
		else
			Remotes.Event.RuneEvent("List")
		end
	end)
end

const function EnsureRuneListener(api: { runes: any, localRunes: any, events: any }): boolean
	if rune_listener_ready and Listeners.Get("anomalies_runes") then
		return true
	end

	-- Events is a ModuleScript whose event objects are children. The module table itself
	-- exposes ClientCall/ClientListen but not the RemoteEvents as fields.
	const events_module = ReplicatedStorage:FindFirstChild("Events")
	const remote = if events_module then events_module:FindFirstChild("RuneOwnEvent") else nil
	if not remote or not remote.OnClientEvent then
		return false
	end

	const ok, connection = pcall(function()
		return remote.OnClientEvent:Connect(function(action: any, list: any)
			if action ~= "List" or type(list) ~= "table" then
				return
			end

			table.clear(rune_entries)
			rune_entries_loaded = true
			for _, entry in list do
				if type(entry) == "table" and entry.ID ~= nil then
					rune_entries[entry.ID] = entry
				end
			end
		end)
	end)

	if ok and connection then
		Listeners.Add("anomalies_runes", connection)
		rune_listener_ready = true
		last_rune_list = -math.huge
		return true
	end

	return false
end

export type ReadyRune = {
	id: any,
	field: string,
	model: Instance,
	entry: any,
	position: Vector3,
}

const function observe_ready(ready: { ReadyRune })
	const current: { [string]: boolean } = {}
	for _, item in ready do
		current[item.field] = true
	end

	for field in ready_seen do
		if not current[field] then
			ready_seen[field] = nil
		end
	end

	for field in current do
		if not ready_seen[field] then
			ready_seen[field] = true
			const kind = Plan.Folders[field]
			if kind then
				Webhook.OnRuneReady(field, Plan.Names[kind] or kind)
			end
		end
	end
end

const function GetReadyRunes(
	active_fields: { [string]: boolean },
	ignore_throttle: boolean?,
	shape_changes: { ReadyRune }?
): { ReadyRune }
	const api = GetRuneAPI()
	const out: { ReadyRune } = {}
	if shape_changes then
		table.clear(shape_changes)
	end
	if not api then
		table.clear(rune_states)
		return out
	end
	const now = os.clock()
	if not ignore_throttle then
		if now - last_rune_scan < RUNE_SCAN_INTERVAL then
			return out
		end
		last_rune_scan = now
	end
	table.clear(rune_states)
	if not EnsureRuneListener(api) then
		return out
	end
	RequestRuneList(api)

	const folder_ok, folder = pcall(api.runes.GetFolder)
	if not folder_ok or not folder then
		return out
	end
	const text_ok, button_text = pcall(function()
		return api.runes.Config.TEXT_BUTTON
	end)
	if not text_ok or type(button_text) ~= "string" then
		return out
	end
	const change_ok, change_text = pcall(function()
		return api.runes.Config.TEXT_BUTTON_CHANGE
	end)

	for _, model in folder:GetChildren() do
		const id = model:GetAttribute("ID")
		if id == nil then
			continue
		end
		const entry = rune_entries[id]
		if not entry then
			continue
		end
		const field_name = entry.Field
		if type(field_name) ~= "string" or not Plan.Folders[field_name] then
			continue
		end

		const text_ok_now, text, _, blocked = pcall(api.localRunes.GetButtonText, Player, model)
		const combo_ok, combo = pcall(api.localRunes.FindCombo, Player, model)
		if entry.Busy then
			rune_states[field_name] = "Busy"
		elseif text_ok_now and type(text) == "string" and text ~= "" then
			local display = string.gsub(text, "^The Rune is ", "")
			display = string.gsub(display, "%.%.%.", "")
			display = string.upper(string.sub(display, 1, 1)) .. string.sub(display, 2)
			if #display > 64 then
				display = string.sub(display, 1, 64)
			end
			rune_states[field_name] = display
		elseif combo_ok and not combo then
			rune_states[field_name] = "No matching Hive Combo"
		else
			rune_states[field_name] = "Not ready"
		end

		const can_change = shape_changes ~= nil
			and change_ok
			and type(change_text) == "string"
			and text_ok_now
			and text == change_text
			and combo_ok
			and not combo
			and not entry.Busy
			and not entry.Hold
			and (shape_change_retry[id] or 0) <= now
		const can_activate = not entry.Busy
			and not entry.Closed
			and not entry.Sunk
			and (rune_retry[id] or 0) <= now
			and not active_fields[field_name]
			and text_ok_now
			and text == button_text
			and not blocked
			and combo_ok
			and combo
		if not can_change and not can_activate then
			continue
		end

		local position: Vector3?
		const cframe = entry.CFrame
		if typeof(cframe) == "CFrame" then
			position = cframe.Position
		elseif typeof(entry.Position) == "Vector3" then
			position = entry.Position
		else
			const pivot_ok, pivot = pcall(function()
				return model:GetPivot()
			end)
			if pivot_ok and typeof(pivot) == "CFrame" then
				position = pivot.Position
			end
		end

		if position then
			const candidate: ReadyRune = {
				id = id,
				field = field_name,
				model = model,
				entry = entry,
				position = position,
			}
			if can_change and shape_changes then
				table.insert(shape_changes, candidate)
			end
			if can_activate then
				table.insert(out, candidate)
			end
		end
	end

	const root = State.Root
	const function by_distance(a: ReadyRune, b: ReadyRune): boolean
		if root then
			const a_distance = (a.position - root.Position).Magnitude
			const b_distance = (b.position - root.Position).Magnitude
			if a_distance ~= b_distance then
				return a_distance < b_distance
			end
		end
		return tostring(a.id) < tostring(b.id)
	end
	table.sort(out, by_distance)
	if shape_changes then
		table.sort(shape_changes, by_distance)
	end
	observe_ready(out)
	return out
end

const function FindActive(): ({ [string]: boolean }, string?, string?, Instance?, BasePart?)
	const active_fields: { [string]: boolean } = {}
	const happenings = workspace:FindFirstChild("Happenings")
	const zones = workspace:FindFirstChild("FlowerZones")
	if not happenings or not zones then
		return active_fields
	end

	local found_field: string?
	local found_kind: string?
	local found_folder: Instance?
	local found_zone: BasePart?

	for _, kind in Plan.Order do
		const folder = happenings:FindFirstChild(kind)
		const field_name = Plan.Fields[kind]
		if folder and field_name then
			active_fields[field_name] = true
			if not found_folder and not ignored_folders[folder] then
				const zone = zones:FindFirstChild(field_name)
				if zone and zone:IsA("BasePart") then
					found_field, found_kind, found_folder, found_zone = field_name, kind, folder, zone
				end
			end
		end
	end

	return active_fields, found_field, found_kind, found_folder, found_zone
end

export type AnomalyStatusRow = {
	field: string,
	kind: string,
	name: string,
	active: boolean,
	summary: string,
	detail: string,
	rune: string,
	rune_ready: boolean,
}

export type AnomaliesStatus = {
	rows: { AnomalyStatusRow },
	worker: string,
	active_count: number,
	diagnostic: string,
}

const function GetStatus(): AnomaliesStatus
	const rows: { AnomalyStatusRow } = {}
	const happenings = workspace:FindFirstChild("Happenings")
	const api = GetRuneAPI()
	const ready_fields: { [string]: boolean } = {}
	const rune_display: { [string]: string } = {}
	const active_fields: { [string]: boolean } = {}
	if happenings then
		for _, kind in Plan.Order do
			const field_name = Plan.Fields[kind]
			if field_name and happenings:FindFirstChild(kind) then
				active_fields[field_name] = true
			end
		end
	end

	if api then
		const ready_ok, ready = pcall(GetReadyRunes, active_fields, true)
		if ready_ok and type(ready) == "table" then
			for _, item in ready do
				ready_fields[item.field] = true
			end
		end
		for field_name, state in rune_states do
			rune_display[field_name] = state
		end
	end

	local active_count = 0
	for _, kind in Plan.Order do
		const field_name = Plan.Fields[kind]
		const name = Plan.Names[kind]
		const folder = if happenings then happenings:FindFirstChild(kind) else nil
		const is_active = folder ~= nil
		local summary = "No active anomaly"
		local detail = ""

		if folder then
			active_count += 1
			const parts = {}
			const ok = pcall(function()
				const function attribute(key: string): number?
					const value = folder:GetAttribute(key)
					return if type(value) == "number" then value else nil
				end

				const level = attribute("Level")
				const rosebud = attribute("RosebudLevel")
				const meter = attribute("Meter")
				const score = attribute("Score")

				if rosebud then
					table.insert(parts, `Rosebud {math.floor(rosebud + 0.5)}`)
				elseif level then
					table.insert(parts, `Level {math.floor(level + 0.5)}`)
				end
				if meter then
					table.insert(parts, `Meter {math.floor(meter + 0.5)}`)
				elseif score then
					table.insert(parts, `Score {math.floor(score + 0.5)}`)
				end
			end)
			if not ok then
				table.clear(parts)
			end
			detail = table.concat(parts, " · ")
			summary = if detail ~= "" then `{name} · {detail}` else name
		end

		const rune_ready = ready_fields[field_name] == true
		const rune_text = rune_display[field_name]
		table.insert(rows, {
			field = field_name,
			kind = kind,
			name = name,
			active = is_active,
			summary = summary,
			detail = detail,
			rune = if rune_ready then "Ready" elseif not api then "Unavailable" elseif rune_text then rune_text elseif not rune_entries_loaded then "Waiting for rune list" else "No rune",
			rune_ready = rune_ready,
		})
	end

	local diagnostic: string
	if not happenings then
		diagnostic = "Detector: workspace.Happenings missing"
	elseif active_count > 0 then
		const names = {}
		for _, row in rows do
			if row.active then
				const folder = happenings:FindFirstChild(row.kind)
				const skipped = folder ~= nil and ignored_folders[folder] == true
				table.insert(names, if skipped then `{row.kind} (no reward token)` else row.kind)
			end
		end
		diagnostic = `Detector: active {table.concat(names, ", ")}`
	else
		const unknown = {}
		for _, child in happenings:GetChildren() do
			const name = child.Name
			if
				name ~= "BrickBlooms"
				and name ~= "PoppablePlants"
				and name ~= "Puffshrooms"
				and name ~= Plan.Order[1]
				and name ~= Plan.Order[2]
				and name ~= Plan.Order[3]
			then
				table.insert(unknown, name)
			end
		end
		diagnostic = if #unknown > 0
			then `Detector: watching Happenings (unrecognised: {table.concat(unknown, ", ")})`
			else "Detector: watching workspace.Happenings"
		if rune_api_error ~= "" then
			diagnostic = `{diagnostic} · Rune API: {string.sub(rune_api_error, 1, 90)}`
		end
	end
	if StateConfig.anomalies_activate == true and last_rune_error ~= "" then
		diagnostic = `{diagnostic} · Rune: {string.sub(last_rune_error, 1, 90)}`
	end

	local worker = worker_status
	if StateConfig.anomalies_enabled ~= true then
		worker = "Idle (Auto Farm Anomalies off)"
	elseif not GatherInterrupt.AllowedTask("anomalies") then
		worker = "Blocked by Gather Interrupt whitelist"
	elseif StateConfig.autofarm ~= true or not State.Active then
		worker = "Idle (Auto Farm off)"
	end

	return {
		rows = rows,
		worker = worker,
		active_count = active_count,
		diagnostic = diagnostic,
	}
end

const function snapshot(kind: string, folder: Instance): ({ Plan.AnomalyNode }?, number?)
	const nodes: { Plan.AnomalyNode } = {}
	const ok, good = pcall(function()
		for _, model in folder:GetChildren() do
			if kind == "SunflowerBeamsAnomaly" then
				const raw = model:GetAttribute("Pos")
				if typeof(raw) == "Vector3" then
					local position = raw
					const velocity = model:GetAttribute("Vel")
					const at = model:GetAttribute("At")
					if typeof(velocity) == "Vector3" and type(at) == "number" then
						position += velocity * math.clamp(workspace:GetServerTimeNow() - at, 0, 0.3)
					end
					table.insert(nodes, {
						position = position,
						index = tonumber(string.match(model.Name, "(%d+)$")),
						on = model:GetAttribute("On") == true,
						radius = model:GetAttribute("Radius"),
					})
				end
			else
				const part_name = if kind == "BambooMinigame" then "Platform" else "Top"
				const part = model:FindFirstChild(part_name)
				if part and part:IsA("BasePart") then
					local position = part.Position
					if kind == "BambooMinigame" then
						position += Vector3.new(0, part.Size.X * 0.5 + 3, 0)
					end
					table.insert(nodes, {
						name = model.Name,
						position = position,
						solid = model:GetAttribute("Solid") == true,
						locked = model:GetAttribute("Locked") == true,
						up = model:GetAttribute("State") == "Up",
						tenacious = model:GetAttribute("Tenacious") == true,
						need = model:GetAttribute("Need"),
						meter = model:GetAttribute("Meter"),
						token = if kind == "BambooMinigame" then model:GetAttribute("TokenShoot") == true else nil,
					})
				end
			end
		end
		return folder:GetAttribute("Good")
	end)

	if not ok then
		return nil
	end
	return nodes, typeof(good) == "number" and good or tonumber(good)
end

const function same_folder(field_name: string, kind: string, folder: Instance): boolean
	const happenings = workspace:FindFirstChild("Happenings")
	return happenings ~= nil and happenings:FindFirstChild(kind) == folder
end

const function BackpackFull(): boolean
	const ok, percentage = pcall(InstantConvert.GetBagPercentage)
	return ok and type(percentage) == "number" and percentage >= 100
end

-- Only active/buff ability tokens from the "Ability Tokens" category.
const ROSE_ABILITY_BUCKETS = { "Token", "PriorityToken", "BuffToken", "Sticker" }

--- Nearest collectible ability token currently in Rose Field, by horizontal distance.
const function nearest_rose_ability_token(position: Vector3): (Vector3?, string?)
	const field: any = Items.Field["Rose Field"]
	if not field then
		return nil
	end
	const humanoid = State.Humanoid
	const speed = if humanoid and humanoid.WalkSpeed > 1 then humanoid.WalkSpeed else 16
	const now = os.clock()
	local best: Vector3? = nil
	local best_name: string? = nil
	local best_distance = math.huge

	for _, name in ipairs(ROSE_ABILITY_BUCKETS) do
		const bucket = field[name]
		if type(bucket) == "table" then
			for id, entry in pairs(bucket) do
				local pos: Vector3? = nil
				if typeof(entry) == "Vector3" then
					pos = entry
				elseif type(entry) == "table" and typeof(entry.Pos) == "Vector3" then
					pos = entry.Pos
				end
				if pos and math.abs(pos.Y - position.Y) <= 8 then
					const dx, dz = pos.X - position.X, pos.Z - position.Z
					const distance = math.sqrt(dx * dx + dz * dz)
					const info = Items.TokensIdMap[id]
					const is_ability = info and info.IsAbilityToken == true and type(info.TokenName) == "string"
					const expires_ok = not (info and type(info.End) == "number" and info.End - now - 0.3 < distance / speed)
					if is_ability and expires_ok and distance < best_distance then
						best, best_name, best_distance = pos, info.TokenName, distance
					end
				end
			end
		end
	end
	return best, best_name
end

const function Run(context: Types.Context, field_name: string, kind: string, folder: Instance, zone: BasePart)
	const actor = State.Character
	const humanoid = State.Humanoid
	const root = State.Root
	if not actor or not humanoid or not root or State.Character ~= actor then
		return
	end

	const function active(): boolean
		return StateConfig.anomalies_enabled == true
			and StateConfig.autofarm == true
			and State.Active == true
			and not context.Cancelled
			and State.Character == actor
			and humanoid.Health > 0
			and humanoid.Parent ~= nil
			and same_folder(field_name, kind, folder)
	end

	const zone_info: Plan.FieldZone = zone
	const console = State.Console
	const label = Plan.Names[kind] or kind

	if kind == "BambooMinigame" and Bamboo.TokenLimitReached() then
		ignored_folders[folder] = true
		if console then
			console.Warn("Bamboo anomaly has no reward token left; stopping")
		end
		return
	end
	if BackpackFull() then
		worker_status = "Idle (backpack full)"
		return
	end

	if not Plan.contains(zone_info, root.Position, 2) then
		worker_status = `Travelling to {field_name}`
		if console then
			console.Status(true, `Anomaly: travelling to {field_name}`)
		end
		if not Movement.Move(zone.Position, field_name, nil, true) or not active() then
			if State.Character == actor and humanoid.Parent then
				humanoid:Move(Vector3.zero, false)
			end
			worker_status = "Idle"
			return
		end
	end

	const started = os.clock()
	local last_jump = -math.huge
	local last_progress = started
	local signature: string?
	local bamboo_support_name: string? = nil
	local bamboo_support_y = root.Position.Y
	local bamboo_jump_for: string? = nil
	local bamboo_jump_at = 0
	local bamboo_launch_pending: string? = nil
	local grow_focus: Vector3? = nil
	local grow_hold_until = 0
	local bamboo_growing = false
	local sprinkler_placed = false
	local sprinkler_attempts = 0
	local climb: any = nil
	if kind == "BambooMinigame" then
		const round = Bamboo.RoundId()
		climb = bamboo_climbs[folder]
		if not climb or climb.round_id ~= round then
			climb = {
				round_id = round,
				visited = {},
				touring = false,
				route = nil,
				route_index = nil,
			}
			bamboo_climbs[folder] = climb
		end
	end
	const function bamboo_nearest(
		nodes: { Plan.AnomalyNode },
		position: Vector3,
		max_horizontal: number,
		min_above: number?,
		max_above: number?
	): Plan.AnomalyNode?
		local best: Plan.AnomalyNode? = nil
		local best_distance = math.huge
		for _, node in ipairs(nodes) do
			if node.solid and node.name then
				const above = position.Y - node.position.Y
				if (min_above == nil or above >= min_above) and (max_above == nil or above <= max_above) then
					const dx, dz = node.position.X - position.X, node.position.Z - position.Z
					const horizontal = math.sqrt(dx * dx + dz * dz)
					if horizontal <= max_horizontal and horizontal < best_distance then
						best, best_distance = node, horizontal
					end
				end
			end
		end
		return best
	end

	while active() and os.clock() - started < MAX_DURATION do
		if kind == "BambooMinigame" and Bamboo.WasClaimed() then
			-- Peak token already claimed: stop jumping so the post-round
			-- loot pass can begin immediately.
			break
		end
		if BackpackFull() then
			if State.Character == actor and humanoid.Parent then
				humanoid:Move(Vector3.zero, false)
			end
			worker_status = "Idle (backpack full)"
			return
		end
		if root.Position.Y < zone.Position.Y - 12 then
			break
		end
		if not sprinkler_placed then
			sprinkler_attempts += 1
			if console then
				console.Status(true, `Anomaly: placing sprinkler for {label}`)
			end
			if Sprinklers.PlaceAt(zone.Position) or sprinkler_attempts >= 3 or not active() then
				sprinkler_placed = true
			end
		end

		const nodes, good = snapshot(kind, folder)
		if not nodes then
			break
		end

		if kind == "BambooMinigame" then
			-- Remember which solid shoot the player last stood on. While airborne the
			-- launch platform stays the reference for the next jump, so the chosen
			-- target never changes halfway through a jump. Roblox can briefly report
			-- Air while the humanoid is already Running/Landed on a shoot, so a
			-- landed state is also a valid contact signal.
			-- A fall can skip the one-frame Running transition entirely. Detect the
			-- field floor by height and always discard launch state there; otherwise
			-- a stale shoot becomes an impossible "from shoot" planning origin.
			if root.Position.Y <= zone.Position.Y + 3 then
				if bamboo_support_name ~= nil and climb.touring then
					climb.route = nil
					climb.route_index = nil
				end
				bamboo_support_name = nil
				bamboo_support_y = root.Position.Y
				bamboo_jump_for = nil
				bamboo_launch_pending = nil
			end
			const humanoid_state = humanoid:GetState()
			const landed_state = humanoid_state == Enum.HumanoidStateType.Running
				or humanoid_state == Enum.HumanoidStateType.Landed
			const contact_state = landed_state
				or (
					humanoid.FloorMaterial ~= Enum.Material.Air
					and humanoid_state ~= Enum.HumanoidStateType.Freefall
					and humanoid_state ~= Enum.HumanoidStateType.Jumping
				)
			if contact_state then
				local support: Plan.AnomalyNode? = nil
				local support_gap = math.huge
				for _, node in ipairs(nodes) do
					if node.solid and node.name and math.abs(node.position.Y - root.Position.Y) <= 4 then
						const dx, dz = node.position.X - root.Position.X, node.position.Z - root.Position.Z
						const horizontal = math.sqrt(dx * dx + dz * dz)
						if horizontal <= 5.5 and horizontal < support_gap then
							support, support_gap = node, horizontal
						end
					end
				end
				if support then
					if support.name ~= bamboo_support_name then
						bamboo_jump_for = nil
						bamboo_launch_pending = nil
					end
					bamboo_support_name = support.name
					bamboo_support_y = support.position.Y
				else
					if landed_state then
						if climb.touring and bamboo_support_name ~= nil then
							-- Fell off the shoot route. Keep every confirmed launch:
							-- the tour planner can revisit those shoots as stepping
							-- stones from the ground while covering what is still left.
							climb.route = nil
							climb.route_index = nil
						end
						bamboo_jump_for = nil
						bamboo_support_name = nil
						bamboo_support_y = root.Position.Y
						bamboo_launch_pending = nil
					end
				end
			end

			-- Credit a shoot only when its spring actually fires. Running/Landed
			-- can flash for one physics frame while sliding past a platform edge;
			-- that glance must not mark the shoot collected or advance the route.
			-- A normal ground jump peaks around 79 studs/s vertically; a spring
			-- launch exceeds 100. Use that difference to commit a shoot even when
			-- the spring fires between controller ticks and the landing support
			-- was never latched on a separate loop iteration.
			const launch_vertical = root.AssemblyLinearVelocity.Y
			if launch_vertical > 100 then
				local launched = bamboo_launch_pending
				if launched == nil then
					const near = bamboo_nearest(nodes, root.Position, 6, -10, 12)
					launched = near and near.name
				end
				if launched ~= nil then
					bamboo_launch_pending = nil
					if climb.touring then
						if climb.route and climb.route_index and climb.route[climb.route_index] == launched then
							climb.route_index += 1
						else
							climb.route = nil
							climb.route_index = nil
						end
						climb.visited[launched] = true
					end
				end
			end
		end

		if kind == "BambooMinigame" and Bamboo.TokenLimitReached() then
			ignored_folders[folder] = true
			if console then
				console.Warn("Bamboo anomaly has no reward token left; stopping")
			end
			if State.Character == actor and humanoid.Parent then
				humanoid:Move(Vector3.zero, false)
			end
			worker_status = "Idle"
			return
		end

		if kind == "BambooMinigame" then
			local growing = #nodes == 0
			if not growing then
				for _, node in nodes do
					if not node.locked or not node.solid then
						growing = true
						break
					end
				end
			end
			bamboo_growing = growing
			if growing then
				Field.Farm(field_name)
			end
			if not climb.touring then
				-- Every token-bearing shoot is grown. Start the token tour
				-- with an empty visited set for this round.
				climb.touring = true
				climb.visited = {}
				climb.route = nil
				climb.route_index = nil
			end
		end

		const parts = {
			tostring(folder:GetAttribute("Level")),
			tostring(folder:GetAttribute("RosebudLevel")),
			tostring(folder:GetAttribute("Meter")),
			tostring(folder:GetAttribute("Score")),
		}
		for _, node in nodes do
			table.insert(parts, `{tostring(node.meter)}:{tostring(node.solid)}:{tostring(node.up)}`)
		end
		if kind == "BambooMinigame" then
			table.insert(parts, `support:{tostring(bamboo_support_name)}:{tostring(bamboo_support_y)}`)
		end
		const next_signature = table.concat(parts, "|")
		const now = os.clock()
		if next_signature ~= signature then
			signature, last_progress = next_signature, now
		elseif now - last_progress > PROGRESS_TIMEOUT then
			break
		end

		const me = root.Position
		const safe = function()
			return true
		end
		local target, action
		if kind == "BambooMinigame" then
			if bamboo_growing then
				target, action = Plan.point(
					kind,
					zone_info,
					me,
					nodes,
					good,
					safe,
					StateConfig.anomalies_tenacious,
					true
				)
				if not target then
					target = Vector3.new(zone_info.Position.X, zone_info.Position.Y + 3, zone_info.Position.Z)
					action = "Grow Bamboo Field"
				end
			else
				const time_left = Bamboo.TimeLeft()
				const emergency = time_left ~= nil and time_left <= EMERGENCY_PEAK_SECONDS
				-- Never trust cached shoot state while the character is physically on
				-- the field floor. This is a second guard at the planning boundary:
				-- ground jumps are ordinary jumps and can only start from the floor.
				const on_field_floor = root.Position.Y <= zone.Position.Y + 3
				const plan_from_name = if on_field_floor then nil else bamboo_support_name
				const plan_from_y = if on_field_floor then root.Position.Y else bamboo_support_y
				if emergency then
				-- Near the end of the round: give up remaining shoot tokens
				-- and take the shortest route to the peak token.
					target, action = Plan.bamboo_target(nodes, plan_from_name, plan_from_y)
				else
					if not climb.route then
						const route = Plan.bamboo_tour(nodes, climb.visited, plan_from_name, plan_from_y)
						if route then
							climb.route = route
							climb.route_index = 1
						end
					end
					if climb.route and climb.route_index then
						const wanted = climb.route[climb.route_index]
						if wanted then
							for _, node in ipairs(nodes) do
								if node.solid and node.name == wanted then
									target = node.position
									action = "Jump to Bamboo Shoot"
									break
								end
							end
						end
						if not target then
							climb.route = nil
							climb.route_index = nil
						end
					end
					if not target and next(climb.visited) ~= nil then
						-- Current partial tour has no continuation; re-plan from here
						-- without discarding shoots whose tokens were already collected.
						const route = Plan.bamboo_tour(nodes, climb.visited, plan_from_name, plan_from_y)
						if route then
							climb.route = route
							climb.route_index = 1
							for _, node in ipairs(nodes) do
								if node.solid and node.name == route[1] then
									target = node.position
									action = "Jump to Bamboo Shoot"
									break
								end
							end
						end
					end
					if not target then
						target, action = Plan.bamboo_target(nodes, plan_from_name, plan_from_y)
					end
				end
			end
		else
			target, action = Plan.point(
				kind,
				zone_info,
				me,
				nodes,
				good,
				safe,
				StateConfig.anomalies_tenacious
			)
			if kind == "BrambleAnomaly" then
				-- Rose brambles: keep moving for ability tokens instead of
				-- standing beside a bramble. Evade waves/pulses first.
				const brambles: { [string]: Vector3 } = {}
				for _, node in ipairs(nodes) do
					if node.name then
						brambles[node.name] = node.position
					end
				end
				const dodge = Bramble.EvadeDirection(root.Position, brambles)
				if dodge then
					target = Vector3.new(
						root.Position.X + dodge.X * Bramble.EvadeStep,
						zone_info.Position.Y + 3,
						root.Position.Z + dodge.Z * Bramble.EvadeStep
					)
					action = "Dodge Bramble attack"
				else
					const token_pos, token_name = nearest_rose_ability_token(root.Position)
					if token_pos then
						target = Vector3.new(token_pos.X, zone_info.Position.Y + 3, token_pos.Z)
						action = `Collecting ability token ({token_name})`
					end
				end
			end
		end

		if
			target
			and not Plan.path_clear(
				zone_info,
				me,
				target,
				if kind == "SunflowerBeamsAnomaly" then nodes else nil,
				good,
				safe
			)
		then
			target, action = nil, "Waiting for a clear anomaly path"
		end

		if console then
			console.Status(true, `Anomaly: {action or `waiting for {label} targets`}`)
		end
		worker_status = action or `Waiting for {label} targets`

		if target then
			if
				kind == "BambooMinigame"
				and (action == "Grow Bamboo Shoot" or action == "Grow Bamboo Field")
			then
				const offset_x, offset_z = target.X - root.Position.X, target.Z - root.Position.Z
				const target_distance = math.sqrt(offset_x * offset_x + offset_z * offset_z)
				if target_distance > 3 or humanoid.FloorMaterial == Enum.Material.Air then
					humanoid:MoveTo(target)
				else
					humanoid:Move(Vector3.zero, false)
					if not grow_focus or (grow_focus - target).Magnitude > 2 then
						grow_focus = target
						grow_hold_until = now + GROW_HOLD_SECONDS
					end

					-- Stay directly on the shoot for tools/token pickup first, then
					-- keep farming only a short distance around this same sprout.
					Farm({
						Origin = target,
						Range = GROW_FARM_RANGE,
						OneSprinkler = zone.Position,
						SkipConvert = true,
						SkipSprinklers = true,
						SkipFlower = now < grow_hold_until or nil,
					})
				end
			elseif kind == "BambooMinigame" and action == "Jump to Bamboo Shoot" then
				const vertical = root.AssemblyLinearVelocity.Y
				const velocity = root.AssemblyLinearVelocity
				const horizontal_speed = math.sqrt(velocity.X * velocity.X + velocity.Z * velocity.Z)
				const humanoid_state = humanoid:GetState()
				const landed_state = humanoid_state == Enum.HumanoidStateType.Running
					or humanoid_state == Enum.HumanoidStateType.Landed
				-- Contact-independent landing aid. A landing can be one physics frame
				-- and fall between two Run iterations; while descending just above a
				-- shoot keep requesting Jump so its spring fires on contact.
				const contact_node = if root.Position.Y > zone.Position.Y + 3
					then bamboo_nearest(nodes, root.Position, 6, -1.5, 2.5)
					else nil
				const contact_name = if contact_node then contact_node.name else bamboo_support_name
				const on_shoot = contact_name ~= nil
				const grounded = math.abs(vertical) < 30
					and (
						humanoid.FloorMaterial ~= Enum.Material.Air
						or (landed_state and math.abs(vertical) < 20)
					)
				if grounded and on_shoot then
					-- Spring jumps need the player standing still on the shoot. Wait
					-- for the launch instead of running straight off the platform.
					-- Retry quickly: a first Jump on a marginal contact can be lost
					-- while the character is still settling onto the shoot.
					if horizontal_speed > 18 then
						-- Never fire the spring while sliding sideways. Brake first:
						-- launching with residual tangential velocity can overshoot a
						-- later shoot and accidentally land on the Peak token.
						bamboo_launch_pending = nil
						humanoid:Move(Vector3.new(-velocity.X, 0, -velocity.Z).Unit, false)
					else
						bamboo_launch_pending = contact_name
						if bamboo_jump_for ~= contact_name or now - bamboo_jump_at > 0.08 then
							Walk.Jump()
							last_jump = now
							bamboo_jump_for = contact_name
							bamboo_jump_at = now
						end
						humanoid:Move(Vector3.zero, false)
					end
				elseif grounded then
					bamboo_launch_pending = nil
					if now - last_jump > 1.2 then
						Walk.Jump()
						last_jump = now
					end
					humanoid:MoveTo(target)
				else
					const direction = Plan.bamboo_air_direction(root.Position, root.AssemblyLinearVelocity, target)
					if direction then
						-- MoveTo is required for horizontal air control; Move()
						-- left horizontal velocity at zero during spring flight.
						-- Re-aim a short lead point each tick so the predictive
						-- controller can accelerate toward the platform and then
						-- brake hard against its velocity before overshooting.
						humanoid:MoveTo(root.Position + direction * 10)
					else
						humanoid:Move(Vector3.zero, false)
					end
				end
			else
				if
					kind == "BambooMinigame"
					and action == "Jump to Bamboo Shoot"
					and humanoid.FloorMaterial ~= Enum.Material.Air
					and now - last_jump > 1.2
				then
					Walk.Jump()
					last_jump = now
				end
				humanoid:MoveTo(target)
			end
		else
			humanoid:Move(Vector3.zero, false)
		end

		task.wait(0.08)
	end

	if State.Character == actor and humanoid.Parent then
		humanoid:Move(Vector3.zero, false)
	end
	worker_status = "Idle"
end

export type AnomalyStart = {
	field: string,
	kind: string,
	folder: Instance,
	zone: BasePart,
}

type RuneAPI = { runes: any, localRunes: any, events: any }

const function ButtonReady(api: RuneAPI, rune: Instance): (boolean, string)
	const text_ok, text, _, blocked = pcall(api.localRunes.GetButtonText, Player, rune)
	if not text_ok then
		return false, "button text unavailable"
	end
	const config_ok, expected = pcall(function()
		return api.runes.Config.TEXT_BUTTON
	end)
	if not config_ok or type(expected) ~= "string" then
		return false, "button text config unavailable"
	end
	if blocked then
		return false, tostring(text)
	end
	if text ~= expected then
		return false, if type(text) == "string" and text ~= "" then text else "no button"
	end
	const combo_ok, combo = pcall(api.localRunes.FindCombo, Player, rune)
	if not combo_ok or not combo then
		return false, "hive combo does not match"
	end
	return true, ""
end

const function EligibleCurrentRune(
	api: RuneAPI,
	active_fields: { [string]: boolean }
): (Instance?, string?)
	const rune_ok, rune = pcall(api.localRunes.FindRune, Player)
	if not rune_ok then
		return nil, "rune lookup failed"
	end
	if not rune then
		return nil, "no rune in reach"
	end

	const id = rune:GetAttribute("ID")
	const entry = if id ~= nil then rune_entries[id] else nil
	const field_name = if entry then entry.Field else nil
	if type(field_name) ~= "string" or not Plan.Folders[field_name] then
		return nil, "rune has no recognised field"
	end
	if active_fields[field_name] then
		return nil, "anomaly already active in this field"
	end

	const ready, reason = ButtonReady(api, rune)
	if not ready then
		return nil, reason
	end
	return rune, nil
end

const function ApproachRune(
	api: RuneAPI,
	candidate: ReadyRune,
	active_fields: { [string]: boolean },
	active: () -> boolean
): (Instance?, string?)
	const root = State.Root
	if not root then
		return nil, "character root unavailable"
	end

	const points: { Vector3 } = { candidate.position }
	const zones = workspace:FindFirstChild("FlowerZones")
	const zone = if zones then zones:FindFirstChild(candidate.field) else nil
	if zone and zone:IsA("BasePart") then
		const dx, dz = zone.Position.X - candidate.position.X, zone.Position.Z - candidate.position.Z
		const horizontal = math.sqrt(dx * dx + dz * dz)
		if horizontal > 0.01 then
			const ux, uz = dx / horizontal, dz / horizontal
			for _, distance in { 6, 10, 14 } do
				table.insert(
					points,
					Vector3.new(
						candidate.position.X + ux * distance,
						zone.Position.Y + 3,
						candidate.position.Z + uz * distance
					)
				)
			end
		end
	end

	local reason = "could not reach rune"
	for _, point in points do
		if not active() then
			return nil, "cancelled while approaching rune"
		end

		const path_ok, path = pcall(
			Pathfinding.GetPath,
			root.Position,
			point,
			StateConfig.cannon,
			StateConfig.jump_shortcuts
		)
		if path_ok and path then
			Movement.Move(point, "Anomaly Rune", path, true)
			if not active() then
				return nil, "cancelled while approaching rune"
			end
			const rune, current_reason = EligibleCurrentRune(api, active_fields)
			if rune then
				return rune, nil
			end
			reason = current_reason or reason
		end
	end

	return nil, reason
end

const function TryActivate(
	active_fields: { [string]: boolean },
	active: () -> boolean
): AnomalyStart?
	if not StateConfig.anomalies_activate then
		return nil
	end

	const api = GetRuneAPI()
	if not api then
		const now = os.clock()
		if now - last_rune_notice > 60 then
			last_rune_notice = now
			const console = State.Console
			if console then
				console.Warn("Anomalies: Runes modules are unavailable")
			end
		end
		return nil
	end

	if BackpackFull() then
		worker_status = "Idle (backpack full)"
		return nil
	end
	const candidates = GetReadyRunes(active_fields)
	if #candidates == 0 then
		return nil
	end

	last_rune_error = ""
	const candidate = candidates[1]
	const label = Plan.Names[Plan.Folders[candidate.field]]
	worker_status = `Activating {label} rune`

	const console = State.Console
	if console then
		console.Status(true, `Anomaly: activating {label} rune`)
	end

	local rune, reason = EligibleCurrentRune(api, active_fields)
	if not rune then
		rune_retry[candidate.id] = os.clock() + RUNE_RETRY
		rune, reason = ApproachRune(api, candidate, active_fields, active)
	end
	if not rune then
		last_rune_error = reason or "could not reach rune"
		worker_status = "Idle"
		return nil
	end

	const id = rune:GetAttribute("ID")
	const entry = if id ~= nil then rune_entries[id] else nil
	const field_name = if entry then entry.Field else nil
	if type(field_name) ~= "string" or not Plan.Folders[field_name] then
		last_rune_error = "rune has no recognised field"
		worker_status = "Idle"
		return nil
	end

	rune_retry[id] = os.clock() + RUNE_RETRY
	const pressed, press_error = pcall(api.localRunes.Press, Player, rune)
	if not pressed then
		last_rune_error = `rune press failed: {tostring(press_error)}`
		worker_status = "Idle"
		if console then
			console.Warn(`Anomalies: {last_rune_error}`)
		end
		return nil
	end

	const deadline = os.clock() + RUNE_START_TIMEOUT
	repeat
		task.wait(0.2)
		if not active() then
			last_rune_error = "cancelled after pressing rune"
			worker_status = "Idle"
			return nil
		end
		const _, active_field, kind, folder, zone = FindActive()
		if active_field and kind and folder and zone and active_field == field_name then
			last_rune_error = ""
			return {
				field = active_field,
				kind = kind,
				folder = folder,
				zone = zone,
			}
		end
	until os.clock() >= deadline

	last_rune_error = "pressed rune but no anomaly started"
	worker_status = "Idle"
	return nil
end

--- Uses the rune's own Change-shape button when its Hive Combo does not match.
--- The game enforces its shape-change cooldown; Atlas only presses when the
--- official button text says the change is ready, then waits for confirmation.
const function TryChangeRuneShape(
	active_fields: { [string]: boolean },
	active: () -> boolean
): boolean
	if StateConfig.anomalies_activate ~= true or StateConfig.anomalies_change_shape ~= true then
		return false
	end
	const api = GetRuneAPI()
	if not api then
		return false
	end
	if BackpackFull() then
		return false
	end

	const changes: { ReadyRune } = {}
	GetReadyRunes(active_fields, true, changes)
	if #changes == 0 then
		return false
	end

	const change_text_ok, change_text = pcall(function()
		return api.runes.Config.TEXT_BUTTON_CHANGE
	end)
	if not change_text_ok or type(change_text) ~= "string" then
		return false
	end

	const now = os.clock()
	local candidate: ReadyRune? = nil
	for _, item in changes do
		if (shape_change_retry[item.id] or 0) <= now then
			candidate = item
			break
		end
	end
	if not candidate then
		return false
	end

	const model = candidate.model
	const old_shape = model:GetAttribute("Shape")
	const before_text_ok, before_text = pcall(api.localRunes.GetButtonText, Player, model)
	if not before_text_ok or before_text ~= change_text then
		return false
	end

	const label = Plan.Names[Plan.Folders[candidate.field]]
	shape_change_retry[candidate.id] = now + SHAPE_CHANGE_RETRY
	worker_status = `Changing {label} rune shape`
	const console = State.Console
	if console then
		console.Status(true, `Anomaly: changing {label} rune shape`)
	end

	const pressed, press_error = pcall(api.localRunes.Press, Player, model)
	if not pressed then
		if console then
			console.Warn(`Anomalies: shape change failed: {tostring(press_error)}`)
		end
		return true
	end

	-- Confirm through the replicated Shape attribute or button state before
	-- clearing the retry guard, so a rejected/silent request cannot spam Change.
	const deadline = os.clock() + SHAPE_CHANGE_CONFIRM
	repeat
		task.wait(0.2)
		if not active() then
			return true
		end
		const new_shape = model:GetAttribute("Shape")
		const text_ok, text = pcall(api.localRunes.GetButtonText, Player, model)
		if (old_shape ~= nil and new_shape ~= nil and new_shape ~= old_shape) or (text_ok and text ~= change_text) then
			shape_change_retry[candidate.id] = os.clock() + 60
			return true
		end
	until os.clock() >= deadline

	if console then
		console.Warn(`Anomalies: {label} rune did not confirm a shape change`)
	end
	return true
end

const function RunAnomalies(context: Types.Context): boolean | string
	worker_status = "Idle"

	const function finish_run(field_name: string, kind: string, folder: Instance, result: boolean | string?): boolean | string
		if result == "farm" then
			return "farm"
		end
		const ended = not same_folder(field_name, kind, folder)
		const claimed = kind == "BambooMinigame" and Bamboo.WasClaimed()
		-- TokenLimitReached can reject a round without a server Claimed event.
		-- Treat that exhausted round as finished so its field drops are not skipped.
		const exhausted = kind == "BambooMinigame" and same_folder(field_name, kind, folder) and ignored_folders[folder] == true
		if (ended or claimed or exhausted) and not looted_folders[folder] then
			const actor = State.Character
			if actor and State.Character == actor and State.Humanoid.Health > 0 then
				const console = State.Console
				if console then
					console.Log(`Anomaly ended; collecting dropped loot in {field_name}`)
				end
				worker_status = "Collecting anomaly loot"
				const pending = { Field = field_name, Folder = folder }
				pending_loot = pending
				const loot_ok = Loot(field_name, POST_LOOT_SECONDS, POST_LOOT_QUIET, { PrioritizeSwapper = true, AllTokens = true })
				-- Farm() inside Loot leaves its loot-only context behind. Do not
				-- let that leak into planters or other main tasks this tick.
				const cancelled = context.Cancelled
				table.clear(context)
				if cancelled then
					context.Cancelled = true
				end
				if loot_ok then
					looted_folders[folder] = true
					if pending_loot == pending then
						pending_loot = nil
					end
				end
			end
		end
		-- Highest priority: if the anomaly is still running (e.g. backpack-full
		-- pause or a retry after a stall), go straight back into fallback
		-- conversion, then re-enter anomalies next Heartbeat.
		if same_folder(field_name, kind, folder) and not ignored_folders[folder] and not claimed then
			return "farm"
		end
		return true
	end

	-- Keep dropped anomaly rewards ahead of planters and other main tasks even
	-- if the first sweep was interrupted or the round folder disappeared.
	if pending_loot then
		const pending = pending_loot
		worker_status = "Collecting anomaly loot"
		const loot_ok = Loot(pending.Field, POST_LOOT_SECONDS, POST_LOOT_QUIET, { PrioritizeSwapper = true, AllTokens = true })
		const cancelled = context.Cancelled
		table.clear(context)
		if cancelled then
			context.Cancelled = true
		end
		if loot_ok then
			looted_folders[pending.Folder] = true
			if pending_loot == pending then
				pending_loot = nil
			end
			return true
		end
		return false
	end

	const active_fields, field_name, kind, folder, zone = FindActive()
	if field_name and kind and folder and zone then
		const result = Run(context, field_name, kind, folder, zone)
		return finish_run(field_name, kind, folder, result)
	end

	const actor = State.Character
	if not actor or State.Character ~= actor then
		return true
	end

	const function active(): boolean
		return StateConfig.anomalies_enabled == true
			and StateConfig.autofarm == true
			and State.Active == true
			and not context.Cancelled
			and State.Character == actor
			and State.Humanoid.Health > 0
			and State.Humanoid.Parent ~= nil
	end

	const started = TryActivate(active_fields, active)
	if started then
		const result = Run(context, started.field, started.kind, started.folder, started.zone)
		return finish_run(started.field, started.kind, started.folder, result)
	elseif TryChangeRuneShape(active_fields, active) then
		-- A change request is in flight; the main loop can keep farming while
		-- the rune replicates its new shape and starts a fresh change cooldown.
		worker_status = "Idle"
	elseif worker_status ~= "Idle (backpack full)" then
		worker_status = "Idle"
	end
	return true
end

return {
	Run = RunAnomalies,
	GetRuneAPI = GetRuneAPI,
	GetStatus = GetStatus,
	TryActivate = TryActivate,
	TryChangeRuneShape = TryChangeRuneShape,
}
