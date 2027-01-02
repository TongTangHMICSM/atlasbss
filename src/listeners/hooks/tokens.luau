const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const FindField = require("@s/movement/field").Find
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const AbilityTokens = require("@s/utils/constants/priority/duped")
const PriorityTokens = require("@s/utils/constants/priority/tokens")

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items
const MobLoot = require("@s/features/mob_loot")

const Fields = Items.Field
const TokensIdMap = Items.TokensIdMap
const TaskPrioTokens = Items.TaskPrioTokens

const token_names: { [string]: string? } = {}
const ability_names: { [string]: boolean? } = {}
for _, token in AbilityTokens do
	ability_names[token.Name] = true
end
for _, token in PriorityTokens.Ability do
	ability_names[token.Name] = true
end
for _, list in { AbilityTokens, PriorityTokens.Ability, PriorityTokens.Loot, PriorityTokens.Treats } do
	for _, token in list do
		token_names[`rbxassetid://{token.Icon}`] = token.Name
		token_names[`http://www.roblox.com/asset/?id={token.Icon}`] = token.Name
	end
end

const icon_to_morph: { [string]: boolean? } = {}
for _, icon in BearMorphIcons do
	icon_to_morph[icon] = true
end

const item_icons: { [string]: boolean? } = {}
const item_names: { [string]: string } = {}
const ReplicatedStorage = require("@s/services").ReplicatedStorage

const function add_item_icons(container: Instance?)
	if not container then
		return
	end
	for _, icon in container:GetDescendants() do
		local texture: string? = nil
		if icon:IsA("Decal") then
			texture = icon.Texture
		elseif icon:IsA("ImageLabel") then
			texture = icon.Image
		end
		if texture then
			item_icons[texture] = true
			local item_name = string.gsub(icon.Name, "Icon$", "")
			if item_name == "" and icon.Parent then
				item_name = icon.Parent.Name
			end
			if item_name ~= "" then
				item_names[texture] = item_name
			end
		end
	end
end

add_item_icons(ReplicatedStorage.EggTypes)

-- Beequip drops and event collectibles use their own icon folders, not EggTypes.
const beequips = ReplicatedStorage:FindFirstChild("Beequips")
const beequip_types = beequips and beequips:FindFirstChild("BeequipTypes")
add_item_icons(beequip_types and beequip_types:FindFirstChild("Icons"))
add_item_icons(ReplicatedStorage:FindFirstChild("Collectibles"))

const buff_tokens: { read [string]: string? } = {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const HONEY = "rbxassetid://1472135114"
const TREAT = "rbxassetid://2028574353"
const TOKEN_LINK = "rbxassetid://1629547638"

const Events = require("@s/remotes").Events
const func = getconnections(Events.CollectibleEvent.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const function on_event(name: string, t: unknown): ...unknown
	if name == "Spawn" then
		const data = t :: Types.TokenSpawnData
		const dur, pos, id, icon = data.Dur, data.Pos, data.ID, data.Icon
		const rainbow = data.Rainbow

		if not dur or not pos or not id or not icon then
			return original(name, data)
		end

		const field = FindField(pos) or "None"
		const field_bucket = Fields[field]

		if field_bucket then
			local bucket1: { [number]: any } = field_bucket.Token
			local bucket2: { [number]: any }?
			local value: any = pos

			if icon == HONEY or icon == TREAT then
				bucket1 = field_bucket.TreatToken
			elseif icon == TOKEN_LINK then
				bucket1 = field_bucket.TokenLink
			elseif rainbow then
				bucket1 = field_bucket.PriorityToken
				bucket2 = field_bucket.Sticker
			elseif icon_to_morph[icon] then
				bucket1 = field_bucket.PriorityToken
			else
				const buff_name = buff_tokens[icon]
				local token_name = token_names[icon]

				if token_name and (StateConfig.priority_tokens[token_name] or TaskPrioTokens[token_name]) then
					bucket1 = field_bucket.PriorityToken
				elseif buff_name then
					bucket1 = field_bucket.BuffToken
					value = { Pos = pos, Name = buff_name }
				end

				if item_icons[icon] then
					bucket2 = field_bucket.ItemToken
				end
			end

			bucket1[id] = value
			if bucket2 then
				bucket2[id] = pos
			end

			const token_info = {
				End = os.clock() + dur,
				Bucket1 = bucket1,
				Bucket2 = bucket2,
				ItemName = item_names[icon],
				TokenName = token_names[icon],
				Icon = icon,
				IsAbilityToken = token_names[icon] ~= nil and ability_names[token_names[icon] :: string] == true,
			}
			TokensIdMap[id] = token_info
			MobLoot.OnTokenSpawn(id, pos, token_info)
		end

		if not StateConfig.hide_tokens or StateConfig.hide_honey_tokens and icon ~= HONEY then
			return original(name, data)
		end
	elseif name == "Collect" then
		const data = t :: Types.TokenCollectData
		const id = data.ID
		const token = TokensIdMap[id]

		if token then
			TokensIdMap[id] = nil
			token.Bucket1[id] = nil

			const bucket2 = token.Bucket2
			if bucket2 then
				bucket2[id] = nil
			end
		end
	end

	if name ~= "Spawn" then
		return original(name, t)
	end
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end
return nil
