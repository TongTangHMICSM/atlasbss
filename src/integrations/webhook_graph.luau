-- Posts the honey graph to Discord. Adapted from Atlas BSS Plus (AGPL-3.0-only).
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Tasks = require("@s/core/tasks")
const Services = require("@s/services")
const HttpService = Services.HttpService

const Transport = require("@s/integrations/webhook_transport")
const Payload = require("@s/integrations/webhook_payload")
const GetUrl = require("@s/integrations").GetUrl
const FormatNum = require("@s/utils/format").FormatNum
const Core = require("@s/features/honey_graph_core")
const Graph = require("@s/features/honey_graph")
const GraphImage = require("@s/features/honey_graph_image")

const request_fn = request or http_request
const MAX_FAILURES = 3
const BOUNDARY = "----AtlasBSSHoneyGraphBoundary"
local last_test = -math.huge

const function url(): string
	const own = StateConfig.webhook_graph_url
	return if own ~= "" then own else StateConfig.webhook_url
end

const function notify(title: string, text: string, good: boolean)
	const show = State.Notify
	if show then
		show(title, text, { Type = if good then "success" else "error" })
	end
end

const function send(test: boolean): (boolean, string?)
	const best, hour = Core.Summary(Graph)
	const payload = Payload.GraphImage({
		Minutes = #Graph.Minutes,
		Best = FormatNum(best),
		Hour = FormatNum(hour),
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = GetUrl("icon.png"),
		Test = test,
	})
	const png = GraphImage.Render({
		Values = Core.Rates(Graph),
		Best = best,
		Hour = hour,
		Test = test,
	})
	-- Same attachment layout Natro uses for its report graphs: payload_json
	-- followed by a binary PNG part and an attachment:// reference in the embed.
	const body = table.concat({
		`--{BOUNDARY}\r\n`,
		'Content-Disposition: form-data; name="payload_json"\r\n',
		"Content-Type: application/json\r\n\r\n",
		HttpService:JSONEncode(payload),
		`\r\n--{BOUNDARY}\r\n`,
		'Content-Disposition: form-data; name="files[0]"; filename="honey-graph.png"\r\n',
		"Content-Type: image/png\r\n\r\n",
		png,
		`\r\n--{BOUNDARY}--\r\n`,
	})
	return Transport.Send(request_fn, url(), body, `multipart/form-data; boundary={BOUNDARY}`)
end

const function Refresh()
	Tasks.Cancel("webhook_graph")
	if not State.Active or not State.Notify or not StateConfig.webhook_graph then
		return
	elseif not Transport.ValidateUrl(url()) then
		notify("Graph", "Enter a valid Discord webhook URL, here or above.", false)
		return
	end

	Tasks.Add("webhook_graph", function()
		local failures = 0
		while State.Active and StateConfig.webhook_graph do
			task.wait(math.clamp(StateConfig.webhook_graph_interval, 10, 120) * 60)
			if not State.Active or not StateConfig.webhook_graph then
				break
			end
			const ok, err = send(false)
			failures = if ok then 0 else failures + 1
			const console = State.Console
			if not ok and console then
				console.Warn("Graph:", err)
			end
			if failures >= MAX_FAILURES then
				notify("Graph paused", "Three requests failed. Check the URL and turn it on again.", false)
				return
			end
		end
	end)
end

const function Test()
	if not State.Active or Tasks.Get("webhook_graph_test") then
		return
	elseif os.clock() - last_test < 5 then
		notify("Graph", "Please wait before sending another test.", false)
		return
	end
	last_test = os.clock()
	Tasks.Add("webhook_graph_test", function()
		const ok, err = send(true)
		if State.Active then
			notify("Graph test", if ok then "Test graph sent." else err or "Webhook request failed.", ok)
		end
	end)
end

return { Refresh = Refresh, Test = Test }
