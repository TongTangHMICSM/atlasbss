const UI = require("@s/ui_schema/builder")

return UI.Tab("Webhook", "rbxassetid://10723426722", {
	UI.Folder("Webhook", {
		UI.Label("Periodic embeds: player, uptime, honey and pollen."),
		UI.Switch("Enable Webhook", "webhook", false),
		UI.TextBox("Webhook URL", "webhook_url", ""), --todo add guide with images on how to get webhook url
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
		UI.Switch("Send Stickers", "webhook_stickers", false),
		UI.Switch("Send Beequips", "webhook_beequips", false),
		UI.Switch("Send Digital Bee Drives", "webhook_drives", true),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Dashboard", {
		UI.Label("gumtune.net dashboard sync is not implemented in this build."),
		UI.Label("The Discord webhook above is active."),
	}),
})
