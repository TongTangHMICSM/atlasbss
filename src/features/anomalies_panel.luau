const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Tasks = require("@s/core/tasks")
const Utils = require("@s/library/utils")
const Plan = require("@s/features/anomalies_plan")
const Anomalies = require("@s/features/anomalies")

const PANEL_TASK = "anomalies_panel"
const REFRESH_INTERVAL = 0.5
const PANEL_WIDTH = 300
const ACTIVE_COLOR = Color3.fromRGB(96, 205, 135)
const IDLE_COLOR = Color3.fromRGB(155, 157, 166)
const DETAIL_COLOR = Color3.fromRGB(198, 200, 208)
const DIM_COLOR = Color3.fromRGB(112, 114, 122)

type RowRefs = {
	badge: TextLabel,
	detail: TextLabel,
	rune: TextLabel,
}

type PanelRefs = {
	frame: Frame,
	dot: Frame,
	counter: TextLabel,
	worker: TextLabel,
	rows: { [string]: RowRefs },
}

local panel: Frame?
local refs: PanelRefs?

const function make_label(
	parent: Instance,
	name: string,
	text: string,
	text_size: number,
	font: Enum.Font,
	color: Color3,
	height: number
): TextLabel
	const label = Instance.new("TextLabel")
	label.Name = name
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.Font = font
	label.Text = text
	label.TextColor3 = color
	label.TextSize = text_size
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Center
	label.Size = UDim2.new(1, 0, 0, height)
	label.Parent = parent
	return label
end

