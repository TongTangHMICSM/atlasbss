const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Bosses = require("@s/features/bosses")

Manager.Add("bosses", function(context)
	return Bosses.Run(context)
end)

const BOSS_KEYS = {
	"crab",
	"tunnel_bear",
	"king_beetle",
	"commando",
	"mondo",
	"vicious",
	"windy",
	"snail",
}

const function refresh()
	Manager.Cancel("bosses", Bosses.AnyEnabled(), State.Task1, "Cancelled", true)
end

for _, key in BOSS_KEYS do
	Config.OnChange(key, refresh)
end

refresh()
require("@s/features/boss_timers")
return nil
