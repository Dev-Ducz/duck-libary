-- ============================================================
-- VINH YEAGER - UI (tach rieng)
-- Ten hub : Vinh Yeager
-- Logo    : anh meo de thuong (nut vuong bo goc + logo vuong bo goc trong UI)
-- Cach dung: chay file nay -> lay UI qua  getgenv().VinhUI
--            hoac dan phan "CHO DE UI" o cuoi file vao ngay duoi.
-- ============================================================
local VinhUILib = (function()
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local TS = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer

------------------------------------------------------------------ THEME
local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
local THEMES = {
	Mono = { bg = rgb(10, 10, 10), panel = rgb(18, 18, 18), card = rgb(26, 26, 26), line = rgb(44, 44, 44), text = rgb(245, 245, 245), mut = rgb(140, 140, 140), on = rgb(214, 214, 214), off = rgb(56, 56, 56), knobOn = rgb(40, 40, 40), knobOff = rgb(200, 200, 200), btnText = rgb(16, 16, 16) },
	Graphite = { bg = rgb(16, 16, 16), panel = rgb(22, 22, 22), card = rgb(30, 30, 30), line = rgb(46, 46, 46), text = rgb(244, 244, 244), mut = rgb(140, 140, 140), on = rgb(255, 159, 67), off = rgb(58, 58, 58), knobOn = rgb(20, 20, 20), knobOff = rgb(200, 200, 200), btnText = rgb(20, 20, 20) },
	Midnight = { bg = rgb(13, 14, 20), panel = rgb(18, 20, 28), card = rgb(24, 27, 36), line = rgb(38, 42, 58), text = rgb(236, 238, 245), mut = rgb(134, 140, 160), on = rgb(124, 140, 255), off = rgb(48, 52, 70), knobOn = rgb(15, 16, 24), knobOff = rgb(190, 194, 210), btnText = rgb(10, 10, 18) },
	Crimson = { bg = rgb(14, 10, 11), panel = rgb(20, 15, 16), card = rgb(28, 20, 21), line = rgb(46, 32, 35), text = rgb(246, 234, 236), mut = rgb(154, 132, 136), on = rgb(255, 77, 94), off = rgb(60, 42, 45), knobOn = rgb(20, 10, 12), knobOff = rgb(210, 190, 194), btnText = rgb(20, 8, 10) },
	Ocean = { bg = rgb(9, 16, 18), panel = rgb(13, 23, 26), card = rgb(18, 33, 39), line = rgb(29, 48, 55), text = rgb(232, 244, 246), mut = rgb(125, 152, 160), on = rgb(39, 211, 230), off = rgb(36, 58, 66), knobOn = rgb(8, 18, 20), knobOff = rgb(190, 214, 220), btnText = rgb(6, 18, 20) },
}
local T = THEMES.Mono
local reg, hooks = {}, {}
local setButtonImage

local function bind(inst, prop, key)
	inst[prop] = T[key]
	reg[#reg + 1] = { inst, prop, key }
end
local function setTheme(name)
	if not THEMES[name] then return end
	T = THEMES[name]
	for _, e in ipairs(reg) do
		if e[1] and e[1].Parent then e[1][e[2]] = T[e[3]] end
	end
	for _, f in ipairs(hooks) do pcall(f) end
end

------------------------------------------------------------------ HELPERS
local function new(class, props, kids)
	local o = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then parent = v else o[k] = v end
	end
	for _, c in ipairs(kids or {}) do c.Parent = o end
	if parent then o.Parent = parent end
	return o
end
local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function stroke(key, th)
	local s = new("UIStroke", { Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	bind(s, "Color", key)
	return s
end
local function pad(l, t, r, b)
	return new("UIPadding", { PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b) })
end
local function label(parent, text, size, font, colorKey, pos, sz, xAlign)
	local l = new("TextLabel", {
		Parent = parent, BackgroundTransparency = 1, Text = text, TextSize = size, Font = font,
		Position = pos or UDim2.new(), Size = sz or UDim2.new(1, 0, 0, size + 2),
		TextXAlignment = xAlign or Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
	})
	bind(l, "TextColor3", colorKey)
	return l
end
local function isPress(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function isMove(i)
	return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
end
local function makeDraggable(handle, target)
	local dragging, startPos, origin
	handle.InputBegan:Connect(function(i)
		if isPress(i) then
			dragging, startPos, origin = true, i.Position, target.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and isMove(i) then
			local d = i.Position - startPos
			target.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
		end
	end)
end

------------------------------------------------------------------ ICON VE BANG HINH (khong phu thuoc font)
local function iconBar(parent, w, h, rot, key, px, py)
	local f = new("Frame", { Parent = parent, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, px, 0, py), Size = UDim2.new(0, w, 0, h), Rotation = rot or 0, BorderSizePixel = 0 }, { corner(math.max(1, math.floor(math.min(w, h) / 2))) })
	bind(f, "BackgroundColor3", key)
	return f
end
local function iconDot(parent, d, key, px, py)
	local f = new("Frame", { Parent = parent, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, px, 0, py), Size = UDim2.new(0, d, 0, d), BorderSizePixel = 0 }, { corner(d) })
	bind(f, "BackgroundColor3", key)
	return f
end
local function iconRing(parent, d, th, key, px, py)
	return new("Frame", { Parent = parent, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, px, 0, py), Size = UDim2.new(0, d, 0, d), BackgroundTransparency = 1, BorderSizePixel = 0 }, { corner(d), stroke(key, th) })
end
local function drawIcon(kind, parent, key, size)
	local c = new("Frame", { Parent = parent, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, size, 0, size) })
	local m, k = size / 2, size / 14
	if kind == "close" then
		iconBar(c, size * 0.85, 2, 45, key, m, m)
		iconBar(c, size * 0.85, 2, -45, key, m, m)
	elseif kind == "minus" then
		iconBar(c, size * 0.75, 2, 0, key, m, m)
	elseif kind == "square" then
		new("Frame", { Parent = c, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, m, 0, m), Size = UDim2.new(0, size * 0.64, 0, size * 0.64), BackgroundTransparency = 1, BorderSizePixel = 0 }, { corner(3), stroke(key, 2) })
	elseif kind == "check" then
		iconBar(c, 4.4 * k, 2, 45, key, 4 * k, 9.5 * k)
		iconBar(c, 9.8 * k, 2, -47, key, 8.7 * k, 7.5 * k)
	elseif kind == "chevron" then
		iconBar(c, 7 * k, 2, 45, key, 4.5 * k, 6.5 * k)
		iconBar(c, 7 * k, 2, -45, key, 9.5 * k, 6.5 * k)
	elseif kind == "star" then
		local a = iconBar(c, size * 0.55, size * 0.55, 0, key, m, m)
		a.UICorner.CornerRadius = UDim.new(0, 2)
		local b = iconBar(c, size * 0.55, size * 0.55, 45, key, m, m)
		b.UICorner.CornerRadius = UDim.new(0, 2)
	elseif kind == "user" then
		iconDot(c, size * 0.42, key, m, size * 0.3)
		local body = iconBar(c, size * 0.84, size * 0.4, 0, key, m, size * 0.78)
		body.UICorner.CornerRadius = UDim.new(0, math.floor(size * 0.2))
	elseif kind == "gear" then
		for _, r in ipairs({ 0, 45, 90, 135 }) do iconBar(c, 2.6, size * 0.95, r, key, m, m) end
		iconDot(c, size * 0.62, key, m, m)
		iconDot(c, size * 0.26, "card", m, m)
	elseif kind == "palette" then
		iconRing(c, size * 0.92, 2, key, m, m)
		iconDot(c, size * 0.16, key, size * 0.34, size * 0.4)
		iconDot(c, size * 0.16, key, size * 0.56, size * 0.3)
		iconDot(c, size * 0.16, key, size * 0.68, size * 0.52)
	elseif kind == "gauge" then
		iconRing(c, size * 0.92, 2, key, m, m)
		local L = size * 0.4
		local ang = math.rad(40)
		iconBar(c, 2, L, 40, key, m + math.sin(ang) * L / 2, m - math.cos(ang) * L / 2)
		iconDot(c, size * 0.14, key, m, m)
	end
	return c
