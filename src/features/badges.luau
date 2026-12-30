-- Reads and claims badges. Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Remotes = require("@s/remotes")
const ReplicatedStorage = require("@s/services").ReplicatedStorage
const Core = require("@s/features/badges_core")

local raw: any = nil
const module = ReplicatedStorage:FindFirstChild("Badges")
if module and module:IsA("ModuleScript") then
	const ok, result = pcall(require, module)
	if ok and type(result) == "table" then
		raw = result
	end
end

type SetData = {
	Set: { Task: { Zone: string? }? }?,
	LastTier: number?,
	NextTier: number?,
	CurrentAmount: number?,
	GoalAmount: number?,
	Collectible: boolean?,
}

const function with_game_identity(fn: (...any) -> ...any, ...: any): ...any
	const previous = getthreadidentity()
	setthreadidentity(2)
	const results = table.pack(pcall(fn, ...))
	setthreadidentity(previous)
	if not results[1] then
		error(results[2], 0)
	end
	return table.unpack(results, 2, results.n)
end

const function each(visit: (name: string, data: SetData) -> ())
	if not raw or type(raw.GetSets) ~= "function" then
		return
	end
	const cache = Remotes.Cache()
	const ok_sets, sets = pcall(with_game_identity, raw.GetSets)
	if not ok_sets or not sets then
		return
	end
	for name in sets do
		const ok, data = pcall(
			Remotes.SecureCall,
			raw.GetSetData,
			ReplicatedStorage.ClientStatTools,
			name,
			cache
		)
		if ok and type(data) == "table" then
			visit(name, data :: any)
		end
	end
end

-- Badges that can be claimed now.
const function Ready(): { string }
	const names = {}
	each(function(name, data)
		if data.Collectible then
			table.insert(names, name)
		end
	end)
	table.sort(names)
	return names
end

const function Claim(name: string)
	Remotes.Event.BadgeEvent("Collect", name)
end

-- Badges for collecting pollen in one field that are not finished.
const function InFields(allowed: (field: string) -> boolean): { Core.BadgeState }
	const list: { Core.BadgeState } = {}
	each(function(name, data)
		const info = if data.Set then data.Set.Task else nil
		const field = if info then info.Zone else nil
		if field and data.NextTier and data.GoalAmount and allowed(field) then
			table.insert(list, {
				Name = name,
				Field = field,
				Tier = data.LastTier or 0,
				Current = data.CurrentAmount or 0,
				Goal = data.GoalAmount,
			})
		end
	end)
	return list
end

return {
	Available = raw ~= nil,
	Ready = Ready,
	Claim = Claim,
	InFields = InFields,
}
