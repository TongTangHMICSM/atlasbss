const UI = require("@s/ui_schema/builder")

return UI.Tab("Webhook", "rbxassetid://10723426722", {
	UI.Folder("Webhook", {
		UI.Label("Periodic embeds: player, uptime, honey and pollen."),
		UI.Switch("Enable Webhook", "webhook", false),
		UI.TextBox("Webhook URL", "webhook_url", "", { Local = true }), --todo add guide with images on how to get webhook url
		UI.Slider("Webhook Interval (minutes)", "webhook_interval", 1, 60, 5),
		UI.Button("Send Test", "webhook_test"),
	}, { Enabled = true }),

	UI.Folder("Webhook Settings", {
		UI.Label("Choose what the status messages contain."),
		UI.Switch("Send Balloon Pollen", "webhook_balloon", true),
		UI.Switch("Send Nectars", "webhook_nectars", true),
		UI.Switch("Send Planters", "webhook_planters", true),
		UI.Switch("Send Items", "webhook_items", true),
		UI.Switch("Send Quest Done", "webhook_quest_done", false),
		UI.Switch("Send Ready Runes", "webhook_ready_runes", true, {
			Tooltip = "Notify when a rune is ready to activate with your current Hive Combo.",
		}),
		UI.Switch("Send Stickers", "webhook_stickers", false),
		UI.Switch("Send Beequips", "webhook_beequips", false),
		UI.Switch("Send Digital Bee Drives", "webhook_drives", true),
		UI.Switch("Send Stump Snail Health", "webhook_snail", true),
		UI.Switch("Only While Fighting", "webhook_snail_fighting", false, {
			Indent = true,
			ShowIf = { Id = "webhook_snail" },
		}),
		UI.Switch("Send Commando Chick Health", "webhook_commando", true),
		UI.Switch("Only While Fighting", "webhook_commando_fighting", false, {
			Indent = true,
			ShowIf = { Id = "webhook_commando" },
		}),
		UI.Switch("Send Dapper Bear Shop", "webhook_dappershop", true),
		UI.Switch("Send Disconnect", "webhook_disconnect", false),
		UI.TextBox("Disconnect Ping ID", "webhook_disconnect_id", "", {
			Indent = true,
			ShowIf = { Id = "webhook_disconnect" },
		}),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Graph Settings", {
		UI.Label("Uploads a Natro-style PNG graph of honey made per minute during the last hour."),
		UI.Switch("Enabled", "webhook_graph", false),
		UI.TextBox("Webhook URL (empty: same)", "webhook_graph_url", "", { Local = true }),
		UI.Slider("Graph Interval (minutes)", "webhook_graph_interval", 10, 120, 60),
		UI.Button("Send Test (Graph)", "webhook_graph_test"),
	}),

	UI.Folder("Dashboard", {
		UI.Switch("Enable Dashboard", "dashboard", false),
		UI.TextBox("API Key", "dashboard_key", ""),
		UI.Button("Copy Link", "dashboard_copy"),
	}, { Local = true }),
})