end

------------------------------------------------------------------ GUI ROOT
local parentGui = (function()
	if gethui then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok = pcall(function() return CoreGui.Name end)
	if ok then return CoreGui end
	return lp:WaitForChild("PlayerGui")
end)()
for _, n in ipairs({ "VinhYeagerUI" }) do
	local old = parentGui:FindFirstChild(n)
	if old then old:Destroy() end
end

local gui = new("ScreenGui", { Name = "VinhYeagerUI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 200, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
gui.Parent = parentGui

local holder = new("Frame", { Parent = gui, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 0, 0, 0) })
local main = new("Frame", { Parent = holder, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(), Size = UDim2.new(0, 720, 0, 410), ClipsDescendants = false }, { corner(16), stroke("line", 1) })
bind(main, "BackgroundColor3", "bg")
local uiScale = new("UIScale", { Parent = main })

local userMul, baseScale = 1, 1
local function applyScale() uiScale.Scale = baseScale * userMul end
local function fitScale()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local v = cam.ViewportSize
	baseScale = math.clamp(math.min(v.X / 760, v.Y / 450), 0.45, 1)
	applyScale()
end
fitScale()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitScale) end

------------------------------------------------------------------ TOP BAR
local topbar = new("Frame", { Parent = main, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 46) })
makeDraggable(topbar, holder)

local logo = new("Frame", { Parent = topbar, Position = UDim2.new(0, 14, 0, 9), Size = UDim2.new(0, 28, 0, 28) }, { corner(9) })
bind(logo, "BackgroundColor3", "on")
local logoImg = new("ImageLabel", { Parent = logo, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ScaleType = Enum.ScaleType.Crop, Visible = false, ZIndex = 3 }, { corner(9) })
local logoTxt = label(logo, "V", 15, Enum.Font.GothamBold, "btnText", UDim2.new(), UDim2.new(1, 0, 1, 0), Enum.TextXAlignment.Center)
label(topbar, "Vinh Yeager", 14, Enum.Font.GothamBold, "text", UDim2.new(0, 50, 0, 7), UDim2.new(0, 90, 0, 16))
label(topbar, "Vinh Yeager", 10, Enum.Font.Gotham, "mut", UDim2.new(0, 50, 0, 24), UDim2.new(0, 90, 0, 12))

local tabStrip = new("ScrollingFrame", {
	Parent = topbar, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.new(0, 150, 0, 0), Size = UDim2.new(1, -150 - 112, 1, 0),
	ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollingDirection = Enum.ScrollingDirection.X,
})
new("UIListLayout", { Parent = tabStrip, FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder })

local function ctrlBtn(kind, x)
	local b = new("TextButton", {
		Parent = topbar, AutoButtonColor = false, Text = "", Font = Enum.Font.GothamBold, TextSize = 13,
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, x, 0, 10), Size = UDim2.new(0, 26, 0, 26),
	}, { corner(8) })
	bind(b, "BackgroundColor3", "card")
	bind(b, "TextColor3", "mut")
	drawIcon(kind, b, "mut", 12)
	return b
end
local btnClose = ctrlBtn("close", -10)
local btnMax = ctrlBtn("square", -40)
local btnMin = ctrlBtn("minus", -70)

local sep = new("Frame", { Parent = main, Position = UDim2.new(0, 0, 0, 46), Size = UDim2.new(1, 0, 0, 1), BorderSizePixel = 0 })
bind(sep, "BackgroundColor3", "line")

local body = new("Frame", { Parent = main, BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 47), Size = UDim2.new(1, 0, 1, -47) })
local pagesHolder = new("Frame", { Parent = body, BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 10), Size = UDim2.new(1, -14 - 250, 1, -20) })

------------------------------------------------------------------ FLAGS / TABS
local Flags = getgenv().VinhFlags or {}
getgenv().VinhFlags = Flags

local tabs, activeTab, userPicked = {}, nil, false
local PREF = { "Farm", "Khu Vực", "Sea Event", "Raid & Fruit", "Race & Items", "Fishing & Quest", "Event", "Halloween", "Player", "Shop", "Setting" }
local function orderOf(name)
	for i, n in ipairs(PREF) do if n == name then return i end end
	return 100 + #tabs
end
local function selectTab(t)
	for _, x in ipairs(tabs) do
		local on = (x == t)
		x.page.Visible = on
		x.under.Visible = on
		x.btn.TextColor3 = on and T.text or T.mut
		x.active = on
	end
	activeTab = t
