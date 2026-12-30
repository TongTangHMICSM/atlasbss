const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")

const Anomalies = require("@s/features/anomalies")
require("@s/features/anomalies_status")

Manager.Add("anomalies", function(context)
	return Anomalies.Run(context)
end)

const function refresh()
	Manager.Cancel("anomalies", Config.State.anomalies_enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("anomalies_enabled", refresh)
return nil
