-- Tracks Rose Bud Bramble attacks and turns them into steering hints.
-- Waves are straight sweeps: From + Dir * progress, for Dist studs at Speed.
-- We move sideways out of the sweep corridor before the front reaches us.
const Services = require("@s/services")
const Listeners = require("@s/core/listeners")
const State = require("@s/state")

const ReplicatedStorage = Services.ReplicatedStorage
const WAVE_HALF_WIDTH = 11
const WAVE_PASS_MARGIN = 5
const PULSE_RADIUS = 13
const PULSE_PUSH = 10
const EVADE_STEP = 9

const state = {
	connected = false,
	waves = {} :: { [number]: any },
	pulses = {} :: { [string]: any },
	last_hit_clock = -math.huge,
	last_hit = nil :: any,
	hit_count = 0,
}

const function on_event(data: any)
	if type(data) ~= "table" then
		return
	end
	const action = data.Action
	if action == "Start" then
		table.clear(state.waves)
		table.clear(state.pulses)
	elseif action == "Wave" then
		if typeof(data.From) == "Vector3"
			and typeof(data.Dir) == "Vector3"
			and type(data.Dist) == "number"
			and type(data.Speed) == "number"
			and type(data.Start) == "number"
			and type(data.ID) == "number"
		then
			const flat = Vector3.new(data.Dir.X, 0, data.Dir.Z)
			if flat.Magnitude >= 0.01 then
				const dir = flat.Unit
				state.waves[data.ID] = {
					from = data.From,
					dir = dir,
					across = Vector3.new(-dir.Z, 0, dir.X),
					dist = math.max(1, data.Dist),
					speed = math.max(1, data.Speed),
					start = data.Start,
				}
			end
		end
	elseif action == "WaveHit" then
		if data.UserId == Services.LocalPlayer.UserId then
			state.last_hit_clock = os.clock()
			state.hit_count += 1
			state.last_hit = {
				wave = data.Wave,
				at = data.At,
				seconds = data.Seconds,
				clock = state.last_hit_clock,
			}
		end
	elseif action == "ThornPulse" then
		if type(data.Bramble) == "number" and type(data.Start) == "number" then
			const warn = if type(data.Warn) == "number" then math.max(0, data.Warn) else 0.5
			const out = if type(data.Out) == "number" then math.max(0.01, data.Out) else 0.1
			const hold = if type(data.Hold) == "number" then math.max(0, data.Hold) else 0.2
			const back = if type(data.Back) == "number" then math.max(0.01, data.Back) else 0.1
			const travel = if type(data.Travel) == "number" then math.max(0, data.Travel) else 0.2
			state.pulses[tostring(data.Bramble)] = {
				start = data.Start,
				active_until = data.Start + warn + out + hold + back + travel + 0.2,
				warn = warn,
			}
		end
	elseif action == "End" or action == "EndShow" then
		table.clear(state.waves)
		table.clear(state.pulses)
	end
end

const function Setup()
	if state.connected then
		return
	end
	const events = ReplicatedStorage:FindFirstChild("Events")
	const remote = events and events:FindFirstChild("BrambleAnomalyEvent")
	if not remote or not remote:IsA("RemoteEvent") then
		return
	end
	const ok, connection = pcall(function()
		return remote.OnClientEvent:Connect(on_event)
	end)
	if ok and connection then
		state.connected = true
		Listeners.Add("bramble_attacks", connection)
	end
end

--- Returns a unit horizontal direction to step away from attacks right now, or nil.
--- `brambles` maps model names ("Bramble3") to their current world positions.
const function EvadeDirection(position: Vector3, brambles: { [string]: Vector3 }?): Vector3?
	const now = workspace:GetServerTimeNow()
	local push_x, push_z = 0, 0
	local strongest = 0
	local fallback_x, fallback_z = 0, 0

	for id, wave in pairs(state.waves) do
		const travel_end = wave.start + wave.dist / wave.speed
		if now > travel_end + 0.6 then
			state.waves[id] = nil
			continue
		end

		const rx, rz = position.X - wave.from.X, position.Z - wave.from.Z
		const along = rx * wave.dir.X + rz * wave.dir.Z
		const across = rx * wave.across.X + rz * wave.across.Z
		const front = math.clamp((now - wave.start) * wave.speed, 0, wave.dist)

		-- Only the part of the sweep not yet safely behind us matters.
		const ahead = along >= -WAVE_PASS_MARGIN and along <= wave.dist + WAVE_PASS_MARGIN
		const not_passed = front <= along + WAVE_PASS_MARGIN
		if ahead and not_passed and math.abs(across) < WAVE_HALF_WIDTH then
			local side = if across >= 0 then 1 else -1
			if math.abs(across) < 0.75 then
				-- Centered in the corridor: pick the side that moves toward
				-- the field center (or +Across if already centered).
				const center = workspace:FindFirstChild("FlowerZones")
				const zone = center and center:FindFirstChild("Rose Field")
				if zone and zone:IsA("BasePart") then
					const to_center_x, to_center_z = zone.Position.X - position.X, zone.Position.Z - position.Z
					if to_center_x * wave.across.X + to_center_z * wave.across.Z < 0 then
						side = -1
					end
				end
			end
			const weight = if front <= along then 1 + (along - front) / math.max(1, wave.dist) else 1.5
			push_x += wave.across.X * side * weight
			push_z += wave.across.Z * side * weight
			if strongest == 0 then
				fallback_x, fallback_z = wave.across.X * side, wave.across.Z * side
			end
			strongest += 1
		end
	end

	-- Thorn pulses around a bramble: back away radially during warning/active window.
	if brambles then
		for id, pulse in pairs(state.pulses) do
			if now > pulse.active_until then
				state.pulses[id] = nil
				continue
			end
			const at = brambles["Bramble" .. id]
			if at then
				const dx, dz = position.X - at.X, position.Z - at.Z
				const distance = math.sqrt(dx * dx + dz * dz)
				if distance < PULSE_RADIUS then
					if distance > 0.5 then
						const weight = (PULSE_RADIUS - distance) / PULSE_RADIUS + 0.35
						push_x += dx / distance * weight
						push_z += dz / distance * weight
						if strongest == 0 then
							fallback_x, fallback_z = dx / distance, dz / distance
						end
						strongest += 1
					else
						fallback_x, fallback_z = 1, 0
						push_x += 1
						strongest += 1
					end
				end
			end
		end
	end

	if strongest == 0 then
		return nil
	end
	const magnitude = math.sqrt(push_x * push_x + push_z * push_z)
	if magnitude < 0.05 then
		return Vector3.new(fallback_x, 0, fallback_z)
	end
	return Vector3.new(push_x / magnitude, 0, push_z / magnitude)
end

Setup()

return {
	Setup = Setup,
	EvadeDirection = EvadeDirection,
	EvadeStep = EVADE_STEP,
	State = state,
}
