-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Events = require("@s/remotes").Events
const KeepAway = require("@s/features/keep_away")
const Daily = require("@s/features/windy_daily")
const WindyBlow = require("@s/features/windy_blow")
const WindyGust = require("@s/features/windy_gust")
const Loot = require("@s/features/loot")
const Player = require("@s/services").LocalPlayer

--- Its hit reaches 4.5 studs, but it jumps
const RADIUS = 14
const RANGE = 45
const MAX_DEATHS = 2
const DEATH_PAUSE = 1800
const LOOT_SECONDS = 30
const LOOT_QUIET = 3

type Windy = { Root: BasePart, Field: string }

local loot_field: string?
local fighting: string?
local deaths = 0
local paused_until = 0

Listeners.Add(
	"windyKills",
	Events.ServerMonsterEvent.OnClientEvent:Connect(function(data: Types.MonsterEventData)
		if data.Action ~= "Kill" or type(data.MonsterType) ~= "string" then
			return
		elseif not string.find(data.MonsterType, "Windy Bee", 1, true) or not fighting then
			return
		end
		loot_field = fighting
		deaths = 0
		Daily.Record()
	end)
)

Listeners.Add(
	"windyDeaths",
	Player.CharacterAdded:Connect(function()
		if not fighting then
			return
		end
		fighting = nil
		deaths += 1
		if deaths >= MAX_DEATHS then
			deaths = 0
			paused_until = os.clock() + DEATH_PAUSE
			const console = assert(State.Console)
			console.Warn("Died to Windy Bee twice, leaving it alone for 30 minutes")
		end
	end)
)

const function find(): Windy?
	for model in Items.WindyMob do
		const level = tonumber(string.match(model.Name, "Lvl (%d+)")) or 1
		if not model.Parent or level < StateConfig.windy_min or level > StateConfig.windy_max then
			continue
		end
		const root = model:FindFirstChild("HumanoidRootPart")
		const field = if root and root:IsA("BasePart") then Field.Find(root.Position) else nil
		if root and root:IsA("BasePart") and field and Field.FieldNames[field] then
			return { Root = root, Field = field }
		end
	end
	return nil
end

Manager.Add("huntwindy", function(context)
	const now = os.clock()
	const looting = loot_field
	if looting then
		if State.FieldName ~= looting then
			Field.Set(looting)
		end
		const console = assert(State.Console)
		console.Status(true, "Collecting Windy Bee loot in", looting)
		-- Collect until every dropped reward token is gone for a quiet window.
		-- This is synchronous so we only leave for Windy's next field afterwards.
		if Loot(looting, LOOT_SECONDS, LOOT_QUIET, { PrioritizeSwapper = true, DropsOnly = true }) then
			loot_field = nil
		else
			return true
		end
	end
	-- Farm() inside Loot leaves its loot-only context behind; reset it before
	-- configuring the fight or the next field's travel.
	table.clear(context)
	context.SkipConvert = true
	context.SkipSprinklers = true
	context.SkipMats = true

	const max_kills = math.max(1, StateConfig.windy_max_kills or 1)
	const degrade_limit = math.max(1, math.floor(StateConfig.windy_degrade_limit or 1))
	const limit = if StateConfig.windy_degrade then math.min(max_kills, degrade_limit) else max_kills
	const windy = if now >= paused_until and Daily.Count() < limit then find() else nil
	if not windy then
		fighting = nil
		context.SkipConvert = nil
		context.SkipSprinklers = nil
		context.SkipMats = nil
		return true
	end

	fighting = windy.Field
	if State.FieldName ~= windy.Field then
		Field.Set(windy.Field)
	end
	const console = assert(State.Console)
	const luring_blow = WindyBlow.Needed()
	if luring_blow then
		-- Once inside the field, steer into the visible red gust area (or wait
		-- at a safe ring around Windy Bee until it appears). Outside
		-- the field let the normal pathfinder bring us there first.
		if Field.Find(State.Root.Position) == windy.Field then
			const status = WindyGust.Guide(windy.Root, windy.Field)
			console.Status(true, status, windy.Field)
			return false
		end
		console.Status(true, "Getting blown away by Windy Bee in", windy.Field)
		context.Origin = windy.Root.Position
		context.Range = RANGE
		return "farm"
	end

	console.Status(true, "Fighting Windy Bee in", windy.Field)
	if Field.Find(State.Root.Position) == windy.Field and not KeepAway(windy.Root, RADIUS) then
		return false
	end
	context.Avoid = { [windy.Root] = RADIUS }
	context.Origin = windy.Root.Position
	context.Range = RANGE
	return "farm"
end)

const function refresh()
	paused_until, deaths = 0, 0
	Manager.Cancel("huntwindy", StateConfig.windy, State.Task1, "Cancelled", true)
end
refresh()
Config.Subscribe("windy", refresh)
return nil
