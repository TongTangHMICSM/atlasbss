const StateConfig = require("@s/core/config").State
const Remotes = require("@s/remotes")
const Services = require("@s/services")

const REFRESH_INTERVAL = 0.5

local last_check = -math.huge
local needed = false
local remaining = 0

const function Refresh(now: number)
	last_check = now
	needed = false
	remaining = 0
	if StateConfig.quest_windy_blow ~= true or StateConfig.quest_enabled ~= true then
		return
	end

	const data = Remotes.Cache()
	const quest_data_map = Remotes.QuestData
	for _, active in pairs(data.Quests and data.Quests.Active or {}) do
		const name = if type(active) == "table" and type(active.Name) == "string" then active.Name else active
		const quest_data = if type(name) == "string" then quest_data_map[name] else nil
		if type(quest_data) ~= "table" or type(quest_data.Tasks) ~= "table" and type(quest_data.Tasks) ~= "function" then
			continue
		end

		local tasks = quest_data.Tasks
		if type(tasks) == "function" then
			const ok, resolved = pcall(Remotes.SecureCall, tasks, Services.ReplicatedStorage.Quests, data)
			if not ok or type(resolved) ~= "table" then
				continue
			end
			tasks = resolved
		end

		const start_values = if type(active) == "table" then active.StartValues else nil
		const progress_ok, progress = pcall(Remotes.QuestProgress, tasks, data, start_values, quest_data.Name)
		if not progress_ok or type(progress) ~= "table" then
			continue
		end

		for index, task in ipairs(tasks) do
			const task_progress = progress[index]
			if
				type(task) == "table"
				and task.Type == "Have Total"
				and task.Tag == "WindyBlowHits"
				and type(task_progress) == "table"
				and (tonumber(task_progress[1]) or 1) < 1
			then
				needed = true
				const target = if type(task_progress[3]) == "number" then task_progress[3] else task.Amount
				if type(target) == "number" then
					remaining += math.max(0, target - (tonumber(task_progress[2]) or 0))
				end
			end
		end
	end
end

--- True while the enabled option has an active, incomplete WindyBlowHits quest.
const function Needed(): boolean
	const now = os.clock()
	if now - last_check >= REFRESH_INTERVAL then
		Refresh(now)
	end
	return needed
end

const function Remaining(): number
	Needed()
	return remaining
end

return {
	Needed = Needed,
	Remaining = Remaining,
}
