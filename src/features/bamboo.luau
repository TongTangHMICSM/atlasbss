-- Detects when a Bamboo anomaly no longer has a reward token worth playing for.
const Services = require("@s/services")
const Listeners = require("@s/core/listeners")

const ReplicatedStorage = Services.ReplicatedStorage
const state = {
	connected = false,
	active = false,
	started = 0,
	token_up = nil :: boolean?,
	status = nil :: string?,
	seen_token = false,
	last_seen = 0,
	claimed = false,
	round_claimed = false,
	end_time = nil :: number?,
	duration = nil :: number?,
	round_id = 0,
}

const function HasToken(): boolean
	const particles = workspace:FindFirstChild("Particles")
	return (particles ~= nil and particles:FindFirstChild("BambooMinigameToken") ~= nil)
		or workspace:FindFirstChild("BambooMinigameToken") ~= nil
end

const function on_event(data: any)
	if type(data) ~= "table" then
		return
	end
	const action = data.Action
	const now = os.clock()

	if action == "Start" then
		state.active = true
		state.started = now
		state.round_id += 1
		if type(data.EndTime) == "number" then
			state.end_time = data.EndTime
		elseif type(data.Duration) == "number" then
			state.end_time = workspace:GetServerTimeNow() + data.Duration
		elseif type(data.TimeLeft) == "number" then
			state.end_time = workspace:GetServerTimeNow() + data.TimeLeft
		else
			state.end_time = nil
		end
		state.duration = if type(data.Duration) == "number" then data.Duration else nil
		state.token_up = if type(data.TokenUp) == "boolean" then data.TokenUp else nil
		state.status = if type(data.Status) == "string" then data.Status else "Locked"
		state.seen_token = HasToken()
		state.last_seen = if state.seen_token then now else 0
		state.claimed = state.status == "Claimed"
		state.round_claimed = state.claimed
	elseif action == "State" then
		if type(data.TokenUp) == "boolean" then
			state.token_up = data.TokenUp
		end
		if type(data.Status) == "string" then
			state.status = data.Status
		end
		if data.Status == "Claimed" then
			state.claimed = true
			state.round_claimed = true
		end
	elseif action == "End" then
		state.active = false
		state.started = 0
		state.end_time = nil
		state.duration = nil
		state.token_up = nil
		state.status = nil
		state.seen_token = false
		state.last_seen = 0
		state.claimed = false
	end
end

const function Setup()
	if state.connected then
		return
	end
	const events = ReplicatedStorage:FindFirstChild("Events")
	const remote = events and events:FindFirstChild("BambooMinigameEvent")
	if not remote or not remote:IsA("RemoteEvent") then
		return
	end
	const ok, connection = pcall(function()
		return remote.OnClientEvent:Connect(on_event)
	end)
	if ok and connection then
		state.connected = true
		Listeners.Add("bamboo_tokens", connection)
	end
end

--- True once the run is known to have no unclaimed reward token.
const function TokenLimitReached(): boolean
	if not state.active then
		return false
	end
	const now = os.clock()
	if HasToken() then
		state.seen_token = true
		state.last_seen = now
		return false
	end
	if state.claimed or state.status == "Claimed" then
		return true
	end
	--- A raised token that vanished was claimed.
	if state.seen_token and now - state.last_seen >= 1.2 then
		return true
	end
	--- The game said no token was raised at the start of this run.
	if state.token_up == false and now - state.started >= 3 then
		return true
	end
	return false
end

--- True once the server has unlocked the reward token for this round.
const function IsUnlocked(): boolean
	return state.active and not state.claimed and state.status == "Unlocked"
end

--- True if the server reported Claimed during the current/last round.
--- Persists across End until the next round Start.
const function WasClaimed(): boolean
	return state.round_claimed == true
end

--- Monotonic id incremented on every BambooMinigameEvent Start.
const function RoundId(): number
	return state.round_id
end

--- Seconds left in the current minigame round, or nil before Start/EndTime.
const function TimeLeft(): number?
	if not state.active or type(state.end_time) ~= "number" then
		return nil
	end
	return math.max(0, state.end_time - workspace:GetServerTimeNow())
end

Setup()

return {
	Setup = Setup,
	TokenLimitReached = TokenLimitReached,
	HasToken = HasToken,
	IsUnlocked = IsUnlocked,
	WasClaimed = WasClaimed,
	RoundId = RoundId,
	TimeLeft = TimeLeft,
}
