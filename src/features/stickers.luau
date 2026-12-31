-- Collects visible hidden stickers by firing their client ClickDetector connections.
-- Nothing moves or tweens the character.
const RETRY_SECONDS = 3

const clicked_at: { [BasePart]: number } = setmetatable({}, { __mode = "k" }) :: any

const function click_detector_of(part: Instance): ClickDetector?
	if not part:IsA("BasePart") then
		return nil
	end

	const detector = part:FindFirstChild("ClickDetector")
	if not detector or not detector:IsA("ClickDetector") then
		return nil
	end
	if detector.MaxActivationDistance <= 0 then
		return nil
	end
	return detector
end

const function fire(detector: ClickDetector): boolean
	if type(getconnections) == "function" then
		const ok, connections = pcall(getconnections, detector.MouseClick)
		if ok and type(connections) == "table" then
			local fired = false
			for _, connection in ipairs(connections) do
				const callback = connection.Function
				if type(callback) == "function" and pcall(callback) then
					fired = true
				end
			end
			if fired then
				return true
			end
		end
	end

	if type(fireclickdetector) == "function" then
		return (pcall(fireclickdetector, detector, 1000000000))
	end

	return false
end

const function CollectHidden(now: number?): number
	const folder = workspace:FindFirstChild("HiddenStickers")
	if not folder then
		return 0
	end

	const time = now or os.clock()
	local clicked = 0

	for _, part in ipairs(folder:GetChildren()) do
		if not part:IsA("BasePart") then
			continue
		end
		if clicked_at[part] and time - clicked_at[part] < RETRY_SECONDS then
			continue
		end

		const detector = click_detector_of(part)
		if detector and fire(detector) then
			clicked_at[part] = time
			clicked += 1
		end
	end

	return clicked
end

return {
	CollectHidden = CollectHidden,
}
