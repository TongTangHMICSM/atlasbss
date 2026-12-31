const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const StateConfig = Config.State
const Stickers = require("@s/features/stickers")

const function collect_manual()
	const notify = State.Notify
	const clicked = Stickers.CollectHiddenDirect()
	if notify then
		notify(
			"Hidden Stickers",
			if clicked > 0
				then `Clicked {clicked} hidden sticker(s)`
				else "No visible hidden stickers found"
		)
	end
end

Manager.Add("hidden_stickers", function()
	const clicked = Stickers.CollectHidden()
	if clicked > 0 then
		const console = State.Console
		if console then
			console.Log(`Collecting {clicked} hidden sticker(s)`)
		end
	end
	return true
end)

const function refresh()
	Manager.Cancel("hidden_stickers", StateConfig.hidden_stickers, State.Task1, "Cancelled", true)
end

Config.OnChange("collect_hidden_stickers_now", collect_manual)
Config.OnChange("hidden_stickers", refresh)
refresh()
return nil
