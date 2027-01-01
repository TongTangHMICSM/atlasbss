-- Mythic Meteor Shower farming support.
--
-- Catching a meteor leaves a Token Link that collects all linked meteor loot
-- for the player. Some extremely rare drops are unlinkable and still have to
-- be picked up physically, so a short post-impact loot window prioritises:
--   1. Token Link tokens in the meteor field
--   2. the rare meteor item tokens below
--   3. sticker-bucket tokens (including the date-dependent Star Sign sticker)
const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")

export type MeteorTarget = {
	Field: string,
	Position: Vector3,
	Impact: number,
	Radius: number,
	Reachable: boolean,
	Data: any,
}

export type MeteorLoot = {
	Id: number,
	Bucket: Types.TokenBucket,
	Position: Vector3,
	Kind: "TokenLink" | "RareItem" | "RareSticker",
	ItemName: string?,
}

type LootWindow = {
	Field: string,
	Position: Vector3,
	Until: number,
}

-- TokenLink / rare loot can arrive a few seconds after the impact as the game
-- processes the catch. Keep the window long enough to finish the post-catch
-- TokenLink and any unlinkable physical drops.
const LOOT_SECONDS = 22
const loot_windows: { LootWindow } = {}

-- Canonical ReplicatedStorage.EggTypes icon names, plus display-name aliases.
const RARE_ITEMS: { [string]: boolean } = {}
for _, name in {
	"Glitter",
	"StarJelly",
	"PurplePotion",
	"AtomicTreat",
	"Diamond",
	"DiamondEgg",
	"GiftedDiamond",
	"GiftedDiamondEgg",
	"Mythic",
	"MythicEgg",
	"SuperSmoothie",
	"StarTreat",
	"Star",
	"StarEgg",
} do
	RARE_ITEMS[string.lower(name)] = true
end

const function item_key(name: any): string?
	if type(name) ~= "string" then
		return nil
	end
	return string.gsub(string.lower(name), "[%s_%-]", "")
end

const function is_rare_item(info: any): boolean
	if type(info) ~= "table" then
		return false
	end
	for _, name in { info.ItemName, info.TokenName } do
		const key = item_key(name)
		if key and RARE_ITEMS[key] then
			return true
		end
	end
	return false
end

const function token_position(info: any, id: number): (Vector3?, Types.TokenBucket?)
	if type(info) ~= "table" then
		return nil, nil
	end
	for _, bucket in { info.Bucket1, info.Bucket2 } do
		const value = if bucket then bucket[id] else nil
		if typeof(value) == "Vector3" then
			return value, bucket
		end
	end
	return nil, nil
end

const function prune(now: number)
	for index = #loot_windows, 1, -1 do
		if loot_windows[index].Until <= now then
			table.remove(loot_windows, index)
		end
	end
end

--- Drop windows are opened after a catch attempt completes. Even a late or
--- missed meteor is harmless here: an empty window simply expires.
const function OnCatchFinished(field: string, position: Vector3, radius: number?)
	const now = os.clock()
	prune(now)
	for _, window in loot_windows do
		if window.Field == field and (window.Position - position).Magnitude <= math.max(8, radius or 0) then
			window.Until = math.max(window.Until, now + LOOT_SECONDS)
			return
		end
	end
	table.insert(loot_windows, {
		Field = field,
		Position = position,
		Until = now + LOOT_SECONDS,
	})
end

--- Whether this field currently has meteor loot being awaited or collected.
const function LootActive(field: string, now: number?): boolean
	const time = now or os.clock()
	prune(time)
	for _, window in loot_windows do
		if window.Field == field then
			return true
		end
	end
	return false
end

