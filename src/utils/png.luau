-- Small pure-Luau indexed PNG encoder. Uses stored DEFLATE blocks so it needs
-- no compression library: the 8-bit palette keeps a chart under 1 MiB.
const CRC_TABLE = table.create(256, 0)
for i = 0, 255 do
	local c = i
	for _ = 1, 8 do
		if bit32.band(c, 1) ~= 0 then
			c = bit32.bxor(bit32.rshift(c, 1), 0xEDB88320)
		else
			c = bit32.rshift(c, 1)
		end
	end
	CRC_TABLE[i + 1] = c
end

const function be32(value: number): string
	return string.char(
		bit32.band(bit32.rshift(value, 24), 0xFF),
		bit32.band(bit32.rshift(value, 16), 0xFF),
		bit32.band(bit32.rshift(value, 8), 0xFF),
		bit32.band(value, 0xFF)
	)
end

const function crc32(data: string): number
	local crc = 0xFFFFFFFF
	for i = 1, #data do
		const index = bit32.band(bit32.bxor(crc, string.byte(data, i)), 0xFF)
		crc = bit32.bxor(bit32.rshift(crc, 8), CRC_TABLE[index + 1])
	end
	return bit32.bxor(crc, 0xFFFFFFFF)
end

const function adler32(data: string): number
	local a, b = 1, 0
	for i = 1, #data do
		a = (a + string.byte(data, i)) % 65521
		b = (b + a) % 65521
	end
	return b * 65536 + a
end

const function chunk(tag: string, data: string): string
	return be32(#data) .. tag .. data .. be32(crc32(tag .. data))
end

const function zlib_stored(raw: string): string
	const parts = { "\120\1" }
	local offset = 1
	while offset <= #raw do
		const length = math.min(65535, #raw - offset + 1)
		const final = if offset + length > #raw then 1 else 0
		const inverted = bit32.bxor(length, 0xFFFF)
		table.insert(
			parts,
			string.char(
				final,
				bit32.band(length, 0xFF),
				bit32.band(bit32.rshift(length, 8), 0xFF),
				bit32.band(inverted, 0xFF),
				bit32.band(bit32.rshift(inverted, 8), 0xFF)
			)
		)
		table.insert(parts, string.sub(raw, offset, offset + length - 1))
		offset += length
	end
	table.insert(parts, be32(adler32(raw)))
	return table.concat(parts)
end

--- Encodes `pixels` (row-major palette indexes, one byte each) as a PNG.
--- `palette` is an array of 24-bit 0xRRGGBB colours, at most 256 entries.
const function Encode(width: number, height: number, pixels: buffer, palette: { number }): string
	assert(width > 0 and height > 0, "PNG dimensions must be positive")
	assert(#palette > 0 and #palette <= 256, "PNG palette must contain 1-256 colours")
	assert(buffer.len(pixels) == width * height, "PNG pixel buffer has the wrong size")

	const rows = table.create(height + 1)
	for y = 0, height - 1 do
		rows[y + 1] = "\0" .. buffer.readstring(pixels, y * width, width)
	end
	const raw = table.concat(rows)

	const palette_parts = table.create(#palette)
	for i, colour in palette do
		palette_parts[i] = string.char(
			math.floor(colour / 65536) % 256,
			math.floor(colour / 256) % 256,
			colour % 256
		)
	end

	return table.concat({
		"\137PNG\r\n\26\n",
		chunk("IHDR", be32(width) .. be32(height) .. string.char(8, 3, 0, 0, 0)),
		chunk("PLTE", table.concat(palette_parts)),
		chunk("IDAT", zlib_stored(raw)),
		chunk("IEND", ""),
	})
end

return { Encode = Encode }
