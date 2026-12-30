const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")
const Services = require("@s/services")
const Remotes = require("@s/remotes")
const Materials = require("@s/features/materials").Run
const Field = require("@s/movement/field")

const RunService = Services.RunService
const Player = Services.LocalPlayer

const HOLD_NAME = "AtlasBossHold"
const GYRO_NAME = "AtlasBossGyro"
const REACH_FALLBACK = 25
const RETRY_DELAY = 30
const LOW_HEALTH = 0.35
const MAX_FIGHT_TIME = 600

type BossDef = {
	key: string,
	config: string,
	label: string,
	match: string,
	spawner: string?,
	field: string?,
	hourly: boolean?,
	thorn: boolean?,
	whitelist: boolean?,
}

const BOSSES: { BossDef } = {
	{ key = "coconut", config = "crab", label = "Coconut Crab", match = "Coconut Crab", spawner = "CoconutCrab", field = "Coconut Field", whitelist = true },
	{ key = "tunnel", config = "tunnel_bear", label = "Tunnel Bear", match = "Tunnel Bear", spawner = "TunnelBear", whitelist = true },
	{ key = "king", config = "king_beetle", label = "King Beetle", match = "King Beetle", spawner = "King Beetle Cave", whitelist = true },
	{ key = "commando", config = "commando", label = "Commando Chick", match = "Commando Chick", spawner = "Commando Chick", whitelist = true },
	{ key = "mondo", config = "mondo", label = "Mondo Chick", match = "Mondo Chick", field = "Mountain Top Field", hourly = true, whitelist = true },
	{ key = "vicious", config = "vicious", label = "Vicious Bee", match = "Vicious", thorn = true },
	{ key = "windy", config = "windy", label = "Windy Bee", match = "Windy" },
	{ key = "snail", config = "snail", label = "Stump Snail", match = "Stump Snail", spawner = "StumpSnail", field = "Stump Field", whitelist = true },
}

const next_try: { [string]: number } = {}

const function Enabled(def: BossDef): boolean
	return StateConfig[def.config] == true
end

const function AnyEnabled(): boolean
	for _, def in BOSSES do
		if Enabled(def) then
			return true
		end
	end
	return false
end

const function BossLevel(model: Instance): number?
	const match = string.match(model.Name, "Lvl (%d+)")
	if match then
		return tonumber(match)
	end
	const level = model:GetAttribute("Level")
	if type(level) == "number" then
		return level
	end
	const value = model:FindFirstChild("Level")
	if value and value:IsA("NumberValue") then
		return value.Value
	end
	return nil
end

const function InLevelRange(def: BossDef, model: Instance): boolean
	if not model then
		return true
	end
	const level = BossLevel(model)
	if def.key == "vicious" then
		if not level then
			return true
		end
		return level >= (StateConfig.vicious_min or 1) and level <= (StateConfig.vicious_max or 12)
	elseif def.key == "windy" then
		if not level then
			return true
		end
		return level >= (StateConfig.windy_min or 1) and level <= (StateConfig.windy_max or 25)
	end
	return true
end

const function IsOwned(model: Instance): boolean
	const target = model:FindFirstChild("Target")
	if target and target:IsA("ObjectValue") then
		return target.Value == Player
	end
	for _, key in { "Target", "Owner" } do
		const value = model:GetAttribute(key)
		if value ~= nil then
			return value == Player or value == Player.UserId or value == Player.Name
		end
	end
	return target == nil
end

const function FindOwnedBoss(def: BossDef): Model?
	const monsters = workspace:FindFirstChild("Monsters")
	if not monsters then
		return nil
	end
	for _, model in monsters:GetChildren() do
		if
			model:IsA("Model")
			and string.find(model.Name, def.match, 1, true)
			and InLevelRange(def, model)
			and IsOwned(model)
		then
			return model
		end
	end
	return nil
end

const function AnyNamedModel(name: string): boolean
	const monsters = workspace:FindFirstChild("Monsters")
	if not monsters then
		return false
	end
	for _, model in monsters:GetChildren() do
		if model:IsA("Model") and string.find(model.Name, name, 1, true) then
			return true
		end
	end
	return false
end

const function BossRoot(model: Instance): BasePart?
	const root = model:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	const primary = model.PrimaryPart
	if primary then
		return primary
	end
	const head = model:FindFirstChild("Head")
	if head and head:IsA("BasePart") then
		return head
	end
	return nil
end

const function BossReach(model: Instance): number
	const config = model:FindFirstChild("Config")
	const radius = config and config:FindFirstChild("AttackRadius")
	return if radius and radius:IsA("NumberValue") then radius.Value else REACH_FALLBACK
end

const function FieldZone(name: string?): BasePart?
	if not name then
		return nil
	end
	const zones = workspace:FindFirstChild("FlowerZones")
	const zone = zones and zones:FindFirstChild(name)
	return if zone and zone:IsA("BasePart") then zone else nil
