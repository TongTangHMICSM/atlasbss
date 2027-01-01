const Manager = require("@s/core/manager")
const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const Boosters = require("@s/features/boosters")

local sent_at: { [string]: number } = {}

const function time_allows_dice(best: Boosters.BoostInfo?): boolean
	if not best then
		return true
	end

	const threshold = if type(StateConfig.boosters_dice_time) == "number"
		then math.max(0, StateConfig.boosters_dice_time)
		else 90

	return best.TimeLeft >= threshold
end

const function ready(name: string, egg: string, cooldown: number, data: any, now: number): boolean
	if (data.Eggs[egg] or 0) <= 0 then
		return false
	end

	const last = math.max(tonumber(data.PlayerActiveTimes[name]) or 0, sent_at[name] or 0)
	return now - last >= cooldown
end

const function use(name: string, data: any, now: number)
	const console = assert(State.Console)
	console.Log("Using booster:", name)

	Remotes.Event.PlayerActivesCommand({ Name = name })
	data.PlayerActiveTimes[name] = now
	sent_at[name] = now
end

Manager.Add("field_boost", function()
	if not Boosters.Enabled() then
		return true
	end

	const data = Remotes.Cache()
	const now = workspace:GetServerTimeNow()
	const wanted = Boosters.WantedStacks()
	const required = StateConfig.boosters_required == true
	const best = Boosters.BestField(1)

	if required and not best then
		return true
	end

	if best and best.Stacks >= wanted then
		return true
	end

	if time_allows_dice(best) then
		for _, item in Boosters.ITEMS do
			if item.Name == "Glitter" then
				continue
			end

			if
				Boosters.Allowed(item.Name)
				and ready(item.Name, item.Egg, item.Cooldown, data, now)
			then
				use(item.Name, data, now)
				return true
			end
		end
	end

	const glitter = Boosters.ITEMS[#Boosters.ITEMS]
	if not Boosters.Allowed(glitter.Name) or not ready(glitter.Name, glitter.Egg, glitter.Cooldown, data, now) then
		return true
	end

	const target = if best
		then best.Field
		elseif not required then State.FarmingFieldName or StateConfig.field
		else nil

	if not target or Field.Find(State.Root.Position) ~= target then
		return true
	end

	const boost = Boosters.GetBoost(target)
	if boost and boost.Stacks >= wanted then
		return true
	end
	if required and not boost then
		return true
	end

	use(glitter.Name, data, now)
	return true
end)

const function refresh()
	const enabled = Boosters.Enabled()
	Manager.Cancel("field_boost", enabled, State.Task1, "Cancelled", true)
	Manager.EnabledTasks.field_boost = if enabled then true else nil
end

refresh()
Config.OnChange("boosters_enabled", refresh)
return nil
