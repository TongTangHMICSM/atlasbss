const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const StateConfig = require("@s/core/config").State
const RunService = require("@s/services").RunService

const Quests = require("@s/features/quests")
const Puffshrooms = require("@s/features/puffshrooms")

const SetField = require("@s/movement/field").Set
const Farm = require("@s/tasks").Farm
const FarmParticle = require("@s/movement").FarmParticle

const Items = require("@s/listeners/state").Items
const Bucket = Items.Puffshroom
const Spores = Items.PuffshroomSpore
const TokensIdMap = Items.TokensIdMap

const PUFF_LOOT_RADIUS = 38
const LOOT_INITIAL_WAIT = 4
const LOOT_QUIET = 2
const LOOT_MAX_SECONDS = 24

const function get_distance(pos: Vector3): number
	const start_pos = State.Root.Position
	const dx = pos.X - start_pos.X
	const dz = pos.Z - start_pos.Z
	return dx * dx + dz * dz
end

const function get_best_puff(): (Instance?, Types.Puffshroom?)
	local id
	local best

	for instance, data in Bucket do
		if Puffshrooms.IsAllowed(data) and (not best or Puffshrooms.IsBetter(data, best)) then
			id = instance
			best = data
		end
	end

	return id, best
end

const function get_spore_field(): string?
	local field: string?
	local nearestd: number?

	for pos, data in Spores do
		const distance = get_distance(pos)

		if (not nearestd or distance < nearestd) and Puffshrooms.IsFieldAllowed(data.Field) then
			field = data.Field
			nearestd = distance
		end
	end

	return field
end

type LootTarget = { Id: number, Bucket: any, Position: Vector3 }

const function token_location(info: any, id: number): (Vector3?, any?)
	if type(info) ~= "table" then
		return nil, nil
	end
	for _, bucket in { info.Bucket1, info.Bucket2 } do
		const value = if bucket then bucket[id] else nil
		if typeof(value) == "Vector3" then
			return value, bucket
		elseif type(value) == "table" and typeof(value.Pos) == "Vector3" then
			return value.Pos, bucket
		end
	end
	return nil, nil
end

const function nearest_puff_loot(
	origin: Vector3,
	field: string,
	claimed: { [number]: boolean }
): LootTarget?
	const root = State.Root
	const speed = math.max(1, State.Humanoid.WalkSpeed)
	const now = os.clock()
	local best: LootTarget? = nil
	local best_distance = math.huge

	for id, info in TokensIdMap do
		if id ~= nil and not claimed[id] and type(info) == "table" and info.End > now + 0.25 then
			const position, bucket = token_location(info, id)
			if position and bucket and (position - origin).Magnitude <= PUFF_LOOT_RADIUS then
				const dx, dz = position.X - root.Position.X, position.Z - root.Position.Z
				const distance = dx * dx + dz * dz
				-- Skip tokens that will expire before we can reach them.
				if info.End - now - 0.3 >= math.sqrt(distance) / speed and distance < best_distance then
					best = { Id = id, Bucket = bucket, Position = position }
					best_distance = distance
				end
			end
		end
	end
	return best
end

-- The puff drops several token categories (berries/items in ItemToken, wax
-- and buffs in BuffToken, toys in TreatToken, ordinary tokens/money, sticker
-- tokens, and TokenLinks). Collect every live token around the popped puff
-- directly and nearest-first instead of running a broad farm loop for four
-- seconds and hoping the generic tasks happen to finish the loot.
const function collect_loot(data: Types.Puffshroom)
	const origin = data.Pos
	const field = data.Field
	const started = os.clock()
	local last_seen: number? = nil
	const claimed: { [number]: boolean } = {}

	while not Context.Cancelled and os.clock() - started < LOOT_MAX_SECONDS do
		const target = nearest_puff_loot(origin, field, claimed)
		if target then
			const collected = FarmParticle(target.Position, 4, target.Bucket, target.Id, true)
			if collected then
				claimed[target.Id] = true
				last_seen = os.clock()
			else
				-- Unreachable token: do not retry it forever while other drops exist.
				claimed[target.Id] = true
				if Context.Cancelled then
					break
				end
			end
		else
			const now = os.clock()
			if last_seen then
				if now - last_seen >= LOOT_QUIET then
					break
				end
			elseif now - started >= LOOT_INITIAL_WAIT then
				break
			end
			RunService.Heartbeat:Wait()
		end
	end
end

const function farm_puff(instance: Instance, data: Types.Puffshroom)
	const console = assert(State.Console)
	console.Status(nil, `Farming lvl {data.Level} {string.lower(data.RarityName)} puffshroom in {data.Field}`)
	SetField(data.Field, true)

	const options: Types.Context = {
		OneSprinkler = data.Pos,
		Origin = data.Pos,
		Range = 25,
	}

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm(options)
	end

	if Context.Cancelled then
		return
	end

	Items.PuffshroomLooting = true
	collect_loot(data)
	Items.PuffshroomLooting = nil
end

Manager.Add("puffshrooms", function()
	if not next(Bucket) and not next(Spores) then
		Manager.EnabledTasks.puffshrooms = nil
		return true
	end

	if StateConfig.quest_enabled and StateConfig.quest_puffs then
		Quests.Refresh()
	end

	local current = Items.PuffshroomCurrent
	local data = if current then Bucket[current] else nil

	if not data then
		current, data = get_best_puff()
		Items.PuffshroomCurrent = current
	end

	if current and data then
		farm_puff(current, data)
		return false
	end

	--wait for the puff to spawn
	const field = get_spore_field()

	if field then
		SetField(field, true)
		return "farm"
	end

	return true
end)
return nil
