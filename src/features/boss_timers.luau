const Config = require("@s/core/config")
const State = require("@s/state")
const Tasks = require("@s/core/tasks")
const Services = require("@s/services")
const Remotes = require("@s/remotes")
const Format = require("@s/utils/format")

const Player = Services.LocalPlayer

const TIMERS = {
	{ id = "boss_timer_commando", name = "Commando Chick", spawner = "Commando Chick" },
	{ id = "boss_timer_coconut", name = "Coconut Crab", spawner = "CoconutCrab" },
	{ id = "boss_timer_tunnel", name = "Tunnel Bear", spawner = "TunnelBear" },
	{ id = "boss_timer_king", name = "King Beetle", spawner = "King Beetle Cave" },
	{ id = "boss_timer_stump", name = "Stump Snail", spawner = "StumpSnail" },
}

const updates: { [string]: (string) -> () } = {}
for _, timer in TIMERS do
	const update = Config.GetUpdateEvent(timer.id)
	if not update then
		return false
	end
	updates[timer.id] = update
end

const function FormatDuration(seconds: number): string
	seconds = math.max(0, math.ceil(seconds))
	const days = seconds // 86400
	const clock = Format.FormatTime(seconds % 86400)
	return if days > 0 then `{days}d {clock}` else clock
end

const function IsActive(name: string): boolean
	const monsters = workspace:FindFirstChild("Monsters")
	if not monsters then
		return false
	end

	for _, model in monsters:GetChildren() do
		if not model:IsA("Model") or not string.find(model.Name, name, 1, true) then
			continue
		end
		const target = model:FindFirstChild("Target")
		if target and target:IsA("ObjectValue") and target.Value == Player then
			return true
		end
	end
	return false
end

const function Update()
	const data = Remotes.Cache()
	const monster_times = data and data.MonsterTimes or {}
	const now = workspace:GetServerTimeNow()

	for _, timer in TIMERS do
		local text: string
		if IsActive(timer.name) then
			text = "Active"
		else
			const cooldown = Remotes.GetSpawnerCooldown(timer.spawner)
			const last = tonumber(monster_times[timer.spawner])
			if not cooldown then
				text = "Unavailable"
			elseif not last then
				text = "Ready"
			else
				const remaining = last + cooldown - now
				text = if remaining > 0 then FormatDuration(remaining) else "Ready"
			end
		end
		updates[timer.id](`{timer.name}: {text}`)
	end
end

Tasks.Add("boss_timers", function()
	while State.Active do
		Update()
		task.wait(1)
	end
end)

return true
