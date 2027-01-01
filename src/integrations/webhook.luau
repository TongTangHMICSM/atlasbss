-- Discord status webhook, ported from Atlas BSS Plus (AGPL-3.0-only).
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Tasks = require("@s/core/tasks")
const Services = require("@s/services")
const HttpService = Services.HttpService
const Player = Services.LocalPlayer

const Transport = require("@s/integrations/webhook_transport")
const Payload = require("@s/integrations/webhook_payload")
const GetUrl = require("@s/integrations").GetUrl
const HttpRequest = require("@s/integrations").Req
const Format = require("@s/utils/format")
const Remotes = require("@s/remotes")
const PlanterTimer = require("@s/features/planters/timer")

const request_fn = request or http_request
const started = os.clock()

const ITEMS = {
	"Ticket",
	"RoyalJelly",
	"StarJelly",
	"Gumdrops",
	"Stinger",
	"Enzymes",
	"Oil",
	"Glue",
	"TropicalDrink",
	"RedExtract",
	"BlueExtract",
	"Micro-Converter",
	"MagicBean",
	"FieldDice",
	"SmoothDice",
	"LoadedDice",
	"CloudVial",
	"Neonberry",
	"Bitterberry",
	"JellyBeans",
	"Cog",
	"RoboPass",
	"AntPass",
	"Snowflake",
	"GingerbreadBear",
	"Slot-Swapper",
}

local last_test = -math.huge

const function notify(title: string, message: string, success: boolean)
	const handler = State.Notify
	if handler then
		handler(title, message, { Type = if success then "success" else "error" })
	end
end

const function get_stat(stats: Instance?, name: string): string?
	const stat = if stats then stats:FindFirstChild(name) else nil
	if stat and (stat:IsA("NumberValue") or stat:IsA("IntValue")) then
		const value = stat.Value
		if value == value and math.abs(value) < math.huge then
			return Format.FormatNum(value)
		end
	end
	return nil
end

const function completed(): { string }?
	if not StateConfig.webhook_quest_done then
		return nil
	end
	const ok, list = pcall(function()
		return table.clone(Remotes.Cache().Quests.Completed)
	end)
	return if ok then list else nil
end

const function extras(quests: string?)
	const fields: { { name: string, value: string, inline: boolean } } = {}

	const function add(name: string, value: string?, wide: boolean?)
		if value and value ~= "" then
			table.insert(fields, { name = name, value = value, inline = not wide })
		end
	end

	if StateConfig.webhook_balloon then
		const ok, pollen = pcall(function()
			const balloon = Remotes.Cache().HiveBalloon
			return if balloon then balloon.Pollen else 0
		end)
		if ok and type(pollen) == "number" and pollen >= 0 and pollen < math.huge then
			add("Hive Balloon Pollen", Format.FormatNum(pollen))
		end
	end

	if StateConfig.webhook_nectars then
		const lines = {}
		const now = workspace:GetServerTimeNow()
		for _, name in { "Comforting", "Invigorating", "Motivating", "Refreshing", "Satisfying" } do
			const ok, tile = pcall(Remotes.GetBuffTile, name .. " Nectar")
			if ok and tile and type(tile.TimerStart) == "number" and type(tile.TimerDur) == "number" then
				const left = tile.TimerStart + tile.TimerDur - now
				if left > 0 and left < math.huge then
					table.insert(lines, name .. ": " .. Format.FormatTime(left))
				end
			end
		end
		add("Active Nectars", Payload.Lines(lines), true)
	end

	if StateConfig.webhook_planters then
		const ok, list = pcall(function()
			return Remotes.GetPlanters()
		end)
		const lines = {}
		if ok then
			for _, planter in list do
				const formatted_ok, text = pcall(PlanterTimer, planter)
				if formatted_ok and type(text) == "string" then
					table.insert(lines, text)
				end
			end
		end
		add("Planters", Payload.Lines(lines), true)
	end

	if StateConfig.webhook_items then
		const ok, lines = pcall(function()
			const eggs = Remotes.Cache().Eggs
			const result = {}
			for _, id in ITEMS do
				const amount = eggs[id] or 0
				const info = Remotes.EggTypes[id]
				if amount > 0 and info then
					table.insert(result, `{info.DisplayName}: {Format.FormatNum(amount)}`)
				end
			end
			return result
		end)
		add("Items", Payload.Lines(if ok then lines else {}), true)
	end

	if StateConfig.webhook_drives then
		const ok, lines = pcall(function()
			const eggs = Remotes.Cache().Eggs
			const result = {}
			for _, color in { "Red", "Blue", "White", "Glitched" } do
				const amount = eggs[`{color}Drive`] or 0
				if amount > 0 then
					table.insert(result, `{color}: {amount}`)
				end
			end
			return result
		end)
		add("Drives", Payload.Lines(if ok then lines else {}), true)
	end

	if StateConfig.webhook_stickers then
		const ok, text = pcall(function()
			const stickers = Remotes.Cache().Stickers
			return `{#stickers.Book} in the book, {#stickers.Inbox} in the inbox`
		end)
		add("Stickers", if ok then text else nil)
	end

	if StateConfig.webhook_beequips then
		const ok, text = pcall(function()
			const beequips = Remotes.Cache().Beequips
			return `{#beequips.Case} in the case, {#beequips.Storage} in storage`
		end)
		add("Beequips", if ok then text else nil)
	end

	add("Quests Completed", quests, true)
	return fields
