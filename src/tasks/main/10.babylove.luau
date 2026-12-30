-- Waits for Baby Love only for King Beetle and Tunnel Bear, farming their entrance fields
-- to trigger Baby Bee while waiting. Outside a boss fight, farms white/neutral fields during the buff.
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items

const BUFF = "Baby Love"
const DURATION = 30

const function white_field(): string?
	const current = StateConfig.field
	const fields = Field.ListWhite()
	for _, name in fields do
		if name == current and Field.FieldNames[name] then
			return name
		end
	end
	for _, name in fields do
		if Field.FieldNames[name] then
			return name
		end
	end
	return nil
end

const function remaining(): number?
	const start = Remotes.GetBuffInfo(BUFF)
	if type(start) ~= "number" then
		return nil
	end
	const left = DURATION - (workspace:GetServerTimeNow() - start)
	return if left > 0 then left else nil
end

--- The entrance field for the two bosses that use the Baby Love luck wait.
const function boss_target(): (string?, string?)
	if StateConfig.tunnel_bear and Items.TunnelBear and Items.TunnelBear.Parent then
		return "Pineapple Patch", "Tunnel Bear"
	end
	if StateConfig.king_beetle and Items.KingBeetle and Items.KingBeetle.Parent then
		return "Blue Flower Field", "King Beetle"
	end
	return nil, nil
end

Manager.Add("babylove", function(context)
	const left = remaining()
	const console = State.Console
	const entrance, boss_name = boss_target()

	if entrance then
		if StateConfig.baby_love and not left then
			if Field.FieldNames[entrance] then
				if State.FieldName ~= entrance then
					Field.Set(entrance, true, true)
				end
				if console then
					console.Status(true, string.format("Waiting for Baby Love (%s): farming %s", boss_name, entrance))
				end
				context.SkipConvert = true
				context.SkipSprinklers = true
				context.SkipMats = true
				return "farm"
			end
			if console then
				console.Status(true, "Waiting for Baby Love")
			end
			return false
		end
		if left and console then
			console.Status(true, string.format("Baby Love active: %.0fs", left))
		end
		return true
	end

	if left then
		if StateConfig.baby_love_farm then
			const target = white_field()
			if target then
				if State.FieldName ~= target then
					Field.Set(target, true, true)
				end
				if console then
					console.Status(true, string.format("Baby Love: farming %s (%.0fs)", target, left))
				end
				context.SkipConvert = true
				return "farm"
			end
		end
		if console then
			console.Status(true, string.format("Baby Love active: %.0fs", left))
		end
		return true
	end

	return true
end)

const function refresh()
	Manager.Cancel(
		"babylove",
		StateConfig.baby_love or StateConfig.baby_love_farm,
		State.Task1,
		"Cancelled",
		true
	)
end

refresh()
Config.OnChange("baby_love", refresh)
Config.OnChange("baby_love_farm", refresh)
return nil
