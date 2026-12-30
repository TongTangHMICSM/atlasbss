const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Bosses = require("@s/features/bosses")

Manager.Add("commando_boss", function(context)
	return Bosses.Run(context)
end)

const function refresh()
	Manager.Cancel("commando_boss", Bosses.AnyEnabled(), State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("commando", refresh)
return nil