end

const function SpawnerPosition(def: BossDef): Vector3?
	if not def.spawner then
		return nil
	end
	const folder = workspace:FindFirstChild("MonsterSpawners")
	const spawner = folder and folder:FindFirstChild(def.spawner)
	if not spawner then
		return nil
	end

	const cooldown = Remotes.GetSpawnerCooldown(def.spawner)
	const data = Remotes.Cache()
	const last = data and data.MonsterTimes and tonumber(data.MonsterTimes[def.spawner])
	if cooldown and last and workspace:GetServerTimeNow() < last + cooldown then
		return nil
	end

	local position: Vector3?
	const zone_value = spawner:FindFirstChild("Zone")
	const zone = if zone_value and zone_value:IsA("StringValue") then FieldZone(zone_value.Value) else nil
	if zone then
		position = zone.Position + Vector3.new(0, 7, 0)
	else
		const territory = spawner:FindFirstChild("Territory")
		const target = territory and territory:IsA("ObjectValue") and territory.Value
		if target and target:IsA("BasePart") then
			position = target.Position + Vector3.new(0, 6, 0)
		elseif spawner:IsA("BasePart") then
			position = spawner.Position + Vector3.new(0, 7, 0)
		end
	end
	return position
end

const function ClearHold(root: BasePart)
	const hold = root:FindFirstChild(HOLD_NAME)
	if hold then
		hold:Destroy()
	end
	const gyro = root:FindFirstChild(GYRO_NAME)
	if gyro then
		gyro:Destroy()
	end
end

const function Steer(root: BasePart, goal: Vector3, max_speed: number, face: Vector3?, max_force: number?)
	const bv = root:FindFirstChild(HOLD_NAME) or Instance.new("BodyVelocity")
	if not bv.Parent then
		bv.Name = HOLD_NAME
		bv.MaxForce = Vector3.new(max_force or 1e6, max_force or 1e6, max_force or 1e6)
		bv.P = 10000
		bv.Parent = root
	end

	const delta = goal - root.Position
	const distance = delta.Magnitude
	bv.Velocity = if distance > 0.2 then delta.Unit * math.min(max_speed, distance * 5) else Vector3.zero

	const look_target = face or goal
	const look = look_target - root.Position
	if look.X * look.X + look.Z * look.Z > 1 then
		const gyro = root:FindFirstChild(GYRO_NAME) or Instance.new("BodyGyro")
		if not gyro.Parent then
			gyro.Name = GYRO_NAME
			gyro.MaxTorque = Vector3.new(0, 400000, 0)
			gyro.P = 6000
			gyro.D = 400
			gyro.Parent = root
		end
		gyro.CFrame = CFrame.lookAt(root.Position, root.Position + Vector3.new(look.X, 0, look.Z))
	end
end

const function CanAct(def: BossDef, actor: Model, context: Types.Context): boolean
	const hum = State.Humanoid
	return Enabled(def)
		and StateConfig.autofarm == true
		and State.Active == true
		and not context.Cancelled
		and State.Character == actor
		and hum ~= nil
		and hum.Health > 0
		and hum.Parent ~= nil
end

const function FlyTo(def: BossDef, actor: Model, context: Types.Context, goal: Vector3, timeout: number): boolean
	const root = State.Root
	if not root then
		return false
	end
	const start = os.clock()
	while CanAct(def, actor, context) and os.clock() - start < timeout do
		Steer(root, goal, 80, goal, 1000000)
		if (root.Position - goal).Magnitude < 4 then
			return true
		end
		RunService.Heartbeat:Wait()
	end
	return false
end

const function WaitForBoss(def: BossDef, actor: Model, context: Types.Context, goal: Vector3, timeout: number): Model?
	const root = State.Root
	const start = os.clock()
	while CanAct(def, actor, context) and os.clock() - start < timeout do
		if root then
			Steer(root, goal, 30, goal, 1000000)
		end
		const model = FindOwnedBoss(def)
		if model then
			return model
		end
		RunService.Heartbeat:Wait()
	end
	return nil
end

const function CallMaterials(def: BossDef)
	if not def.whitelist then
		return
	end
	const oil = def.key == "coconut" and StateConfig.crab_oil == true
	if not StateConfig.stingers and not StateConfig.starsaw and not oil then
		return
	end
	pcall(Materials, nil, {
		Skip = true,
		Stingers = StateConfig.stingers and StateConfig.stingers_wl[def.label] or nil,
		StarSaw = StateConfig.starsaw and StateConfig.starsaw_wl[def.label] or nil,
		Oil = oil or nil,
	})
end

