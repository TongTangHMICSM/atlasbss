const Manager = require("@s/core/manager")
const State = require("@s/state")

const FarmParticle = require("@s/movement").FarmParticle
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")
const GetBuffTile = require("@s/remotes").GetBuffTile

const Items = require("@s/listeners/state").Items
const Bucket = Items.Field
const TokensIdMap = Items.TokensIdMap

const function is_hive_swapper(info: any): boolean
	if type(info) ~= "table" or type(info.ItemName) ~= "string" then
		return false
	end
	const lower = string.lower(info.ItemName)
	return string.find(lower, "swap", 1, true) ~= nil
		and (string.find(lower, "hive", 1, true) ~= nil or string.find(lower, "slot", 1, true) ~= nil)
end

Manager.Add("prio_token", function(context)
	const field_name = State.FieldName
	const field = if field_name then Bucket[field_name] else nil

	if not field then
		return false
	end

	const root = State.Root
	const start_pos = root.Position

	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	local id_bucket
	local id, nearest, nearestd

	const bucket_sticker = field.Sticker
	for i, pos in bucket_sticker do
		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		const token = TokensIdMap[i]
		if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
			continue
		end

		id_bucket = bucket_sticker
		id = i
		nearest = pos
		nearestd = distance
	end

	const loot_only = context.LootOnly
	const bucket_prio = field.PriorityToken
	const bucket_items = field.ItemToken

	for i, pos in bucket_prio do
		if loot_only and not bucket_items[i] then
			continue
		end

		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		const token = TokensIdMap[i]
		if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
			continue
		end

		id_bucket = bucket_prio
		id = i
		nearest = pos
		nearestd = distance
	end

	if not context.IgnorePrioBuff then
		const bucket_buff = field.BuffToken
		local nearest_time, buff_dist

		const server_time = workspace:GetServerTimeNow()
		const prio_dist = nearestd

		for i, data in bucket_buff do
			const pos = data.Pos
			if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
				continue
			end

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if prio_dist and distance >= prio_dist then
				continue
			end

			const tile = GetBuffTile(data.Name)
			const time_left = if tile then (tile.TimerDur - (server_time - tile.TimerStart)) else 0
			const time_left_p = if tile then (time_left / tile.TimerDur) else 0

			if
				time_left > 4
				or nearest_time and time_left_p > nearest_time
				or nearest_time and time_left_p == nearest_time and buff_dist and distance >= buff_dist
				or not CheckRange(pos, context.Origin, context.Range)
				or context.Avoid and Hit(context.Avoid, start_pos, pos)
			then
				continue
			end

			const token = TokensIdMap[i]
			if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
				continue
			end

			nearest_time = time_left_p
			buff_dist = distance

			id_bucket = bucket_buff
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	if context.PrioritizeSwapper and context.LootOnly then
		-- Anomaly reward drops can include a Hive/Slot Swapper item token.
		-- Always prefer it over stickers/buff/ordinary loot in this field.
		const bucket_swapper = field.ItemToken
		local swapper_dist = math.huge
		for i, pos in bucket_swapper do
			const info = TokensIdMap[i]
			if is_hive_swapper(info) then
				if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
					continue
				end
				const dx, dz = pos.X - start_pos.X, pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz
				if
					distance >= swapper_dist
					or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
					or context.Avoid and Hit(context.Avoid, start_pos, pos)
				then
					continue
				end
				const token = TokensIdMap[i]
				if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
					continue
				end
				swapper_dist = distance
				id_bucket = bucket_swapper
				id = i
				nearest = pos
				nearestd = distance
			end
		end
	end

	return if nearest and id then FarmParticle(nearest, 4, id_bucket, id, true) else true
end, { "IgnorePrio" })

Manager.EnabledTasks.prio_token = true
return nil
