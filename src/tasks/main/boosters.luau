const Manager = require("@s/core/manager")
const State = require("@s/state")
const Config = require("@s/core/config")
const Remotes = require("@s/remotes")
const Toys = require("@s/features/toys")
const Boosters = require("@s/features/boosters")

local next_wake = 0
const retry_at: { [string]: number } = {}

const function refresh()
	next_wake = 0
	table.clear(retry_at)

	local enabled = Boosters.Enabled()
	Manager.Cancel("boosters", enabled, State.Task1, "Cancelled", true)
	Manager.EnabledTasks.boosters = if enabled then true else nil
end

Manager.Add("boosters", function(context)
	if not Boosters.Enabled() then
		return true
	end

	const now = os.clock()
	if now < next_wake then
		return true
	end

	const data = Remotes.Cache()
	const wanted = Boosters.WantedStacks()
	const ready = {}
	local cooldown = 300

	for _, machine in Boosters.MACHINES do
		if not Boosters.Allowed(machine.Name) or not Boosters.MachineUseful(machine, wanted) then
			continue
		end

		const toy = workspace.Toys:FindFirstChild(machine.Name)
		const platform = if toy then toy:FindFirstChild("Platform") else nil
		if not toy or not platform or not platform:IsA("BasePart") then
			continue
		end

		const remaining = math.max(
			Toys.GetCooldown(machine.Name, toy, data),
			(retry_at[machine.Name] or 0) - now
		)

		if remaining > 0 then
			cooldown = math.min(cooldown, remaining)
			continue
		end

		ready[machine.Name] = {
			Instance = toy,
			Position = platform.Position,
		}
	end

	if not next(ready) then
		next_wake = now + math.max(1, cooldown)
		return true
	end

	const start = State.Root.Position
	local best_name: string?
	local best_distance = math.huge

	for name, toy in ready do
		const distance = (start - toy.Position).Magnitude
		if distance < best_distance then
			best_distance = distance
			best_name = name
		end
	end

	const name = assert(best_name)
	const console = assert(State.Console)
	console.Log("Using booster:", name)

	if not Toys.DoToy(name, ready[name]) then
		if context.Cancelled then
			return false
		end

		retry_at[name] = os.clock() + 60
		return true
	end

	retry_at[name] = nil
	next_wake = 0
	return true
end)

refresh()
Config.OnChange("boosters_enabled", refresh)
Config.OnChange("boosters_allowed", refresh)
Config.OnChange("boosters_required", refresh)
Config.OnChange("boosters_fields_bl", refresh)
Config.OnChange("boosters_min", refresh)
Config.OnChange("boosters_wanted", refresh)
Config.OnChange("boosters_dice_time", refresh)

return nil