end
hooks[#hooks + 1] = function() if activeTab then selectTab(activeTab) end end

local function seaNumber()
	local id = game.PlaceId
	if id == 2753915549 or id == 85211729168715 then return 1 end
	if id == 4442272183 or id == 79091703265657 then return 2 end
	if id == 7449423635 or id == 100117331123089 then return 3 end
	return 0
end

local function makeTab(name, title)
	local tab = { name = name, active = false }
	local w = TextService:GetTextSize(name, 13, Enum.Font.GothamMedium, Vector2.new(1000, 30)).X + 22
	local btn = new("TextButton", {
		Parent = tabStrip, AutoButtonColor = false, BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamMedium, TextSize = 13,
		Size = UDim2.new(0, w, 0, 32), LayoutOrder = orderOf(name),
	})
	bind(btn, "TextColor3", "mut")
	local under = new("Frame", { Parent = btn, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(1, -16, 0, 2), BorderSizePixel = 0, Visible = false }, { corner(2) })
	bind(under, "BackgroundColor3", "on")
	tab.btn, tab.under = btn, under

	local page = new("Frame", { Parent = pagesHolder, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Visible = false })
	tab.page = page
	label(page, title or name, 20, Enum.Font.GothamBold, "text", UDim2.new(0, 2, 0, 0), UDim2.new(0.5, 0, 0, 30))
	local chip = new("Frame", { Parent = page, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 3), Size = UDim2.new(0, 150, 0, 24) }, { corner(12), stroke("line", 1) })
	bind(chip, "BackgroundColor3", "card")
	local dot = new("Frame", { Parent = chip, Position = UDim2.new(0, 10, 0.5, -3), Size = UDim2.new(0, 6, 0, 6) }, { corner(3) })
	bind(dot, "BackgroundColor3", "on")
	local chipTxt = label(chip, "", 11, Enum.Font.Gotham, "mut", UDim2.new(0, 22, 0, 0), UDim2.new(1, -28, 1, 0))
	tab.chipTxt = chipTxt

	local scroll = new("ScrollingFrame", {
		Parent = page, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.new(0, 0, 0, 38), Size = UDim2.new(1, 0, 1, -38),
		ScrollBarThickness = 3, ScrollBarImageColor3 = T.line, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	})
	new("UIListLayout", { Parent = scroll, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
	new("UIPadding", { Parent = scroll, PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) })
	local order, current = 0, nil
	local function nextOrder()
		if current then current.n = current.n + 1 return current.rank * 1000 + current.n end
		order = order + 1
		return order
	end
	function tab:UseSection(st) current = st end

	btn.MouseButton1Click:Connect(function() userPicked = true selectTab(tab) end)
	tabs[#tabs + 1] = tab
	if not userPicked then
		local best = tabs[1]
		for _, x in ipairs(tabs) do if x.btn.LayoutOrder < best.btn.LayoutOrder then best = x end end
		selectTab(best)
	end

	local function card(h)
		local f = new("Frame", { Parent = scroll, Size = UDim2.new(1, 0, 0, h), LayoutOrder = nextOrder() }, { corner(10), stroke("line", 1) })
		bind(f, "BackgroundColor3", "card")
		return f
	end

	function tab:AddSection(text)
		local l = label(scroll, string.upper(text), 11, Enum.Font.GothamBold, "mut", nil, UDim2.new(1, 0, 0, 16))
		l.LayoutOrder = nextOrder()
		return l
	end

	function tab:AddLabel(text)
		local f = card(34)
		local l = label(f, text, 12, Enum.Font.Gotham, "mut", UDim2.new(0, 14, 0, 0), UDim2.new(1, -28, 1, 0))
		return { Set = function(_, t) l.Text = tostring(t) end, SetColor = function(_, c) if typeof(c) == "Color3" then l.TextColor3 = c end end, Get = function() return l.Text end }
	end

	function tab:AddToggle(o)
		local f = card(o.Desc and 46 or 38)
		label(f, o.Name, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 14, 0, o.Desc and 7 or 0), UDim2.new(1, -80, 0, o.Desc and 16 or 38))
		if o.Desc then label(f, o.Desc, 11, Enum.Font.Gotham, "mut", UDim2.new(0, 14, 0, 24), UDim2.new(1, -80, 0, 14)) end
		local pill = new("TextButton", { Parent = f, AutoButtonColor = false, Text = "", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.new(0, 40, 0, 22) }, { corner(11) })
		local knob = new("Frame", { Parent = pill, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.new(0, 16, 0, 16) }, { corner(8) })
		local state = o.Default == true
		local function visual(anim)
			local ti = TweenInfo.new(anim and 0.15 or 0)
			TS:Create(pill, ti, { BackgroundColor3 = state and T.on or T.off }):Play()
			TS:Create(knob, ti, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = state and T.knobOn or T.knobOff }):Play()
		end
		visual(false)
		hooks[#hooks + 1] = function() visual(false) end
		local obj = {}
		local function set(v, silent)
			state = v and true or false
			if o.Flag then Flags[o.Flag] = state end
			visual(true)
			if not silent and o.Callback then task.spawn(o.Callback, state) end
		end
		pill.MouseButton1Click:Connect(function() set(not state) end)
		if o.Flag then Flags[o.Flag] = state end
		if state and o.Callback then task.defer(o.Callback, state) end
		function obj:Set(v, silent) set(v, silent) end
		function obj:Get() return state end
		return obj
	end

	function tab:AddSlider(o)
		local f = card(54)
		label(f, o.Name, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 14, 0, 8), UDim2.new(0.6, 0, 0, 16))
		local val = label(f, "", 12, Enum.Font.Gotham, "mut", UDim2.new(1, -14, 0, 8), UDim2.new(0.4, 0, 0, 16), Enum.TextXAlignment.Right)
		val.AnchorPoint = Vector2.new(1, 0)
		local track = new("TextButton", { Parent = f, AutoButtonColor = false, Text = "", Position = UDim2.new(0, 14, 0, 36), Size = UDim2.new(1, -28, 0, 6) }, { corner(3) })
		bind(track, "BackgroundColor3", "off")
		local fill = new("Frame", { Parent = track, Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0 }, { corner(3) })
		bind(fill, "BackgroundColor3", "on")
		local knob = new("Frame", { Parent = track, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(0, 0, 0.5, 0) }, { corner(6) })
		bind(knob, "BackgroundColor3", "text")
		local min, max, suffix = o.Min or 0, o.Max or 100, o.Suffix or ""
		local step = o.Step or 1
		local value = math.clamp(o.Default or min, min, max)
		local function render()
			local r = (value - min) / math.max(max - min, 1e-6)
			fill.Size = UDim2.new(r, 0, 1, 0)
			knob.Position = UDim2.new(r, 0, 0.5, 0)
			val.Text = tostring(value) .. (suffix ~= "" and (" " .. suffix) or "")
		end
		local function set(v, silent)
			v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
			v = tonumber(string.format("%.3f", v))
			if v == value and not silent then return end
			value = v
			if o.Flag then Flags[o.Flag] = value end
			render()
			if not silent and o.Callback then task.spawn(o.Callback, value) end
		end
		local dragging = false
		local function fromX(x)
			local r = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			set(min + (max - min) * r)
		end
		track.InputBegan:Connect(function(i) if isPress(i) then dragging = true fromX(i.Position.X) end end)
		UIS.InputChanged:Connect(function(i) if dragging and isMove(i) then fromX(i.Position.X) end end)
		UIS.InputEnded:Connect(function(i) if isPress(i) then dragging = false end end)
		render()
		if o.Flag then Flags[o.Flag] = value end
		if o.Callback then task.defer(o.Callback, value) end
		return { Set = function(_, v) set(v) end, Get = function() return value end }
	end

	function tab:AddButtons(list)
		local row = new("Frame", { Parent = scroll, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = nextOrder() })
		new("UIListLayout", { Parent = row, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
		local n = #list
		for i, b in ipairs(list) do
			local btn = new("TextButton", {
				Parent = row, AutoButtonColor = false, Text = b.Name, Font = Enum.Font.GothamBold, TextSize = 13, LayoutOrder = i,
				Size = UDim2.new(b.Wide or (1 / n), -(8 * (n - 1) / n), 1, 0),
			}, { corner(10) })
			local function paint()
				if b.Primary then
					btn.BackgroundColor3, btn.TextColor3 = T.on, T.btnText
				else
					btn.BackgroundColor3, btn.TextColor3 = T.card, T.text
				end
			end
			paint()
			hooks[#hooks + 1] = paint
			if not b.Primary then stroke("line", 1).Parent = btn end
			btn.MouseButton1Click:Connect(function()
				TS:Create(btn, TweenInfo.new(0.08), { BackgroundTransparency = 0.25 }):Play()
				task.delay(0.1, function() TS:Create(btn, TweenInfo.new(0.12), { BackgroundTransparency = 0 }):Play() end)
				if b.Callback then task.spawn(b.Callback) end
			end)
		end
	end

	function tab:AddButton(o) return tab:AddButtons({ o }) end

	function tab:AddDropdown(o)
		local opts = o.Options or {}
		local current = o.Default
		local f = card(40)
		f.ClipsDescendants = true
		label(f, o.Name, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 14, 0, 0), UDim2.new(0.5, 0, 0, 40))
		local head = new("TextButton", { Parent = f, AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 0, 40) })
		local cur = label(head, "", 12, Enum.Font.GothamMedium, "on", UDim2.new(1, -14, 0, 0), UDim2.new(0.5, 0, 1, 0), Enum.TextXAlignment.Right)
		cur.AnchorPoint = Vector2.new(1, 0)
		cur.TextTruncate = Enum.TextTruncate.AtEnd
		local chev = drawIcon("chevron", head, "on", 14)
		chev.AnchorPoint = Vector2.new(1, 0.5)
		chev.Position = UDim2.new(1, -12, 0.5, 0)
		cur.Position = UDim2.new(1, -32, 0, 0)
		local list = new("Frame", { Parent = f, BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 42), Size = UDim2.new(1, -16, 0, 0) })
		new("UIListLayout", { Parent = list, Padding = UDim.new(0, 2) })
		local open = false
		local function refresh() cur.Text = (current ~= nil and tostring(current) or "Chọn...")
			TS:Create(chev, TweenInfo.new(0.15), { Rotation = open and 180 or 0 }):Play() end
		local function pick(op, silent)
			current = op
			if o.Flag then Flags[o.Flag] = current end
			open = false
			TS:Create(f, TweenInfo.new(0.15), { Size = UDim2.new(1, 0, 0, 40) }):Play()
			refresh()
			if not silent and o.Callback then task.spawn(o.Callback, current) end
		end
		local function rebuild()
			for _, c in ipairs(list:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
			for _, op in ipairs(opts) do
				local b = new("TextButton", { Parent = list, AutoButtonColor = false, BackgroundTransparency = 1, Text = tostring(op), Font = Enum.Font.Gotham, TextSize = 12, Size = UDim2.new(1, 0, 0, 26) }, { corner(6) })
				bind(b, "TextColor3", "text")
				b.MouseButton1Click:Connect(function() pick(op) end)
			end
			list.Size = UDim2.new(1, -16, 0, #opts * 28)
			if open then f.Size = UDim2.new(1, 0, 0, 46 + #opts * 28) end
		end
		head.MouseButton1Click:Connect(function()
			open = not open
			TS:Create(f, TweenInfo.new(0.15), { Size = UDim2.new(1, 0, 0, open and (46 + #opts * 28) or 40) }):Play()
			refresh()
		end)
		rebuild()
		refresh()
		if o.Flag then Flags[o.Flag] = current end
		if current ~= nil and o.Callback then task.defer(o.Callback, current) end
		return {
			Get = function() return current end,
			Set = function(_, v) pick(v) end,
			SetOptions = function(_, l) opts = l or {} current = nil rebuild() refresh() end,
		}
	end

	function tab:AddMultiDropdown(o)
		local prio = o.Priority == true
		local opts, sel, ord, rows = {}, {}, {}, {}
		local f = card(40)
		f.ClipsDescendants = true
		label(f, o.Name, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 14, 0, 0), UDim2.new(0.4, 0, 0, 40))
		local head = new("TextButton", { Parent = f, AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 0, 40) })
		local cur = label(head, "", 12, Enum.Font.GothamMedium, "on", UDim2.new(1, -14, 0, 0), UDim2.new(0.55, 0, 1, 0), Enum.TextXAlignment.Right)
		cur.AnchorPoint = Vector2.new(1, 0)
		cur.TextTruncate = Enum.TextTruncate.AtEnd
		local chev = drawIcon("chevron", head, "on", 14)
		chev.AnchorPoint = Vector2.new(1, 0.5)
		chev.Position = UDim2.new(1, -12, 0.5, 0)
		cur.Position = UDim2.new(1, -32, 0, 0)
		local list = new("Frame", { Parent = f, BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 42), Size = UDim2.new(1, -16, 0, 0) })
		new("UIListLayout", { Parent = list, Padding = UDim.new(0, 2) })
		local open = false
		local function summary()
			if prio then return #ord > 0 and table.concat(ord, " > ") or "Chọn..." end
			local n = 0
			for _, v in pairs(sel) do if v then n = n + 1 end end
			return n > 0 and (n .. " đã chọn") or "Chọn..."
		end
		local function refresh()
			cur.Text = summary()
			TS:Create(chev, TweenInfo.new(0.15), { Rotation = open and 180 or 0 }):Play()
			for n, r in pairs(rows) do r.Visible = sel[n] and true or false end
		end
		local function toggle(name, on, silent)
			on = on and true or false
			sel[name] = on
			if prio then
				for i = #ord, 1, -1 do if ord[i] == name then table.remove(ord, i) end end
				if on then ord[#ord + 1] = name end
			end
			refresh()
			if not silent and o.Callback then
				if prio then task.spawn(o.Callback, table.clone(ord)) else task.spawn(o.Callback, name, on) end
			end
		end
		local function build(names)
			for _, c in ipairs(list:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
			opts, sel, ord, rows = names, {}, {}, {}
			for _, n in ipairs(names) do
				local b = new("TextButton", { Parent = list, AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 0, 26) }, { corner(6) })
				label(b, n, 12, Enum.Font.Gotham, "text", UDim2.new(0, 8, 0, 0), UDim2.new(1, -34, 1, 0))
				local ck = drawIcon("check", b, "on", 14)
				ck.AnchorPoint = Vector2.new(1, 0.5)
				ck.Position = UDim2.new(1, -10, 0.5, 0)
				ck.Visible = false
				rows[n] = ck
				b.MouseButton1Click:Connect(function() toggle(n, not sel[n]) end)
			end
			list.Size = UDim2.new(1, -16, 0, #names * 28)
			if open then f.Size = UDim2.new(1, 0, 0, 46 + #names * 28) end
			refresh()
		end
		head.MouseButton1Click:Connect(function()
			open = not open
			TS:Create(f, TweenInfo.new(0.15), { Size = UDim2.new(1, 0, 0, open and (46 + #opts * 28) or 40) }):Play()
			refresh()
		end)
		build(o.Options or {})
		for _, n in ipairs(o.Init or {}) do if rows[n] then toggle(n, true) end end
		return {
			SetValue = function(_, v)
				if type(v) == "table" then
					if #v > 0 then for _, n in ipairs(v) do if rows[tostring(n)] then toggle(tostring(n), true) end end
					else for n, on in pairs(v) do if on == true and rows[tostring(n)] then toggle(tostring(n), true) end end end
				elseif v ~= nil and rows[tostring(v)] then toggle(tostring(v), true) end
			end,
			Refresh = function(_, names, init)
				build(names)
				for _, n in ipairs(init or {}) do if rows[n] then toggle(n, true) end end
			end,
		}
	end

	function tab:AddBox(o)
		local f = card(40)
		label(f, o.Name, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 14, 0, 0), UDim2.new(0.4, 0, 1, 0))
		local tb = new("TextBox", {
			Parent = f, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0.5, 0, 0, 26),
			Text = o.Default ~= nil and tostring(o.Default) or "", PlaceholderText = o.Placeholder or "", ClearTextOnFocus = false,
			Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
		}, { corner(8), stroke("line", 1), pad(8, 0, 8, 0) })
		bind(tb, "BackgroundColor3", "bg")
		bind(tb, "TextColor3", "text")
		bind(tb, "PlaceholderColor3", "mut")
		local function fireCb() if o.Callback then task.spawn(o.Callback, tb.Text) end end
		tb.FocusLost:Connect(function()
			if o.Numeric then tb.Text = tb.Text:gsub("[^%d%.%-]", "") end
			fireCb()
		end)
		if tb.Text ~= "" and o.Callback then task.defer(o.Callback, tb.Text) end
		return { Set = function(_, v) tb.Text = tostring(v) fireCb() end, Get = function() return tb.Text end }
	end

	return tab
end

------------------------------------------------------------------ RIGHT PANEL (thong tin tai khoan)
local side = new("Frame", { Parent = body, Position = UDim2.new(1, -240, 0, 10), Size = UDim2.new(0, 226, 1, -20) }, { corner(14), stroke("line", 1) })
bind(side, "BackgroundColor3", "panel")

label(side, "Người dùng:", 10, Enum.Font.Gotham, "mut", UDim2.new(0, 14, 0, 10), UDim2.new(1, -28, 0, 12))
local nameLbl = label(side, lp.DisplayName, 14, Enum.Font.GothamBold, "text", UDim2.new(0, 14, 0, 23), UDim2.new(1, -50, 0, 18))
local star = drawIcon("star", side, "on", 14)
local function placeStar()
	local w = TextService:GetTextSize(nameLbl.Text, 14, Enum.Font.GothamBold, Vector2.new(400, 20)).X
	star.Position = UDim2.new(0, 14 + w + 14, 0, 32)
end
placeStar()
label(side, "Script: ", 10, Enum.Font.Gotham, "mut", UDim2.new(0, 14, 0, 43), UDim2.new(0, 36, 0, 12))
label(side, "Vinh Yeager", 10, Enum.Font.GothamBold, "text", UDim2.new(0, 48, 0, 43), UDim2.new(1, -60, 0, 12))

-- avatar
local avatarBox = new("Frame", { Parent = side, BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 60), Size = UDim2.new(1, -20, 0, 188), ClipsDescendants = true })
local glow1 = new("Frame", { Parent = avatarBox, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4), Size = UDim2.new(0, 150, 0, 22), BackgroundTransparency = 0.8 }, { corner(11) })
bind(glow1, "BackgroundColor3", "on")
local glow2 = new("Frame", { Parent = avatarBox, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(0, 96, 0, 12), BackgroundTransparency = 0.6 }, { corner(6) })
bind(glow2, "BackgroundColor3", "on")
local avHolder = new("Frame", { Parent = avatarBox, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(1, 0, 1, 0) })
local thumb = new("ImageLabel", { Parent = avHolder, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ScaleType = Enum.ScaleType.Fit })
task.spawn(function()
	local ok, img = pcall(function()
		return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.AvatarThumbnail, Enum.ThumbnailSize.Size420x420)
	end)
	if ok then thumb.Image = img end
end)
local vp = new("ViewportFrame", { Parent = avHolder, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Ambient = rgb(185, 185, 185), LightColor = rgb(255, 255, 255), LightDirection = Vector3.new(-0.6, -0.8, -0.7), Visible = false })

local avatarModel, avatarAngle = nil, 160
local avShown, miniAv = true, nil
local function buildAvatar()
	local ok = pcall(function()
		local char = lp.Character or lp.CharacterAdded:Wait()
		char:WaitForChild("HumanoidRootPart", 5)
		char.Archivable = true
		local clone = char:Clone()
		if not clone then error("no clone") end
		if avatarModel then avatarModel:Destroy() end
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Tool") or d:IsA("BillboardGui") or d:IsA("Sound") or d:IsA("ForceField") then
				d:Destroy()
			elseif d:IsA("BasePart") then
				d.Anchored = true
			end
		end
		local hum = clone:FindFirstChildOfClass("Humanoid")
		if hum then hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
		clone:PivotTo(CFrame.new(0, 0, 0))
		clone.Parent = vp
		avatarModel = clone
		local cam = vp.CurrentCamera
		if not cam then
			cam = new("Camera", { Parent = vp })
			vp.CurrentCamera = cam
		end
		local cf, size = clone:GetBoundingBox()
		local h = math.max(size.Y, 5)
		cam.FieldOfView = 38
		cam.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, h * 0.05, h * 1.9), cf.Position + Vector3.new(0, h * 0.02, 0))
		vp.Visible = true
		thumb.Visible = false
	end)
	if not ok then vp.Visible = false thumb.Visible = true end
end
task.spawn(buildAvatar)
lp.CharacterAdded:Connect(function() task.wait(1.5) buildAvatar() end)
RS.RenderStepped:Connect(function(dt)
	if avatarModel and avatarModel.Parent and gui.Parent and avShown and holder.Visible then
		avatarAngle = (avatarAngle + dt * 40) % 360
		pcall(function() avatarModel:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(avatarAngle), 0)) end)
	end
end)

-- nut tat/mo nhan vat
local avToggle = new("TextButton", { Parent = avatarBox, AutoButtonColor = false, Text = "", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -2, 0, 2), Size = UDim2.new(0, 26, 0, 26), ZIndex = 6 }, { corner(8) })
bind(avToggle, "BackgroundColor3", "card")
local avIcon = drawIcon("user", avToggle, "mut", 13)
local avSlash = new("Frame", { Parent = avToggle, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 20, 0, 2), Rotation = -45, BorderSizePixel = 0, Visible = false, ZIndex = 7 })
bind(avSlash, "BackgroundColor3", "on")
local avOffLbl = label(avatarBox, "Nhân vật đang tắt", 10, Enum.Font.Gotham, "mut", UDim2.new(0, 0, 0.5, -6), UDim2.new(1, 0, 0, 12), Enum.TextXAlignment.Center)
avOffLbl.Visible = false
local function tw(o, t, props) pcall(function() TS:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play() end) end
local function refreshAvatar()
	local open = holder.Visible
	avSlash.Visible = not avShown
	avOffLbl.Visible = (not avShown) and open
	glow1.Visible = avShown and open
	glow2.Visible = avShown and open
	if not avShown then
		avHolder.Visible = false
		if miniAv then miniAv.Visible = false end
		return
	end
	-- nhan vat chi hien trong UI; dong UI thi an han (khong render ben ngoai -> bot lag)
	if open then
		avHolder.Visible = true
		avHolder.Size = UDim2.new(0.4, 0, 0.4, 0)
		tw(avHolder, 0.3, { Size = UDim2.new(1, 0, 1, 0) })
	else
		avHolder.Visible = false
		if miniAv then miniAv.Visible = false end
	end