const function Fight(def: BossDef, model: Model, context: Types.Context, actor: Model)
	const root = State.Root
	const hum = State.Humanoid
	if not root or not hum then
		return
	end

	const started = os.clock()
	local last_materials = 0
	const field = FieldZone(def.field)

	while CanAct(def, actor, context) and os.clock() - started < MAX_FIGHT_TIME do
		if not IsOwned(model) or not model.Parent then
			break
		end
		const boss_root = BossRoot(model)
		if not boss_root then
			break
		end
		if hum.Health / math.max(1, hum.MaxHealth) < LOW_HEALTH then
			next_try[def.key] = os.clock() + RETRY_DELAY
			break
		end

		const bp = boss_root.Position
		local rise = BossReach(model) + (if def.key == "mondo" then 30 else 12)

		if def.key ~= "tunnel" and def.key ~= "coconut" then
			const params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances = { model, State.Character }
			const monsters = workspace:FindFirstChild("Monsters")
			if monsters then
				table.insert(params.FilterDescendantsInstances, monsters)
			end
			const hit = workspace:Raycast(bp, Vector3.new(0, rise + 8, 0), params)
			if hit then
				rise = math.max(4, hit.Position.Y - bp.Y - 6)
			end
		end

		local goal = bp + Vector3.new(0, rise, 0)
		if def.key == "coconut" and field then
			const half = field.Size * 0.5 - Vector3.new(6, 0, 6)
			goal = Vector3.new(
				math.clamp(bp.X, field.Position.X - half.X, field.Position.X + half.X),
				bp.Y + rise,
				math.clamp(bp.Z, field.Position.Z - half.Z, field.Position.Z + half.Z)
			)
		end

		Steer(root, goal, 80, bp, 1000000)
		if os.clock() - last_materials > 0.5 then
			last_materials = os.clock()
			CallMaterials(def)
		end
		RunService.Heartbeat:Wait()
	end

	if root.Parent then
		ClearHold(root)
	end
	if IsOwned(model) and model.Parent then
		next_try[def.key] = math.max(next_try[def.key] or 0, os.clock() + 5)
	end
end

const function Visit(def: BossDef, context: Types.Context, actor: Model): boolean
	if def.hourly then
		if os.date("%M") >= "18" or AnyNamedModel(def.match) then
			return false
		end
		const field = FieldZone(def.field)
		if not field then
			return false
		end
		const goal = field.Position + Vector3.new(0, 8, 0)
		if not FlyTo(def, actor, context, goal, 20) then
			return false
		end
		const spawned = WaitForBoss(def, actor, context, goal, 10)
		if spawned then
			const root = State.Root
			if root then
				ClearHold(root)
			end
			return true
		end
		return false
	end

	if def.thorn then
		const particles = workspace:FindFirstChild("Particles")
		const waits = particles and particles:FindFirstChild("WTs")
		if not waits then
			return false
		end
		const thorn = waits:FindFirstChild("WaitingThorn")
		if not thorn or not thorn:IsA("BasePart") then
			return false
		end
		const field_name = Field.Find(thorn.Position)
		if not field_name or not Field.FieldNames[field_name] then
			return false
		end
		const goal = thorn.Position + Vector3.new(0, 4, 0)
		if not FlyTo(def, actor, context, goal, 20) then
			return false
		end
		const root = State.Root
		if root then
			ClearHold(root)
		end
		const hum = State.Humanoid
		if hum then
			hum:MoveTo(thorn.Position + Vector3.new(4, 0, 0))
			task.wait(0.4)
			hum:MoveTo(thorn.Position - Vector3.new(4, 0, 0))
			task.wait(0.6)
		end
		return FindOwnedBoss(def) ~= nil
	end

	const position = SpawnerPosition(def)
	if not position then
		return false
	end

	if not FlyTo(def, actor, context, position, 20) then
		return false
	end
	const spawned = WaitForBoss(def, actor, context, position, 12)
	if spawned then
		const root = State.Root
		if root then
			ClearHold(root)
		end
		return true
	end
	return false
end

const function Run(context: Types.Context): boolean
	if not AnyEnabled() then
		return true
	end

	const actor = State.Character
	const hum = State.Humanoid
	if not actor or not hum or State.Character ~= actor or hum.Health <= 0 then
		return true
	end
	if hum.Health / math.max(1, hum.MaxHealth) < LOW_HEALTH then
		return true
	end

	for _, def in BOSSES do
		if Enabled(def) then
			const model = FindOwnedBoss(def)
			if model and os.clock() >= (next_try[def.key] or 0) then
				Fight(def, model, context, actor)
				return true
			end
		end
	end

	for _, def in BOSSES do
		if Enabled(def) and os.clock() >= (next_try[def.key] or 0) then
			if Visit(def, context, actor) then
				return true
			end
			const root = State.Root
			if root then
				ClearHold(root)
			end
			next_try[def.key] = os.clock() + RETRY_DELAY
		end
	end

	return true
end

return {
	Run = Run,
	AnyEnabled = AnyEnabled,
	IsOwned = IsOwned,
	Bosses = BOSSES,
}
