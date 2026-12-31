-- Samples honey every two seconds and handles the graph webhook settings.
-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Tasks = require("@s/core/tasks")
const State = require("@s/state")
const Config = require("@s/core/config")
const Core = require("@s/features/honey_graph_core")
const Graph = require("@s/features/honey_graph")
const Player = require("@s/services").LocalPlayer
const Webhook = require("@s/integrations/webhook_graph")

const SECONDS = 2

Tasks.Add("honey_graph", function()
	const honey = Player.CoreStats.Honey
	local last = honey.Value
	while State.Active do
		const now = honey.Value
		-- Spending is not a loss of what was made.
		Core.Add(Graph, os.clock(), math.max(now - last, 0), false)
		last = now
		task.wait(SECONDS)
	end
end)

Webhook.Refresh()
Config.OnChange("webhook_graph", Webhook.Refresh)
Config.OnChange("webhook_graph_url", Webhook.Refresh)
Config.OnChange("webhook_graph_interval", Webhook.Refresh)
Config.OnChange("webhook_graph_test", Webhook.Test)
return true
