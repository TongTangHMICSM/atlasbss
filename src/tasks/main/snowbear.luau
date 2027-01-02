-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Context = State.Context
const Remotes = require("@s/remotes")
const Items = require("@s/listeners/state").Items
const Toys = require("@s/features/toys")
const Arena = require("@s/features/arena")
const SnowbearDrops = require("@s/features/snowbear_drops")
const Player = require("@s/services").LocalPlayer
const WaitWhile = require("@s/services").WaitWhile

const TOY = "Snowbear"
const CHECK_SECONDS = 15
const RETRY = 300
const DEATH_PAUSE = 3600
const RADIUS = 60
const WALK_SPEED = 25
const FIRST_DROP_RATIO = 0.75
const HALF_RATIO = 0.5
const DEFAULT_STOP_LEVEL = 10
const LEFT_RETRY = 2

local next_check = 0
-- Bears left alive on purpose stay ignored until they melt.
const abandoned: { [Instance]: boolean? } = {}

const function find(): Model?
	for model in Items.Snowbear do
		if not model.Parent or not model:IsA("Model") then
			abandoned[model] = nil
		elseif not abandoned[model] then
			return model
		end
	end
	return nil
end

const function has_leftover(): boolean
	for model in Items.Snowbear do
		if not model.Parent or not model:IsA("Model") then
			abandoned[model] = nil
		elseif abandoned[model] then
			return true
		end
	end
	return false
end

const function own_level(): number
	const cache = Remotes.Cache()
	const totals = if type(cache) == "table" then cache.Totals else nil
	const kills = if type(totals) == "table" then totals.Kills else nil
	const snowbear_kills = if type(kills) == "table" then kills.Snowbear else nil
	return (tonumber(snowbear_kills) or 0) + 1
end

--- Prefer the level shown on the model; fall back to the next level we can summon.
const function model_level(model: Model, fallback: number): number
	const from_name = tonumber(string.match(model.Name, "Lvl%s*(%d+)"))
	if from_name then
		return from_name
	end
	const from_attribute = model:GetAttribute("Level")
	if type(from_attribute) == "number" then
		return math.floor(from_attribute)
	end
	const value = model:FindFirstChild("Level")
	if value and value:IsA("NumberValue") then
		return math.floor(value.Value)
	end
	return fallback
end

const function should_spare(level: number): boolean
	if StateConfig.snowbear_stop ~= true then
		return false
	end
	const selected = math.floor(tonumber(StateConfig.snowbear_stop_level) or DEFAULT_STOP_LEVEL)
	return level >= selected
end

--- Fights to the 75% ring, gathers it, then fights to 50% and stops there.
--- Returns "spared" only when the bear is still alive at the half-health stop.
const function fight_to_half(place: any, bear: Model, level: number, tracker: SnowbearDrops.Tracker): string
	const console = assert(State.Console)
	local ratio = FIRST_DROP_RATIO

	while true do
		const humanoid = bear:FindFirstChildOfClass("Humanoid")
		const result = Arena.Fight(place, TOY, bear, {
			StopWhen = function(): boolean
				SnowbearDrops.Sample(tracker, bear)
				if not should_spare(level) or not humanoid or humanoid.MaxHealth <= 0 then
					return false
				end
				return humanoid.Health <= humanoid.MaxHealth * ratio
			end,
		})
		if result ~= "spared" then
			return result
		elseif ratio <= HALF_RATIO then
			return "spared"
		end

		if Context.Cancelled or not bear.Parent then
			return "gone"
		end
		console.Status(true, "Collecting Snowflake drops from", bear.Name)
		SnowbearDrops.Collect(tracker)
		if not bear.Parent then
			return "gone"
		end
		ratio = HALF_RATIO
	end
end

const function pause_after_death(console: any)
	next_check = os.clock() + DEATH_PAUSE
	console.Warn("Died to the Snowbear, leaving it alone for an hour")
	if State.Humanoid.Health <= 0 then
		Player.CharacterAdded:Wait()
		task.wait(1)
	end
end

Manager.Add("snowbear", function()
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	const toy = workspace.Toys:FindFirstChild(TOY)
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not toy or not platform or not platform:IsA("BasePart") then
		next_check = os.clock() + RETRY
		return true
	end

	const console = assert(State.Console)
	const position = platform.Position
	local bear = find()
	if not bear then
		if has_leftover() then
			next_check = os.clock() + LEFT_RETRY
			return true
		end
		const left = Toys.GetCooldown(TOY, toy, Remotes.Cache())
		if left > 0 then
			next_check = os.clock() + math.min(left, RETRY)
			return true
		end
		if not Toys.DoToy(TOY, { Instance = toy, Position = position }) then
			if not Context.Cancelled then
				next_check = os.clock() + RETRY
			end
			return false
		end
		WaitWhile(function()
			return not Context.Cancelled and not find()
		end, 8)
		bear = find()
	end
	if not bear or Context.Cancelled then
		return false
	end

	const level = model_level(bear, own_level())
	const tracker = SnowbearDrops.Watch(bear)
	const place = Arena.PlaceNear(position, RADIUS, WALK_SPEED)
	console.Status(nil, "Fighting", bear.Name)
	const result = fight_to_half(place, bear, level, tracker)

	if result == "died" then
		pause_after_death(console)
		return false
	elseif result == "spared" then
		abandoned[bear] = true
		if not Context.Cancelled then
			console.Status(true, "Collecting Snowflake drops from", bear.Name)
			SnowbearDrops.Collect(tracker)
		end
		local died = State.Humanoid.Health <= 0
		if not Context.Cancelled and not died then
			console.Log(`Leaving {bear.Name} at half health; letting it melt`)
			console.Status(true, "Leaving Snowbear at half health in", "Spider Field")
			died = SnowbearDrops.HoldBack(bear)
		end
		if died then
			pause_after_death(console)
		end
		return died == false
	elseif result ~= "stopped" and not Context.Cancelled then
		-- Gathers the Snowflake rings, including the final drops when a lower-level bear is killed.
		SnowbearDrops.Collect(tracker)
		if not Context.Cancelled then
			console.Log("The Snowbear is gone, collecting its loot")
			Arena.LootAround(position)
		end
	end
	return false
end, { "Passive" })

const function refresh()
	next_check = 0
	Manager.Cancel("snowbear", StateConfig.snowbear, State.Task1, "Cancelled", true)
end
refresh()
Config.OnChange("snowbear", refresh)
return nil
