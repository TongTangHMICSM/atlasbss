-- Renders the honey history as a dark line chart PNG, in the spirit of the
-- graph Natro Macro attaches to its Discord reports. Pure Luau, no Roblox
-- rendering APIs: the webhook can call this from a background task.
const PNG = require("@s/utils/png")

export type ChartInput = {
	Values: { number },
	Best: number,
	Hour: number,
	Test: boolean?,
}

const WIDTH, HEIGHT = 1200, 460
const PLOT_X, PLOT_Y, PLOT_W, PLOT_H = 120, 112, 1040, 270
const MAX_MINUTES = 60

-- Indexed palette: keep colours in one place because the PNG stores indexes.
const PALETTE = {
	0x11161D, -- 0 page background
	0x18212C, -- 1 plot background
	0x273442, -- 2 minor grid
	0x3B4C5E, -- 3 major grid / border
	0xF2F5F7, -- 4 primary text
	0x9DAAB7, -- 5 secondary text
	0x6E5121, -- 6 dim gold line
	0x2D3540, -- 7 area fill
	0xE5A93B, -- 8 honey line
	0xFFD36B, -- 9 latest point highlight
	0x57F287, -- 10 boost marker
	0x0D1218, -- 11 title strip
	0x8A6A2B, -- 12 footer rule
}

-- 5x7 uppercase bitmap glyphs. Only the characters used by the chart are kept.
const FONT = {
	[" "] = { "00000", "00000", "00000", "00000", "00000", "00000", "00000" },
	A = { "01110", "10001", "10001", "11111", "10001", "10001", "10001" },
	B = { "11110", "10001", "10001", "11110", "10001", "10001", "11110" },
	C = { "01111", "10000", "10000", "10000", "10000", "10000", "01111" },
	D = { "11110", "10001", "10001", "10001", "10001", "10001", "11110" },
	E = { "11111", "10000", "10000", "11110", "10000", "10000", "11111" },
	F = { "11111", "10000", "10000", "11110", "10000", "10000", "10000" },
	G = { "01111", "10000", "10000", "10111", "10001", "10001", "01111" },
	H = { "10001", "10001", "10001", "11111", "10001", "10001", "10001" },
	I = { "11111", "00100", "00100", "00100", "00100", "00100", "11111" },
	J = { "00111", "00010", "00010", "00010", "00010", "10010", "01100" },
	K = { "10001", "10010", "10100", "11000", "10100", "10010", "10001" },
	L = { "10000", "10000", "10000", "10000", "10000", "10000", "11111" },
	M = { "10001", "11011", "10101", "10101", "10001", "10001", "10001" },
	N = { "10001", "11001", "10101", "10011", "10001", "10001", "10001" },
	O = { "01110", "10001", "10001", "10001", "10001", "10001", "01110" },
	P = { "11110", "10001", "10001", "11110", "10000", "10000", "10000" },
	Q = { "01110", "10001", "10001", "10001", "10101", "10010", "01101" },
	R = { "11110", "10001", "10001", "11110", "10100", "10010", "10001" },
	S = { "01111", "10000", "10000", "01110", "00001", "00001", "11110" },
	T = { "11111", "00100", "00100", "00100", "00100", "00100", "00100" },
	U = { "10001", "10001", "10001", "10001", "10001", "10001", "01110" },
	V = { "10001", "10001", "10001", "10001", "10001", "01010", "00100" },
	W = { "10001", "10001", "10001", "10101", "10101", "10101", "01010" },
	X = { "10001", "10001", "01010", "00100", "01010", "10001", "10001" },
	Y = { "10001", "10001", "01010", "00100", "00100", "00100", "00100" },
	Z = { "11111", "00001", "00010", "00100", "01000", "10000", "11111" },
	["0"] = { "01110", "10001", "10011", "10101", "11001", "10001", "01110" },
	["1"] = { "00100", "01100", "00100", "00100", "00100", "00100", "01110" },
	["2"] = { "01110", "10001", "00001", "00010", "00100", "01000", "11111" },
	["3"] = { "11110", "00001", "00001", "01110", "00001", "00001", "11110" },
	["4"] = { "00010", "00110", "01010", "10010", "11111", "00010", "00010" },
	["5"] = { "11111", "10000", "11110", "00001", "00001", "10001", "01110" },
	["6"] = { "00110", "01000", "10000", "11110", "10001", "10001", "01110" },
	["7"] = { "11111", "00001", "00010", "00100", "01000", "01000", "01000" },
	["8"] = { "01110", "10001", "10001", "01110", "10001", "10001", "01110" },
	["9"] = { "01110", "10001", "10001", "01111", "00001", "00010", "01100" },
	["."] = { "00000", "00000", "00000", "00000", "00000", "00110", "00110" },
	[":"] = { "00000", "00110", "00110", "00000", "00110", "00110", "00000" },
	["-"] = { "00000", "00000", "00000", "11111", "00000", "00000", "00000" },
	["+"] = { "00000", "00100", "00100", "11111", "00100", "00100", "00000" },
	["/"] = { "00001", "00010", "00010", "00100", "01000", "01000", "10000" },
}

