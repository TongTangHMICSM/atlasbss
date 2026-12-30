const Config = require("@s/core/config")
const State = require("@s/state")
const Tasks = require("@s/core/tasks")
const Anomalies = require("@s/features/anomalies")

const LABEL_IDS = {
	summary = "anomaly_status_summary",
	worker = "anomaly_status_worker",
	bamboo = "anomaly_status_bamboo",
	bamboo_rune = "anomaly_status_bamboo_rune",
	sunflower = "anomaly_status_sunflower",
	sunflower_rune = "anomaly_status_sunflower_rune",
	rose = "anomaly_status_rose",
	rose_rune = "anomaly_status_rose_rune",
	diagnostic = "anomaly_status_detector",
}

const FIELDS = {
	["Bamboo Field"] = { key = "bamboo", name = "Bamboo" },
	["Sunflower Field"] = { key = "sunflower", name = "Sunflower" },
	["Rose Field"] = { key = "rose", name = "Rose" },
}

const updates: { [string]: (string) -> () } = {}
for key, id in LABEL_IDS do
	const update = Config.GetUpdateEvent(id)
	if not update then
		return false
	end
	updates[key] = update
end

const function UpdateLabels()
	const status = Anomalies.GetStatus()
	const count = status.active_count
	updates.summary(
		if count == 0
			then "Server Anomalies: none active"
			elseif count == 1 then "Server Anomalies: 1 active"
			else `Server Anomalies: {count} active`
	)
	updates.worker(`Worker: {status.worker}`)
	updates.diagnostic(status.diagnostic)

	for _, row in status.rows do
		const entry = FIELDS[row.field]
		if not entry then
			continue
		end

		const detail = if row.active and row.detail ~= "" then ` · {row.detail}` else ""
		updates[entry.key](`{entry.name}: {if row.active then "Active" else "Idle"}{detail}`)
		updates[entry.key .. "_rune"](`{entry.name} Rune: {row.rune}`)
	end
end

Tasks.Add("anomalies_status", function()
	while State.Active do
		const ok, update_error = pcall(UpdateLabels)
		if not ok then
			const message = string.sub(tostring(update_error), 1, 120)
			updates.diagnostic(`Detector error: {message}`)
		end
		task.wait(0.5)
	end
end)

return true