end
avToggle.MouseButton1Click:Connect(function() avShown = not avShown refreshAvatar() end)

-- FPS
local fpsRow = new("Frame", { Parent = side, BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 252), Size = UDim2.new(1, -28, 0, 30) })
local gaugeIc = drawIcon("gauge", fpsRow, "mut", 22)
gaugeIc.Position = UDim2.new(0, 11, 0.5, 0)
label(fpsRow, "FPS:", 9, Enum.Font.Gotham, "mut", UDim2.new(0, 30, 0, 2), UDim2.new(0, 50, 0, 11))
local fpsLbl = label(fpsRow, "-- FPS", 15, Enum.Font.GothamBold, "text", UDim2.new(0, 30, 0, 12), UDim2.new(0, 100, 0, 18))
local fpsDot = new("Frame", { Parent = fpsRow, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 7, 0, 7), BackgroundColor3 = rgb(70, 220, 110) }, { corner(4) })
do
	local frames, last = 0, os.clock()
	RS.RenderStepped:Connect(function()
		frames = frames + 1
		local now = os.clock()
		if now - last >= 0.5 then
			local fps = math.floor(frames / (now - last) + 0.5)
			frames, last = 0, now
			fpsLbl.Text = fps .. " FPS"
			fpsDot.BackgroundColor3 = fps >= 45 and rgb(70, 220, 110) or (fps >= 25 and rgb(240, 190, 60) or rgb(240, 80, 80))
		end
	end)