const function Build(screen: ScreenGui): PanelRefs
	const frame = Instance.new("Frame")
	frame.Name = "AnomaliesPanel"
	frame.Active = true
	frame.BackgroundColor3 = Utils.BackgroundColor
	frame.BackgroundTransparency = 0.04
	frame.BorderSizePixel = 0
	frame.Position = UDim2.fromOffset(12, 64)
	frame.Size = UDim2.fromOffset(PANEL_WIDTH, 0)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.ZIndex = 5
	Utils.AddCorner(frame, 8)
	Utils.AddPadding(frame, { Top = 10, Bottom = 10, Left = 10, Right = 10 })
	Utils.AddListLayout(frame, 6)
	frame.Parent = screen

	const header = Instance.new("Frame")
	header.Name = "Header"
	header.BackgroundTransparency = 1
	header.BorderSizePixel = 0
	header.Size = UDim2.new(1, 0, 0, 20)
	header.Parent = frame

	const dot = Instance.new("Frame")
	dot.Name = "Dot"
	dot.BackgroundColor3 = IDLE_COLOR
	dot.BorderSizePixel = 0
	dot.Position = UDim2.fromOffset(1, 6)
	dot.Size = UDim2.fromOffset(7, 7)
	Utils.AddCorner(dot, 4)
	dot.Parent = header

	const title = make_label(header, "Title", "Anomalies", 14, Enum.Font.GothamBold, Color3.new(1, 1, 1), 20)
	title.Position = UDim2.fromOffset(14, 0)
	title.Size = UDim2.new(1, -130, 0, 20)

	const counter = make_label(header, "Counter", "NO ACTIVE", 10, Enum.Font.GothamBold, IDLE_COLOR, 20)
	counter.AnchorPoint = Vector2.new(1, 0)
	counter.Position = UDim2.new(1, 0, 0, 0)
	counter.Size = UDim2.fromOffset(115, 20)
	counter.TextXAlignment = Enum.TextXAlignment.Right

	const worker = make_label(frame, "Worker", "Worker: Idle", 11, Enum.Font.GothamMedium, IDLE_COLOR, 15)
	worker.TextXAlignment = Enum.TextXAlignment.Left

	const rows: { [string]: RowRefs } = {}
	for _, kind in Plan.Order do
		const field = Plan.Fields[kind]
		const card = Instance.new("Frame")
		card.Name = `{field}Row`
		card.BackgroundColor3 = Utils.ObjectColor
		card.BackgroundTransparency = 0.25
		card.BorderSizePixel = 0
		card.Size = UDim2.new(1, 0, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.Parent = frame
		Utils.AddCorner(card, 5)
		Utils.AddPadding(card, { Top = 7, Bottom = 7, Left = 8, Right = 8 })
		Utils.AddListLayout(card, 2)

		const top = Instance.new("Frame")
		top.Name = "Top"
		top.BackgroundTransparency = 1
		top.BorderSizePixel = 0
		top.Size = UDim2.new(1, 0, 0, 18)
		top.Parent = card

		const field_label = make_label(top, "Field", field, 13, Enum.Font.GothamBold, Color3.new(1, 1, 1), 18)
		field_label.Size = UDim2.new(1, -68, 1, 0)

		const badge = make_label(top, "Badge", "IDLE", 10, Enum.Font.GothamBold, IDLE_COLOR, 18)
		badge.AnchorPoint = Vector2.new(1, 0)
		badge.Position = UDim2.new(1, 0, 0, 0)
		badge.Size = UDim2.fromOffset(62, 18)
		badge.TextXAlignment = Enum.TextXAlignment.Center
		badge.BackgroundColor3 = Utils.ObjectColor
		badge.BackgroundTransparency = 0.2
		Utils.AddCorner(badge, 4)

		const detail = make_label(
			card,
			"Detail",
			`{Plan.Names[kind]} · No active anomaly`,
			11,
			Enum.Font.GothamMedium,
			DETAIL_COLOR,
			14
		)
		detail.TextTruncate = Enum.TextTruncate.AtEnd

		const rune = make_label(card, "Rune", "Rune: Unavailable", 11, Enum.Font.GothamMedium, IDLE_COLOR, 14)

		rows[field] = {
			badge = badge,
			detail = detail,
			rune = rune,
		}
	end

	const drag = Instance.new("UIDragDetector")
	drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	drag.Parent = header

	local drag_start: Vector2?
	local frame_start: UDim2?

	drag.DragStart:Connect(function(position: Vector2)
		drag_start = position
		frame_start = frame.Position
	end)

	drag.DragContinue:Connect(function(position: Vector2)
		if not drag_start or not frame_start then
			return
		end

		const delta = position - drag_start
		const viewport = screen.AbsoluteSize
		const size = frame.AbsoluteSize
		const x = math.clamp(frame_start.X.Offset + delta.X, 0, math.max(0, viewport.X - size.X))
		const y = math.clamp(frame_start.Y.Offset + delta.Y, 0, math.max(0, viewport.Y - size.Y))
		frame.Position = UDim2.fromOffset(x, y)
	end)

	drag.DragEnd:Connect(function()
		drag_start = nil
		frame_start = nil
	end)

	return {
		frame = frame,
		dot = dot,
		counter = counter,
		worker = worker,
		rows = rows,
	}
end

const function set_text(label: TextLabel, text: string)
	if label.Text ~= text then
		label.Text = text
	end
end

const function Update(status: Anomalies.AnomaliesStatus)
	const current = refs
	if not current then
		return
	end

	const active_count = status.active_count
	const has_active = active_count > 0
	set_text(
		current.counter,
		if active_count == 0 then "NO ACTIVE" elseif active_count == 1 then "1 ACTIVE" else `{active_count} ACTIVE`
	)
	current.counter.TextColor3 = if has_active then ACTIVE_COLOR else IDLE_COLOR
	current.dot.BackgroundColor3 = if has_active then ACTIVE_COLOR else IDLE_COLOR

	set_text(current.worker, `Worker: {status.worker}`)
	current.worker.TextColor3 = if status.worker == "Idle" then IDLE_COLOR else DETAIL_COLOR

	for _, row in status.rows do
		const row_refs = current.rows[row.field]
		if not row_refs then
			continue
		end

		set_text(row_refs.detail, row.summary)
		set_text(row_refs.badge, if row.active then "ACTIVE" else "IDLE")
		row_refs.badge.BackgroundColor3 = if row.active then ACTIVE_COLOR else Utils.ObjectColor
		row_refs.badge.TextColor3 = if row.active then Color3.fromRGB(18, 22, 20) else IDLE_COLOR
		set_text(row_refs.rune, `Rune: {row.rune}`)
		row_refs.rune.TextColor3 = if row.rune_ready
			then ACTIVE_COLOR
			elseif row.rune == "Unavailable" then DIM_COLOR
			else IDLE_COLOR
	end
end

const function Mount(): boolean
	const screen = _G.atlas
	if not screen then
		return false
	end

	if not panel or panel.Parent ~= screen then
		if panel then
			panel:Destroy()
		end
		refs = Build(screen)
		panel = refs.frame
	end

	panel.Visible = true
	return true
end

const function Loop()
	while State.Active and StateConfig.anomalies_panel == true do
		if Mount() then
			Update(Anomalies.GetStatus())
		end
		task.wait(REFRESH_INTERVAL)
	end

	if panel then
		panel.Visible = false
	end
end

const function Start()
	if Tasks.Get(PANEL_TASK) then
		return
	end
	Tasks.Add(PANEL_TASK, Loop)
end

Config.OnChange("anomalies_panel", function(value)
	if value then
		Start()
	else
		Tasks.Cancel(PANEL_TASK)
		if panel then
			panel.Visible = false
		end
	end
end)

if StateConfig.anomalies_panel then
	Start()
end

return {
	Start = Start,
}
