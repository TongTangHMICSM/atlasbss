const State = require("@s/state")
const Hooks = require("@s/listeners/state").List

const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const WaitWhile = require("@s/services").WaitWhile
const RunService = require("@s/services").RunService
const CloseWebsocket = require("@s/integrations/websocket").Close
const CloseDashboard = require("@s/integrations/dashboard").Close

return function(screen: ScreenGui)
	State.Active = false
	State.Context.Cancelled = true
	CloseWebsocket()
	CloseDashboard()

	if RunService and RunService.Set3dRenderingEnabled then
		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)
	end

	Listeners.DisconnectAll()
	Tasks.CancelAll()

	if _G.dev then
		require("@s/movement/pathfinding/draw_route").Destroy()
	end

	const gyro = State.Gyro
	const root = State.Root

	if gyro then
		gyro:Destroy()
		State.Gyro = nil
	end

	WaitWhile(function()
		return root.AssemblyLinearVelocity.Magnitude > 0.1
	end, 2)

	for hook in Hooks do
		restorefunction(hook)
	end

	if _G.atlas == screen then
		_G.atlas = nil
	end
end