end

------------------------------------------------------------------ POPUPS
local overlay = new("TextButton", { Parent = main, AutoButtonColor = false, Text = "", BackgroundColor3 = rgb(0, 0, 0), BackgroundTransparency = 0.45, Size = UDim2.new(1, 0, 1, 0), Visible = false, ZIndex = 40 }, { corner(16) })
local popup = new("Frame", { Parent = overlay, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 380, 0, 300), ZIndex = 41, Active = true }, { corner(14), stroke("line", 1) })
bind(popup, "BackgroundColor3", "panel")
local popTitle = label(popup, "", 16, Enum.Font.GothamBold, "text", UDim2.new(0, 16, 0, 12), UDim2.new(1, -60, 0, 22))
popTitle.ZIndex = 42
local popClose = new("TextButton", { Parent = popup, AutoButtonColor = false, Text = "", Font = Enum.Font.GothamBold, TextSize = 13, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 10), Size = UDim2.new(0, 26, 0, 26), ZIndex = 42 }, { corner(8) })
bind(popClose, "BackgroundColor3", "card")
bind(popClose, "TextColor3", "mut")
drawIcon("close", popClose, "mut", 12)
local popBody = new("ScrollingFrame", { Parent = popup, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.new(0, 14, 0, 46), Size = UDim2.new(1, -28, 1, -58), ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 42 })
new("UIListLayout", { Parent = popBody, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
local popTick
local function closePopup() overlay.Visible = false popTick = nil end
popClose.MouseButton1Click:Connect(closePopup)
overlay.MouseButton1Click:Connect(closePopup)

local function clearPop()
	for _, c in ipairs(popBody:GetChildren()) do
		if not c:IsA("UIListLayout") then c:Destroy() end
	end
end
local function popRow(k, order)
	local r = new("Frame", { Parent = popBody, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = order, ZIndex = 43 }, { corner(8) })
	bind(r, "BackgroundColor3", "card")
	local a = label(r, k, 12, Enum.Font.Gotham, "mut", UDim2.new(0, 12, 0, 0), UDim2.new(0.45, 0, 1, 0))
	local b = label(r, "", 12, Enum.Font.GothamMedium, "text", UDim2.new(1, -12, 0, 0), UDim2.new(0.55, 0, 1, 0), Enum.TextXAlignment.Right)
	b.AnchorPoint = Vector2.new(1, 0)
	a.ZIndex, b.ZIndex = 44, 44
	return b
end

-- doc du lieu tai khoan
local function dataVal(name)
	local d = lp:FindFirstChild("Data")
	local o = d and d:FindFirstChild(name)
	return o and o.Value
end
local function fmt(n)
	if type(n) ~= "number" then return tostring(n or "?") end
	local s = tostring(math.floor(n))
	return (s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end
local function getInfo()
	local bounty
	pcall(function()
		local ls = lp:FindFirstChild("leaderstats")
		local b = ls and (ls:FindFirstChild("Bounty/Honor") or ls:FindFirstChild("Bounty"))
		bounty = b and b.Value
	end)
	local ping
	pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
	local sea = seaNumber()
	return {
		{ "Tên hiển thị", lp.DisplayName },
		{ "Username", "@" .. lp.Name },
		{ "User ID", tostring(lp.UserId) },
		{ "Tuổi tài khoản", lp.AccountAge .. " ngày" },
		{ "Sea", sea > 0 and ("Sea " .. sea) or "Không rõ" },
		{ "Level", fmt(dataVal("Level")) },
		{ "Beli", fmt(dataVal("Beli")) },
		{ "Fragments", fmt(dataVal("Fragments")) },
		{ "Bounty / Honor", fmt(bounty) },
		{ "Race", tostring(dataVal("Race") or "?") },
		{ "Trái ác quỷ", tostring(dataVal("DevilFruit") or "Không có") },
		{ "Ping", ping and (ping .. " ms") or "?" },
		{ "Người chơi trong server", #Players:GetPlayers() .. "/" .. Players.MaxPlayers },
		{ "Job ID", string.sub(game.JobId, 1, 13) .. (#game.JobId > 13 and "…" or "") },
	}
end

local function openInfo()
	clearPop()
	popTitle.Text = "Thông tin tài khoản"
	local cells = {}
	for i, row in ipairs(getInfo()) do cells[i] = popRow(row[1], i) end
	local function refresh()
		for i, row in ipairs(getInfo()) do if cells[i] then cells[i].Text = tostring(row[2]) end end
	end
	refresh()
	overlay.Visible = true
	local my = {}
	popTick = my
	task.spawn(function()
		while popTick == my and overlay.Visible do
			task.wait(1)
			pcall(refresh)
		end
	end)
end

local fpsToggleObj
local function openSettings()
	clearPop()
	popTitle.Text = "Cài đặt"
	-- cai dat don gian dung lai controls
	local function pRow(h)
		local r = new("Frame", { Parent = popBody, Size = UDim2.new(1, 0, 0, h), ZIndex = 43 }, { corner(8) })
		bind(r, "BackgroundColor3", "card")
		return r
	end
	-- hien FPS
	local r1 = pRow(38)
	label(r1, "Hiện FPS", 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 12, 0, 0), UDim2.new(0.6, 0, 1, 0)).ZIndex = 44
	local pill = new("TextButton", { Parent = r1, AutoButtonColor = false, Text = "", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.new(0, 40, 0, 22), ZIndex = 44 }, { corner(11) })
	local knob = new("Frame", { Parent = pill, AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 16, 0, 16), ZIndex = 45 }, { corner(8) })
	local function vis()
		local on = fpsRow.Visible
		pill.BackgroundColor3 = on and T.on or T.off
		knob.Position = on and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
		knob.BackgroundColor3 = on and T.knobOn or T.knobOff
	end
	vis()
	pill.MouseButton1Click:Connect(function() fpsRow.Visible = not fpsRow.Visible vis() end)
	-- kich thuoc UI
	local r2 = pRow(54)
	label(r2, "Kích thước UI", 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 12, 0, 8), UDim2.new(0.6, 0, 0, 16)).ZIndex = 44
	local v = label(r2, math.floor(userMul * 100) .. "%", 12, Enum.Font.Gotham, "mut", UDim2.new(1, -12, 0, 8), UDim2.new(0.4, 0, 0, 16), Enum.TextXAlignment.Right)
	v.AnchorPoint, v.ZIndex = Vector2.new(1, 0), 44
	local track = new("TextButton", { Parent = r2, AutoButtonColor = false, Text = "", Position = UDim2.new(0, 12, 0, 36), Size = UDim2.new(1, -24, 0, 6), ZIndex = 44 }, { corner(3) })
	track.BackgroundColor3 = T.off
	local fill = new("Frame", { Parent = track, BackgroundColor3 = T.on, BorderSizePixel = 0, ZIndex = 45 }, { corner(3) })
	local function paint() fill.Size = UDim2.new((userMul - 0.7) / 0.6, 0, 1, 0) v.Text = math.floor(userMul * 100 + 0.5) .. "%" end
	paint()
	local dragging = false
	local function fromX(x)
		local r = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		userMul = math.floor((0.7 + 0.6 * r) * 20 + 0.5) / 20
		applyScale() paint()
	end
	track.InputBegan:Connect(function(i) if isPress(i) then dragging = true fromX(i.Position.X) end end)
	UIS.InputChanged:Connect(function(i) if dragging and isMove(i) then fromX(i.Position.X) end end)
	UIS.InputEnded:Connect(function(i) if isPress(i) then dragging = false end end)
	-- phim tat
	local r3 = pRow(34)
	label(r3, "Ẩn/hiện menu: phím LeftControl hoặc nút tròn khi thu nhỏ", 11, Enum.Font.Gotham, "mut", UDim2.new(0, 12, 0, 0), UDim2.new(1, -24, 1, 0)).ZIndex = 44
	local r4 = pRow(40)
	label(r4, "Ảnh nút tròn (ID/đường dẫn)", 12, Enum.Font.GothamMedium, "text", UDim2.new(0, 12, 0, 0), UDim2.new(0.5, 0, 1, 0)).ZIndex = 44
	local tb = new("TextBox", { Parent = r4, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0.46, 0, 0, 26), Text = tostring(getgenv().VinhButtonImage or ""), PlaceholderText = "rbxassetid://...", ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 11, ZIndex = 44, TextXAlignment = Enum.TextXAlignment.Left }, { corner(8), pad(8, 0, 8, 0) })
	tb.BackgroundColor3, tb.TextColor3, tb.PlaceholderColor3 = T.bg, T.text, T.mut
	tb.FocusLost:Connect(function() getgenv().VinhButtonImage = tb.Text setButtonImage(tb.Text) end)
	overlay.Visible = true
end

local function openThemes()
	clearPop()
	popTitle.Text = "Giao diện"
	local names = { "Mono", "Graphite", "Midnight", "Crimson", "Ocean" }
	for i, n in ipairs(names) do
		local th = THEMES[n]
		local r = new("TextButton", { Parent = popBody, AutoButtonColor = false, Text = "", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = i, ZIndex = 43 }, { corner(8) })
		bind(r, "BackgroundColor3", "card")
		local sw = new("Frame", { Parent = r, Position = UDim2.new(0, 10, 0.5, -10), Size = UDim2.new(0, 20, 0, 20), BackgroundColor3 = th.on, ZIndex = 44 }, { corner(6) })
		local sw2 = new("Frame", { Parent = r, Position = UDim2.new(0, 34, 0.5, -10), Size = UDim2.new(0, 20, 0, 20), BackgroundColor3 = th.bg, ZIndex = 44 }, { corner(6), new("UIStroke", { Color = th.line, Thickness = 1 }) })
		label(r, n, 13, Enum.Font.GothamMedium, "text", UDim2.new(0, 66, 0, 0), UDim2.new(1, -80, 1, 0)).ZIndex = 44
		r.MouseButton1Click:Connect(function() setTheme(n) pcall(function() getgenv().VinhTheme = n end) end)
	end
	overlay.Visible = true
end

-- 3 nut o cuoi panel
local function sideBtn(icon, text, idx, fn)
	local w = (226 - 28 - 12) / 3
	local b = new("TextButton", { Parent = side, AutoButtonColor = false, Text = "", Position = UDim2.new(0, 14 + (idx - 1) * (w + 6), 1, -66), Size = UDim2.new(0, w, 0, 54) }, { corner(10), stroke("line", 1) })
	bind(b, "BackgroundColor3", "card")
	local ic = drawIcon(icon, b, "text", 18)
	ic.Position = UDim2.new(0.5, 0, 0, 17)
	label(b, text, 10, Enum.Font.GothamMedium, "mut", UDim2.new(0, 0, 0, 31), UDim2.new(1, 0, 0, 14), Enum.TextXAlignment.Center)
	b.MouseButton1Click:Connect(fn)
	return b
end
sideBtn("user", "Thông tin", 1, openInfo)
sideBtn("gear", "Cài đặt", 2, openSettings)
sideBtn("palette", "Giao diện", 3, openThemes)

------------------------------------------------------------------ WINDOW CONTROLS
-- Nut vuong bo goc (co the dat anh): getgenv().VinhButtonImage = "rbxassetid://ID" hoac duong dan file
local floatBtn = new("ImageButton", {
	Parent = gui, AutoButtonColor = false, Image = "", ScaleType = Enum.ScaleType.Crop, Active = true,
	Position = UDim2.new(0, 16, 0.5, -28), Size = UDim2.new(0, 56, 0, 56),
}, { corner(14), stroke("line", 1.5) })
bind(floatBtn, "BackgroundColor3", "bg")
local floatTxt = label(floatBtn, "V", 26, Enum.Font.GothamBold, "text", UDim2.new(), UDim2.new(1, 0, 1, 0), Enum.TextXAlignment.Center)
setButtonImage = function(id)
	id = tostring(id or "")
	if id == "" then floatBtn.Image = "" floatTxt.Visible = true logoImg.Visible = false logoTxt.Visible = true return end
	if id:match("^%d+$") then id = "rbxassetid://" .. id end
	if not id:match("^rbxasset") and not id:match("^https?://") and isfile and getcustomasset then
		local okf, exists = pcall(isfile, id)
		if okf and exists then
			local oka, asset = pcall(getcustomasset, id)
			if oka then id = asset end
		end
	end
	floatBtn.Image = id
	floatTxt.Visible = false
	logoImg.Image = id
	logoImg.Visible = true
	logoTxt.Visible = false
end
do -- logo hub: anh meo de thuong
	local B64 = [==[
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
]==]
	local function dec(data)
		local ok, r = pcall(function()
			if crypt and crypt.base64decode then return crypt.base64decode(data) end
			if base64_decode then return base64_decode(data) end
			if base64 and base64.decode then return base64.decode(data) end
			error("no")
		end)
		if ok and r and #r > 0 then return r end
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local map = {}
		for i = 1, 64 do map[chars:sub(i, i)] = i - 1 end
		data = data:gsub("[^%w%+/=]", "")
		local out, n = {}, 0
		for i = 1, #data, 4 do
			local a, b, c, d = map[data:sub(i, i)], map[data:sub(i + 1, i + 1)], map[data:sub(i + 2, i + 2)], map[data:sub(i + 3, i + 3)]
			if not a or not b then break end
			local v = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)
			n = n + 1 out[n] = string.char(math.floor(v / 65536) % 256)
			if c then n = n + 1 out[n] = string.char(math.floor(v / 256) % 256) end
			if d then n = n + 1 out[n] = string.char(v % 256) end
		end
		return table.concat(out)
	end
	local applied = false
	if writefile and getcustomasset then
		pcall(function()
			local path = "VinhYeager_logo.png"
			writefile(path, dec((B64:gsub("%s", ""))))
			local asset = getcustomasset(path)
			if asset and asset ~= "" then
				getgenv().VinhButtonImage = asset
				setButtonImage(asset)
				applied = true
			end
		end)
	end
end

miniAv = new("Frame", { Parent = floatBtn, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -4), Size = UDim2.new(0, 56, 0, 84), Visible = false })
local function showWindow(v) holder.Visible = v refreshAvatar() end
btnMin.MouseButton1Click:Connect(function() showWindow(false) end)
do -- keo nut di chuyen; bam nhanh = an/hien menu
	local down, moved, startPos, origin = false, false, nil, nil
	floatBtn.InputBegan:Connect(function(i)
		if isPress(i) then down, moved, startPos, origin = true, false, i.Position, floatBtn.Position end
	end)
	UIS.InputChanged:Connect(function(i)
		if down and isMove(i) then
			local d = i.Position - startPos
			if d.Magnitude > 6 then moved = true end
			if moved then floatBtn.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y) end
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if down and isPress(i) then
			down = false
			if not moved then showWindow(not holder.Visible) end
		end
	end)
