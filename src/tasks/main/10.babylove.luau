-- Waits for Baby Love, then farms white or neutral fields while the x2 pollen buff is active.
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")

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

Manager.Add("babylove", function(context)
	const left = remaining()
	const console = State.Console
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

	if StateConfig.baby_love then
		if console then
			console.Status(true, "Waiting for Baby Love")
		end
		context.WaitingBabyLove = true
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
