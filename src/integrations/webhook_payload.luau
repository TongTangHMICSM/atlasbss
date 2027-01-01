-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
type Data = {
	Player: string,
	Uptime: string,
	Honey: string?,
	Pollen: string?,
	Capacity: string?,
	Field: string?,
	Timestamp: string,
	Icon: string,
	Test: boolean,
	Extra: { { name: string, value: string, inline: boolean } }?,
}

const function Build(data: Data)
	const fields = {
		{ name = "Player", value = data.Player, inline = false },
		{ name = "Uptime", value = data.Uptime, inline = true },
		{ name = "Honey", value = data.Honey or "Unavailable", inline = true },
		{ name = "Pollen", value = data.Pollen or "Unavailable", inline = true },
	}

	if data.Capacity then
		table.insert(fields, { name = "Capacity", value = data.Capacity, inline = true })
	end

	if data.Field and data.Field ~= "" then
		table.insert(fields, { name = "Field", value = data.Field, inline = true })
	end

	for _, field in data.Extra or {} do
		table.insert(fields, field)
	end

	return {
		username = "Atlas BSS",
		avatar_url = data.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = data.Icon },
				title = if data.Test then "Webhook Test" else "Status Update",
				description = if data.Test then "This is a test notification." else "Atlas BSS is running.",
				color = 0xE5A93B,
				fields = fields,
				timestamp = data.Timestamp,
			},
		},
	}
end

const function Completed(previous: { string }?, current: { string }?): string?
	if not previous or not current or #current <= #previous then
		return nil
	end
	for i, name in previous do
		if current[i] ~= name then
			return nil
		end
	end

	const names = {}
	for i = #previous + 1, #current do
		const name = current[i]
		if type(name) ~= "string" or #name > 180 or name == "" or #names >= 5 then
			break
		end
		table.insert(names, name)
	end

	const remaining = #current - #previous - #names
	if remaining > 0 then
		table.insert(names, "+" .. remaining .. " more")
	end
	return table.concat(names, "\n")
end

-- Joins lines without going over the limit of a Discord field.
const function Lines(lines: { string }): string
	local text = ""
	for i, line in lines do
		if #text + #line > 950 then
			return `{text}\n+{#lines - i + 1} more`
		end
		text = if text == "" then line else `{text}\n{line}`
	end
	return text
end

type GraphData = {
	Graph: string,
	Minutes: number,
	Best: string,
	Hour: string,
	Timestamp: string,
	Icon: string,
	Test: boolean,
}

-- The honey graph, drawn with block characters.
const function Graph(data: GraphData)
	return {
		username = "Atlas BSS",
		avatar_url = data.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = data.Icon },
				title = if data.Test then "Honey Graph Test" else "Honey Graph",
				description = if data.Minutes > 0
					then `Last {data.Minutes} minutes\n\`\`\`\n{data.Graph}\n\`\`\``
					else "Nothing measured yet, the first bar comes after a minute.",
				color = 0xE5A93B,
				fields = {
					{ name = "Average per hour", value = data.Hour, inline = true },
					{ name = "Best minute", value = data.Best, inline = true },
				},
				timestamp = data.Timestamp,
			},
		},
	}
end

type GraphImageData = {
	Minutes: number,
	Best: string,
	Hour: string,
	Timestamp: string,
	Icon: string,
	Test: boolean,
}

-- Natro-style image graph: the PNG is uploaded as files[0] and referenced by
-- the embed's attachment URL. Text fields remain available as a compact summary.
const function GraphImage(data: GraphImageData)
	return {
		username = "Atlas BSS",
		avatar_url = data.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = data.Icon },
				title = if data.Test then "Honey Graph Test" else "Honey Graph",
				description = if data.Minutes > 0
					then `Honey made per minute over the last {data.Minutes} minute{if data.Minutes == 1 then "" else "s"}.`
					else "Nothing measured yet, the first point comes after a minute.",
				color = 0xE5A93B,
				image = { url = "attachment://honey-graph.png" },
				fields = {
					{ name = "Average per hour", value = data.Hour, inline = true },
					{ name = "Best minute", value = data.Best, inline = true },
					{ name = "Measured minutes", value = tostring(data.Minutes), inline = true },
				},
				timestamp = data.Timestamp,
			},
		},
	}
end

type RuneReadyData = {
	Player: string,
	Field: string,
	Anomaly: string,
	Timestamp: string,
	Icon: string,
}

const function RuneReady(data: RuneReadyData)
	return {
		username = "Atlas BSS",
		avatar_url = data.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = data.Icon },
				title = "Rune Ready to Activate",
				description = "A rune is ready to activate with your current Hive Combo.",
				color = 0x57F287,
				fields = {
					{ name = "Player", value = data.Player, inline = true },
					{ name = "Field", value = data.Field, inline = true },
					{ name = "Anomaly", value = data.Anomaly, inline = true },
				},
				timestamp = data.Timestamp,
			},
		},
	}
end

return {
	Build = Build,
	Completed = Completed,
	Lines = Lines,
	Graph = Graph,
	GraphImage = GraphImage,
	RuneReady = RuneReady,
}
