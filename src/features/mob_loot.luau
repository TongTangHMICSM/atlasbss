const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items

export type LootTarget = {
	Id: number,
	Position: Vector3,
	Bucket: { [number]: any },
	Field: string,
	Name: string,
	End: number,
	Direct: boolean,
}

type DeathSite = {
	Position: Vector3,
	At: number,
}

type PendingToken = {
	Position: Vector3,
	At: number,
}

const Tokens = Items.TokensIdMap
const Fields = Items.Field

const death_sites: { DeathSite } = {}
const pending: { [number]: PendingToken } = {}
const marked: { [number]: boolean? } = {}
const handled: { [number]: boolean? } = {}
const failed_until: { [number]: number? } = {}
const last_positions: { [Instance]: Vector3? } = setmetatable({}, { __mode = "k" }) :: any

const DEATH_WINDOW = 2
const PENDING_WINDOW = 2.5
const DEATH_RADIUS = 45
const DIRECT_RANGE = 60
const EXPIRY_MARGIN = 0.5

const function Enabled(): boolean
	return StateConfig.mob_loot_enabled == true
end

const function model_position(instance: Instance): Vector3?
	if not instance:IsA("Model") then
		return nil
	end

	for _, name in { "HumanoidRootPart", "PrimaryPart", "Torso", "UpperTorso" } do
		const part = instance:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			return part.Position
		end
	end

	return nil
end

const function is_item(info: any): boolean
	if type(info) ~= "table" or type(info.ItemName) ~= "string" then
		return false
	end

	-- Honey and treats are normally ambient flower tokens, not valuable item loot.
	return info.ItemName ~= "Honey" and info.ItemName ~= "Treat"
end

const function prune(now: number)
	for index = #death_sites, 1, -1 do
		if now - death_sites[index].At > DEATH_WINDOW then
			table.remove(death_sites, index)
		end
	end

	for id, data in pending do
		if now - data.At > PENDING_WINDOW then
			pending[id] = nil
		end
	end

	for id in handled do
		if Tokens[id] == nil then
			handled[id] = nil
		end
	end

	for id in marked do
		if Tokens[id] == nil then
			marked[id] = nil
		end
	end

	for id, until_time in failed_until do
		if Tokens[id] == nil or until_time <= now then
			failed_until[id] = nil
		end
	end
end

const function near_death(position: Vector3, now: number): boolean
	for _, site in death_sites do
		if now - site.At <= DEATH_WINDOW and (position - site.Position).Magnitude <= DEATH_RADIUS then
			return true
		end
	end

	return false
end

const function loot_like(info: any, position: Vector3): boolean
	if info.IsAbilityToken then
		return false
	end

	const field = Field.Find(position) or "None"
	const field_bucket = Fields[field]
	if not field_bucket then
		return false
	end

	-- Ability buffs and Token Links are created by combat/events, not dropped by the mob itself.
	return info.Bucket1 ~= field_bucket.BuffToken and info.Bucket1 ~= field_bucket.TokenLink
end

--- Remember where a live monster is in case its children are already gone when it is removed.
const function Track(instance: Instance)
	const position = model_position(instance)
	if position then
		last_positions[instance] = position
	end
end

--- A recent token can arrive just before the monster removal event is observed.
const function OnTokenSpawn(id: number, position: Vector3, info: any)
	const now = os.clock()
	prune(now)
	if not loot_like(info, position) then
		return
	end

	if near_death(position, now) then
		marked[id] = true
	else
		pending[id] = { Position = position, At = now }
	end
end

--- Record a kill/disappearance site and match tokens that arrived immediately before it.
const function OnRemoved(instance: Instance)
	if not instance:IsA("Model") then
		return
	end

	const position = model_position(instance) or last_positions[instance]
	last_positions[instance] = nil
	if not position then
		return
	end

	const now = os.clock()
	prune(now)
	table.insert(death_sites, { Position = position, At = now })

	for id, data in pending do
		if now - data.At <= PENDING_WINDOW and (data.Position - position).Magnitude <= DEATH_RADIUS then
			marked[id] = true
			pending[id] = nil
		end
	end