end

const function send(is_test: boolean, quests: string?): (boolean, string?)
	const stats = Player:FindFirstChild("CoreStats")
	const payload = Payload.Build({
		Player = Player.Name,
		Extra = extras(quests),
		Uptime = Format.FormatTime(os.clock() - started),
		Honey = get_stat(stats, "Honey"),
		Pollen = get_stat(stats, "Pollen"),
		Capacity = get_stat(stats, "Capacity"),
		Field = State.FieldName,
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = GetUrl("icon.png"),
		Test = is_test,
	})

	return Transport.Send(request_fn, StateConfig.webhook_url, HttpService:JSONEncode(payload))
end

type ReadyNotification = {
	Field: string,
	Anomaly: string,
}

const ready_queue: { ReadyNotification } = {}
const READY_QUEUE_LIMIT = 6

const function send_ready(item: ReadyNotification): (boolean, string?)
	const payload = Payload.RuneReady({
		Player = Player.Name,
		Field = item.Field,
		Anomaly = item.Anomaly,
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = GetUrl("icon.png"),
	})
	return Transport.Send(request_fn, StateConfig.webhook_url, HttpService:JSONEncode(payload))
end

const function flush_ready()
	if #ready_queue == 0 or Tasks.Get("webhook_ready") then
		return
	end
	if not State.Active or not StateConfig.webhook or not StateConfig.webhook_ready_runes then
		table.clear(ready_queue)
		return
	end
	if not Transport.ValidateUrl(StateConfig.webhook_url) then
		table.clear(ready_queue)
		return
	end

	Tasks.Add("webhook_ready", function()
		while State.Active and StateConfig.webhook and StateConfig.webhook_ready_runes do
			const item = table.remove(ready_queue, 1)
			if not item then
				break
			end

			const ok, err = send_ready(item)
			if not ok then
				const console = State.Console
				if console then
					console.Warn("Webhook Rune:", err)
				end
				if #ready_queue > 0 then
					task.wait(1)
				end
			end
		end
	end)
end

const function ReadyRefresh()
	if not StateConfig.webhook or not StateConfig.webhook_ready_runes then
		table.clear(ready_queue)
		Tasks.Cancel("webhook_ready")
	else
		flush_ready()
	end
end

