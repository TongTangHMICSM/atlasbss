const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Credits = require("@s/utils/constants/credits")

const credits: { Types.SchemaItem? } = {}
for _, text in Credits do
	table.insert(credits, UI.Label(text))
end
table.insert(credits, UI.Button("Copy Discord", "discord_copy"))

return UI.Tab("Home", "rbxassetid://10723415903", {
	UI.Folder("Home", {
		UI.Label("Uptime: 00:00:00", "uptime"),
		UI.Label("Server Uptime: 00:00:00", "server_uptime"),
		UI.Label("Total Honey: 0?", "total_honey"),
		UI.Label("Session Honey: 0?", "session_honey"),
		UI.Label("Honey Per Hour: 0?", "honey_per_hour"),
		UI.Label("Honey Last Hour: 0?", "honey_last_hour"),
		UI.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

	UI.Folder("Anomalies", {
		UI.Label("Server Anomalies: checking...", "anomaly_status_summary"),
		UI.Label("Detector: checking...", "anomaly_status_detector"),
		UI.Label("Worker: Idle", "anomaly_status_worker"),
		UI.Label("Bamboo: Idle", "anomaly_status_bamboo"),
		UI.Label("Bamboo Rune: checking...", "anomaly_status_bamboo_rune"),
		UI.Label("Sunflower: Idle", "anomaly_status_sunflower"),
		UI.Label("Sunflower Rune: checking...", "anomaly_status_sunflower_rune"),
		UI.Label("Rose: Idle", "anomaly_status_rose"),
		UI.Label("Rose Rune: checking...", "anomaly_status_rose_rune"),
	}, { Enabled = true }),

	UI.Folder("Credits", credits, { Right = true, Enabled = true }),
}, nil, { Local = true })