end

const function locate(info: any, id: number): (Vector3?, { [number]: any }?)
	const bucket2 = info.Bucket2
	if bucket2 then
		const value = bucket2[id]
		if typeof(value) == "Vector3" then
			return value, bucket2
		end
	end

	const bucket1 = info.Bucket1
	if bucket1 then
		const value = bucket1[id]
		if typeof(value) == "Vector3" then
			return value, bucket1
		elseif type(value) == "table" and typeof(value.Pos) == "Vector3" then
			return value.Pos, bucket1
		end
	end

	return nil, nil
end

const function loot_name(info: any, is_sticker: boolean): string
	if type(info.ItemName) == "string" then
		return info.ItemName
	elseif type(info.TokenName) == "string" then
		return info.TokenName
	elseif is_sticker then
		return "Sticker"
	end

	return "mob drop"
end

const function value(info: any, is_sticker: boolean): number
	if is_sticker then
		return 4
	end

	const name = if type(info.ItemName) == "string" then string.lower(info.ItemName) else ""
	if string.find(name, "swap", 1, true) or string.find(name, "egg", 1, true) then
		return 4
	elseif name == "turpentine" or name == "star treat" or string.find(name, "caustic", 1, true) then
		return 3
	elseif is_item(info) then
		return 2
	end

	return 1
end

--- Choose the reachable loot token with the least slack before it expires.
const function FindTarget(start: Vector3, speed: number, now: number): LootTarget?
	if not Enabled() then
		return nil
	end

	prune(now)
	const physical_field = Field.Find(start)
	const move_speed = math.max(tonumber(speed) or 16, 16)

	local best: LootTarget?
	local best_slack = math.huge
	local best_value = 0
	local best_distance = math.huge

	for id, info in Tokens do
		if handled[id] or failed_until[id] then
			continue
		end

		const position, bucket = locate(info, id)
		if not position or not bucket then
			continue
		end

		const field = Field.Find(position) or "None"
		const field_bucket = Fields[field]
		const sticker = field_bucket ~= nil and field_bucket.Sticker[id] ~= nil
		if not marked[id] then
			continue
		end

		const remaining = info.End - now
		const dx, dz = position.X - start.X, position.Z - start.Z
		const direct = field == physical_field and dx * dx + dz * dz <= DIRECT_RANGE * DIRECT_RANGE
		const distance = (position - start).Magnitude

		local eta: number
		if direct then
			eta = distance / move_speed
		else
			-- Paths between fields are longer than a straight line; be conservative.
			eta = distance * 2.2 / move_speed + 2
		end

		if remaining <= eta + EXPIRY_MARGIN then
			continue
		end

		const slack = remaining - eta
		const rank = value(info, sticker)
		if
			slack < best_slack - 0.05
			or math.abs(slack - best_slack) <= 0.05
				and (rank > best_value or rank == best_value and distance < best_distance)
		then
			best_slack = slack
			best_value = rank
			best_distance = distance
			best = {
				Id = id,
				Position = position,
				Bucket = bucket,
				Field = field,
				Name = loot_name(info, sticker),
				End = info.End,
				Direct = direct,
			}
		end
	end

	return best
end

const function MarkHandled(id: number)
	handled[id] = true
	marked[id] = nil
	pending[id] = nil
	failed_until[id] = nil
end

const function MarkFailed(id: number, until_time: number)
	failed_until[id] = until_time
end

return {
	Enabled = Enabled,
	Track = Track,
	OnTokenSpawn = OnTokenSpawn,
	OnRemoved = OnRemoved,
	FindTarget = FindTarget,
	MarkHandled = MarkHandled,
	MarkFailed = MarkFailed,
}