const function compact(value: number): string
	const units = {
		{ 1e15, "Q" },
		{ 1e12, "T" },
		{ 1e9, "B" },
		{ 1e6, "M" },
		{ 1e3, "K" },
	}
	for _, unit in units do
		if math.abs(value) >= unit[1] then
			const scaled = value / unit[1]
			return if math.abs(scaled) >= 100
				then string.format("%.0f%s", scaled, unit[2])
				else string.format("%.1f%s", scaled, unit[2])
		end
	end
	return if math.abs(value) >= 100 then string.format("%.0f", value) else string.format("%.1f", value)
end

--- Returns PNG bytes for the chart.
const function Render(input: ChartInput): string
	const pixels = buffer.create(WIDTH * HEIGHT)

	const function put(x: number, y: number, colour: number)
		if x >= 0 and x < WIDTH and y >= 0 and y < HEIGHT then
			buffer.writeu8(pixels, y * WIDTH + x, colour)
		end
	end

	const function rect(x: number, y: number, width: number, height: number, colour: number)
		for yy = math.max(0, y), math.min(HEIGHT - 1, y + height - 1) do
			for xx = math.max(0, x), math.min(WIDTH - 1, x + width - 1) do
				buffer.writeu8(pixels, yy * WIDTH + xx, colour)
			end
		end
	end

	const function line(x0: number, y0: number, x1: number, y1: number, colour: number, thickness: number?)
		local x, y = math.floor(x0 + 0.5), math.floor(y0 + 0.5)
		const target_x, target_y = math.floor(x1 + 0.5), math.floor(y1 + 0.5)
		const dx, dy = math.abs(target_x - x), math.abs(target_y - y)
		const sx = if x < target_x then 1 else -1
		const sy = if y < target_y then 1 else -1
		local error = dx - dy
		const radius = math.max(0, math.floor((thickness or 1) / 2))
		while true do
			if radius == 0 then
				put(x, y, colour)
			else
				rect(x - radius, y - radius, radius * 2 + 1, radius * 2 + 1, colour)
			end
			if x == target_x and y == target_y then
				break
			end
			const twice = error * 2
			if twice > -dy then
				error -= dy
				x += sx
			end
			if twice < dx then
				error += dx
				y += sy
			end
		end
	end

	const function text_width(text: string, scale: number): number
		return #text * 6 * scale - scale
	end

	const function text(x: number, y: number, value: string, scale: number, colour: number, align: string?)
		const upper = string.upper(value)
		local cursor = x
		if align == "right" then
			cursor -= text_width(upper, scale)
		elseif align == "center" then
			cursor -= math.floor(text_width(upper, scale) / 2)
		end
		for index = 1, #upper do
			const glyph = FONT[string.sub(upper, index, index)] or FONT[" "]
			for row = 1, 7 do
				const bits = glyph[row]
				for column = 1, 5 do
					if string.sub(bits, column, column) == "1" then
						rect(cursor + (column - 1) * scale, y + (row - 1) * scale, scale, scale, colour)
					end
				end
			end
			cursor += 6 * scale
		end
	end

	-- Header and plot panel.
	rect(0, 0, WIDTH, 88, 11)
	rect(0, 88, WIDTH, 2, 12)
	text(PLOT_X, 25, "HONEY GRAPH", 3, 4)
	text(WIDTH - 42, 36, "ATLAS BSS", 2, 5, "right")
	if #input.Values > 0 then
		text(PLOT_X, 61, `HONEY MADE PER MINUTE  LAST {#input.Values} MIN`, 1, 5)
	else
		text(PLOT_X, 61, "WAITING FOR THE FIRST MINUTE OF HONEY DATA", 1, 5)
	end

	rect(PLOT_X - 1, PLOT_Y - 1, PLOT_W + 2, PLOT_H + 2, 3)
	rect(PLOT_X, PLOT_Y, PLOT_W, PLOT_H, 1)

	-- Grid and value labels. Use a small positive ceiling when there is no data.
	local peak = 0
	for _, value in input.Values do
		peak = math.max(peak, value)
	end
	if peak <= 0 then
		peak = 1
	end
	const bottom = PLOT_Y + PLOT_H
	for row = 0, 4 do
		const y = bottom - math.floor(PLOT_H * row / 4 + 0.5)
		if row > 0 and row < 4 then
			line(PLOT_X, y, PLOT_X + PLOT_W - 1, y, 2, 1)
		end
		text(PLOT_X - 14, y - 7, compact(peak * row / 4), 2, 5, "right")
	end
	for column = 0, 6 do
		const x = PLOT_X + math.floor(PLOT_W * column / 6 + 0.5)
		if column > 0 and column < 6 then
			line(x, PLOT_Y + 1, x, bottom - 1, 2, 1)
		end
		const label = if column == 6 then "NOW" else `-{60 - column * 10}M`
		const align = if column == 0 then "left" elseif column == 6 then "right" else "center"
		text(x, bottom + 14, label, 1, 5, align)
	end

	const values = input.Values
	const count = #values
	if count > 0 then
		const step = PLOT_W / (MAX_MINUTES - 1)
		const points = {}
		for index = 1, count do
			const value = math.max(0, values[index])
			const x = PLOT_X + PLOT_W - (count - index) * step
			const y = bottom - value / peak * (PLOT_H - 8)
			points[index] = { x = x, y = y }
		end

		-- Fill beneath the polyline, column by column.
		if count == 1 then
			const point = points[1]
			for y = math.floor(point.y + 0.5), bottom - 1 do
				put(math.floor(point.x + 0.5), y, 7)
			end
			rect(math.floor(point.x + 0.5) - 3, math.floor(point.y + 0.5) - 3, 7, 7, 8)
		else
			for index = 1, count - 1 do
				const a, b = points[index], points[index + 1]
				const first = math.max(PLOT_X, math.ceil(a.x))
				const last = math.min(PLOT_X + PLOT_W - 1, math.floor(b.x))
				for x = first, last do
					const t = if b.x ~= a.x then (x - a.x) / (b.x - a.x) else 0
					const y = math.floor(a.y + (b.y - a.y) * t + 0.5)
					for fill_y = y, bottom - 1 do
						put(x, fill_y, 7)
					end
				end
			end
			for index = 1, count - 1 do
				const a, b = points[index], points[index + 1]
				line(a.x, a.y, b.x, b.y, 8, 2)
			end
			for _, point in points do
				rect(math.floor(point.x + 0.5) - 2, math.floor(point.y + 0.5) - 2, 5, 5, 8)
			end
			const newest = points[count]
			rect(math.floor(newest.x + 0.5) - 3, math.floor(newest.y + 0.5) - 3, 7, 7, 9)
		end
	else
		text(PLOT_X + PLOT_W / 2, PLOT_Y + PLOT_H / 2 - 14, "NO DATA YET", 3, 5, "center")
	end

	-- Footer summary mirrors the two embed fields.
	line(PLOT_X, 414, PLOT_X + PLOT_W - 1, 414, 12, 1)
	text(PLOT_X, 427, if input.Test then "TEST GRAPH" else "SESSION HONEY", 1, 5)
	text(WIDTH - 42, 427, `BEST MINUTE {compact(input.Best)}   AVG PER HOUR {compact(input.Hour)}`, 2, 4, "right")

	return PNG.Encode(WIDTH, HEIGHT, pixels, PALETTE)
end

return { Render = Render }
