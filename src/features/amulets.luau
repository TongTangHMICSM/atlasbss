-- Answers the window that offers a new amulet, for the amulets the player turned on.
-- Adapted from Atlas BSS Plus (AGPL-3.0-only).
const Remotes = require("@s/remotes")
const State = require("@s/state")
const Values = require("@s/core/config").Values
const Core = require("@s/features/amulets_core")
const Services = require("@s/services")
const Player = Services.LocalPlayer
const ReplicatedStorage = Services.ReplicatedStorage

local raw: any = nil

const function GetAmulets(): any?
	if raw then
		return raw
	end
	const module = ReplicatedStorage:FindFirstChild("Amulets")
	if not module or not module:IsA("ModuleScript") then
		return nil
	end
	const ok, result = pcall(require, module)
	if ok and type(result) == "table" then
		raw = result
	end
	return raw
end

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

--- Setting of every kind of amulet
const SETTINGS: { [string]: string? } = {
	Ant = "amulet_ant",
	["King Beetle"] = "amulet_kb",
	Shell = "amulet_snail",
	Cog = "amulet_cog",
	["Stick Bug"] = "amulet_stick",
}

export type AmuletOffer = {
	Type: string,
	Group: string,
	New: string,
	Old: string,
	OldType: string?,
}

const function text_of(frame: Instance, name: string): string
	const label = frame:FindFirstChild(name)
	return if label and label:IsA("TextLabel") then label.Text else ""
end

--- The amulet that is waiting for an answer
const function Offer(): AmuletOffer?
	const amulets = GetAmulets()
	const gui = Player.PlayerGui:FindFirstChild("ScreenGui")
	const popup = if gui then gui:FindFirstChild("RewardsPopUp") else nil
	if not amulets or not popup or not popup:IsA("GuiObject") or not popup.Visible then
		return nil
	end
	const frame = popup:FindFirstChild("AmuletFrame")
	const new = if frame then text_of(frame, "InfoNew") else ""
	const name = if frame then text_of(frame, "Title") else ""
	local group: string?
	if new ~= "" then
		const ok, result = pcall(with_game_identity, amulets.GetGroup, name)
		if ok and type(result) == "string" then
			group = result
		end
	end
	if not frame or not group then
		return nil
	end
	const cache = Remotes.Cache()
	const owned = if cache then (cache :: any).Amulets else nil
	const old = if owned then owned[group] else nil
	return {
		Type = name,
		Group = group,
		New = new,
		Old = text_of(frame, "InfoOld"),
		OldType = if type(old) == "table" then old.Type else nil,
	}
end

const function close()
	const gui = ReplicatedStorage:FindFirstChild("Gui")
	const module = if gui then gui:FindFirstChild("RewardsPopUp") else nil
	if not module or not module:IsA("ModuleScript") then
		return
	end
	const ok, popup = pcall(require, module)
	if ok and type(popup) == "table" and type(popup.Close) == "function" then
		pcall(with_game_identity, popup.Close)
	end
end

local asked: string?

--- Accepts or refuses the offered amulet when the settings and the comparison are clear
const function Answer()
	const offer = Offer()
	if not offer then
		asked = nil
		return
	end
	const setting = SETTINGS[offer.Group]
	if not setting then
		return
	end

	const auto, keep = Values[setting] == true, Values[`{setting}_old`] == true
	if not auto and not keep then
		return
	end

	const prefer: any = Values.amulet_prefer
	const choice = if auto
		then Core.Compare(
			offer.Type,
			offer.New,
			offer.OldType,
			offer.Old,
			if type(prefer) == "table" then prefer else nil
		)
		else "old"
	const console = State.Console
	if choice == "new" then
		const ok, err = pcall(function()
			Remotes.Event.ClientAcceptAmulet(offer.Group, offer.Type, offer.New)
		end)
		if ok then
			close()
			if console then
				console.Log("Equipped the new", offer.Type)
			end
		elseif console then
			console.Warn(`Amulets: accept failed: {tostring(err)}`)
		end
	elseif choice == "old" or keep then
		const ok, err = pcall(function()
			Remotes.Event.ClientRejectAmulet(offer.Group, offer.Type)
		end)
		if ok then
			close()
			if console then
				console.Log("Kept the old amulet instead of the new", offer.Type)
			end
		elseif console then
			console.Warn(`Amulets: reject failed: {tostring(err)}`)
		end
	elseif asked ~= offer.New then
		asked = offer.New
		const notify = State.Notify
		if notify then
			notify(
				offer.Type,
				"Better in some lines and worse in others. Choose yourself",
				{ Type = "info", Duration = 15 }
			)
		end
	end
end

return { Offer = Offer, Answer = Answer }