end
local maxed = false
btnMax.MouseButton1Click:Connect(function() maxed = not maxed userMul = maxed and 1.15 or 1 applyScale() end)
btnClose.MouseButton1Click:Connect(function() gui:Destroy() end)
UIS.InputBegan:Connect(function(i, gp)
	if not gp and i.KeyCode == Enum.KeyCode.LeftControl then showWindow(not holder.Visible) end
end)

------------------------------------------------------------------ CHIP (Limit: nguoi choi - Ban)
local function updateChips()
	local txt = string.format("Limit: %d/%d - Bản %d", #Players:GetPlayers(), Players.MaxPlayers, seaNumber())
	for _, t in ipairs(tabs) do t.chipTxt.Text = txt end
end
task.spawn(function()
	while gui.Parent do
		pcall(updateChips)
		task.wait(3)
	end
end)


return {
	makeTab = makeTab, selectTab = selectTab, setTheme = setTheme, gui = gui, Flags = Flags, THEMES = THEMES,
	toggle = function() showWindow(not holder.Visible) end, setButtonImage = function(x) setButtonImage(x) end,
}

end)()

getgenv().VinhUI = VinhUILib

-- ============================================================
-- ================== CHO DE UI (them tab o day) ==================
-- Moi tab:  local Tab = VinhUILib.makeTab("Ten Tab", "Tieu de trang")
-- Cac muc:  Tab:AddSection("TEN MUC")
--           Tab:AddLabel("noi dung")
--           Tab:AddToggle({ Name = "Ten", Desc = "mo ta", Flag = "Khoa", Default = false, Callback = function(v) end })
--           Tab:AddSlider({ Name = "Ten", Min = 0, Max = 100, Default = 50, Callback = function(v) end })
--           Tab:AddButton({ Name = "Ten", Primary = true, Callback = function() end })
--           Tab:AddDropdown({ Name = "Ten", Options = {"A", "B"}, Default = "A", Callback = function(v) end })
--           Tab:AddBox({ Name = "Ten", Placeholder = "...", Callback = function(text) end })
-- ============================================================
local Tab = VinhUILib.makeTab("Chính", "Vinh Yeager")
Tab:AddSection("Ví dụ")
Tab:AddToggle({ Name = "Công tắc mẫu", Desc = "Chỉ là ví dụ", Flag = "Demo", Default = false, Callback = function(v) end })
-- ================== HET CHO DE UI ==================

return VinhUILib