const function OnRuneReady(field: string, anomaly: string)
	if not State.Active or not StateConfig.webhook or not StateConfig.webhook_ready_runes then
		return
	end
	if not Transport.ValidateUrl(StateConfig.webhook_url) then
		return
	end

	table.insert(ready_queue, { Field = field, Anomaly = anomaly })
	if #ready_queue > READY_QUEUE_LIMIT then
		table.remove(ready_queue, 1)
	end
	flush_ready()
end

const function Refresh()
	Tasks.Cancel("webhook")

	if not State.Active or not State.Notify or not StateConfig.webhook then
		table.clear(ready_queue)
		Tasks.Cancel("webhook_ready")
		return
	end

	if not Transport.ValidateUrl(StateConfig.webhook_url) then
		table.clear(ready_queue)
		Tasks.Cancel("webhook_ready")
		notify("Webhook", "Enter a valid Discord webhook URL.", false)
		return
	end

	Tasks.Add("webhook", function()
		local failures = 0
		local previous = completed()

		while State.Active and StateConfig.webhook do
			const interval = math.clamp(StateConfig.webhook_interval, 1, 60)
			task.wait(interval * 60)

			if not State.Active or not StateConfig.webhook then
				break
			end

			const current = completed()
			const ok, err = send(false, Payload.Completed(previous, current))
			if ok then
				previous = current or previous
				failures = 0
			else
				failures += 1
				const console = State.Console
				if console then
					console.Warn("Webhook:", err)
				end

				if failures >= 3 then
					notify("Webhook paused", "Three requests failed. Check the URL and re-enable the webhook.", false)
					return
				end
			end
		end
	end)
end

const function Test()
	if not State.Active or not State.Notify or Tasks.Get("webhook_test") then
		return
	end

	const now = os.clock()
	if now - last_test < 5 then
		notify("Webhook", "Please wait before sending another test.", false)
		return
	end
	last_test = now

	Tasks.Add("webhook_test", function()
		const ok, err = send(true, nil)
		if State.Active then
			notify("Webhook test", if ok then "Test message sent." else err or "Webhook request failed.", ok)
		end
	end)
end

-- Upstream webhook embed API, retained alongside the fork's richer status
-- transport so console, quests, item packs, and disconnect alerts keep working.
export type WebhookField = {
	name: string,
	value: string,
	inline: boolean,
}

export type WebhookEmbed = {
	author: { name: string, icon_url: string },
	description: string?,
	fields: { WebhookField }?,
	image: { url: string }?,
}

const function CanSend(): boolean
	return State.Active and StateConfig.webhook and StateConfig.webhook_url ~= ""
end

const function CreateEmbed(title: string, description: string?): WebhookEmbed
	return {
		author = { name = title, icon_url = GetUrl("icon.png") },
		description = description,
	}
end

const function Post(embeds: { WebhookEmbed }?, image: string?, content: string?): boolean
	const json = HttpService:JSONEncode({
		username = "Atlas BSS",
		avatar_url = GetUrl("icon.png"),
		content = content,
		embeds = embeds,
	})

	local content_type = "application/json"
	local body = json

	if image then
		content_type = "multipart/form-data; boundary=boundary"
		body = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
			.. json
			.. "\n"
			.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
			.. "Content-Type: image/png\n\n"
			.. image
			.. "\n--boundary--"
	end

	return HttpRequest({
		Method = "POST",
		Url = StateConfig.webhook_url,
		Headers = { ["Content-Type"] = content_type },
		Body = body,
	}, "Failed to send webhook:") ~= nil
end

const function SendEmbed(title: string, description: string): boolean
	return Post({ CreateEmbed(title, description) })
end

return {
	Refresh = Refresh,
	Test = Test,
	ReadyRefresh = ReadyRefresh,
	OnRuneReady = OnRuneReady,
	CanSend = CanSend,
	CreateEmbed = CreateEmbed,
	Post = Post,
	SendEmbed = SendEmbed,
}