--- Picks the next meteor shower to travel to or catch.
--- While the current field still has an incoming meteor, stay there. When it
--- does not, switch to the field of the next incoming meteor. If already in
--- that field, only return meteors reachable before impact.
const function NextMeteor(
	current_field: string?,
	root_position: Vector3,
	walk_speed: number,
	now: number
): MeteorTarget?
	const fields: { [string]: { count: number, earliest: number } } = {}
	local current_target: MeteorTarget? = nil

	for pos, data in Items.Meteor do
		const impact = data and data.Impact
		if not impact or impact <= now + 0.1 then
			continue
		end
		const field = Field.Find(pos)
		if not field then
			continue
		end
		const info = fields[field]
		if not info then
			fields[field] = { count = 1, earliest = impact }
		else
			info.count += 1
			info.earliest = math.min(info.earliest, impact)
		end
		if field == current_field then
			const radius = math.clamp(tonumber(data.Radius) or 4, 1.5, 12)
			if
				walk_speed > 0
				and
					now
						+ math.sqrt(
							(pos.X - root_position.X) ^ 2 + (pos.Z - root_position.Z) ^ 2
						) / walk_speed
					<= impact - 0.15
			then
				if not current_target or impact < current_target.Impact then
					current_target = {
						Field = field,
						Position = pos,
						Impact = impact,
						Radius = radius,
						Reachable = true,
						Data = data,
					}
				end
			end
		end
	end

	if current_target then
		return current_target
	end

	local next_field: string? = nil
	local next_earliest = math.huge
	for field, info in fields do
		if info.earliest < next_earliest then
			next_field, next_earliest = field, info.earliest
		end
	end
	if not next_field then
		return nil
	end
	-- Away from the shower field: go there even if the first meteor will land
	-- during travel. The event sends further meteors while the shower runs.
	for pos, data in Items.Meteor do
		const impact = data and data.Impact
		if impact and impact > now + 0.1 and Field.Find(pos) == next_field then
			return {
				Field = next_field,
				Position = pos,
				Impact = impact,
				Radius = math.clamp(tonumber(data.Radius) or 4, 1.5, 12),
				Reachable = false,
				Data = data,
			}
		end
	end
	return nil
end

--- Nearest high-value meteor loot in an active loot window. Token Links come
--- first because they vacuum all normal meteor loot; rare unlinkable tokens
--- are collected physically afterwards.
const function NearestLoot(from: Vector3, now: number?, only_field: string?): MeteorLoot?
	const time = now or os.clock()
	prune(time)
	if #loot_windows == 0 then
		return nil
	end

	local best: MeteorLoot? = nil
	local best_rank = 0
	local best_distance = math.huge
	for id, info in Items.TokensIdMap do
		if id ~= nil and type(info) == "table" then
			const position, bucket = token_position(info, id)
			if position and bucket then
				const field = Field.Find(position)
				const active = field and LootActive(field, time)
				if field and active and (only_field == nil or field == only_field) then
					const field_bucket = Items.Field[field]
					local kind: "TokenLink" | "RareItem" | "RareSticker" | nil = nil
					if info.Bucket1 == field_bucket.TokenLink or bucket == field_bucket.TokenLink then
						kind = "TokenLink"
					elseif field_bucket and (bucket == field_bucket.Sticker or info.Bucket2 == field_bucket.Sticker) then
						-- Rainbow sticker tokens cover the listed meteor stickers
						-- and whichever Star Sign sticker is active for today's date.
						kind = "RareSticker"
					elseif is_rare_item(info) then
						kind = "RareItem"
					end
					if kind then
						const rank = if kind == "TokenLink" then 3 elseif kind == "RareItem" then 2 else 1
						const distance = (position - from).Magnitude
						if rank > best_rank or rank == best_rank and distance < best_distance then
							best = {
								Id = id,
								Bucket = bucket,
								Position = position,
								Kind = kind,
								ItemName = info.ItemName or info.TokenName,
							}
							best_rank, best_distance = rank, distance
						end
					end
				end
			end
		end
	end
	return best
end

const function Active(): boolean
	return StateConfig.meteor_showers == true
end

return {
	Active = Active,
	OnCatchFinished = OnCatchFinished,
	LootActive = LootActive,
	NextMeteor = NextMeteor,
	NearestLoot = NearestLoot,
	IsRareItem = is_rare_item,
	RareItems = RARE_ITEMS,
}
