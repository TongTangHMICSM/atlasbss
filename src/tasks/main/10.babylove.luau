-- Waits for Baby Love, then farms white or neutral fields while the x2 pollen buff is active.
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

const function bucket_has(bucket: any): boolean
	if type(bucket) ~= "table" then
		return false
	end
	for model in bucket do
		if typeof(model) == "Instance" and model.Parent then
			return true
		end
	end
	return false
end

--- Only hold for bosses the player has asked the script to fight.
const function boss_available(): boolean
	const vicious = Items.Vicious
	if StateConfig.vicious and vicious and vicious.Instance and vicious.Instance.Parent then
		return true
	end
	if StateConfig.mondo and Items.Mondo and Items.Mondo.Parent then
		return true
	end
	if StateConfig.windy and bucket_has(Items.WindyMob) then
		return true
	end
	if StateConfig.snowbear and bucket_has(Items.Snowbear) then
		return true
	end
	if StateConfig.commando and bucket_has(Items.Commando) then
		return true
	end
	if StateConfig.crab and Items.CocoCrab and Items.CocoCrab.Parent then
		return true
	end
	if StateConfig.king_beetle and Items.KingBeetle and Items.KingBeetle.Parent then
		return true
	end
	if StateConfig.tunnel_bear and Items.TunnelBear and Items.TunnelBear.Parent then
		return true
	end
	return false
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

	if StateConfig.baby_love and boss_available() then
		if console then
			console.Status(true, "Waiting for Baby Love")
		end
		return false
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
