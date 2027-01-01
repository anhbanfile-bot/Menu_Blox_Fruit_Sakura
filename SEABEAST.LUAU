-- SAKURA SĂN BIỂN | BY PHẠM LONG
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Http = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local LP = Players.LocalPlayer

local env = (getgenv and getgenv()) or _G
if env.SakuraSeaStop then env.SakuraSeaStop() end

local FILE = "sakura_san_bien.json"
local cfg = {x = 30, y = 30, z = 30, speed = 80, jump = 120, fly = 100, hp = 35}
pcall(function()
	if isfile and isfile(FILE) then
		for k, v in pairs(Http:JSONDecode(readfile(FILE))) do cfg[k] = v end
	end
end)

local on, conns, originals, marks = {}, {}, {}, {}
local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(conns, c)
	return c
end
local function char()
	local c = LP.Character
	if not c then return end
	return c:FindFirstChildOfClass("Humanoid"), c:FindFirstChild("HumanoidRootPart")
end

---------------- GIAO DIỆN ----------------
local PINK = Color3.fromRGB(255, 130, 170)
local DARK = Color3.fromRGB(35, 22, 30)
local MID = Color3.fromRGB(60, 38, 50)

local gui = Instance.new("ScreenGui")
gui.Name = "SakuraSea"
gui.ResetOnSpawn = false
if not pcall(function() gui.Parent = gethui and gethui() or game:GetService("CoreGui") end) then
	gui.Parent = LP:WaitForChild("PlayerGui")
end

local function make(class, parent, props)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	if o:IsA("GuiObject") then make("UICorner", o, {CornerRadius = UDim.new(0, 8)}) end
	return o
end
local function button(parent, text, size, pos, color)
	return make("TextButton", parent, {Text = text, Size = size, Position = pos or UDim2.new(),
		BackgroundColor3 = color or MID, TextColor3 = Color3.new(1, 1, 1),
		Font = Enum.Font.GothamBold, TextSize = 14, BorderSizePixel = 0})
end
local function draggable(handle, target)
	local start, origin
	connect(handle.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			start, origin = i, target.Position
		end
	end)
	connect(UIS.InputChanged, function(i)
		if start and (i == start or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - start.Position
			target.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
		end
	end)
	connect(UIS.InputEnded, function(i)
		if i == start or i.UserInputType == Enum.UserInputType.MouseButton1 then start = nil end
	end)
end

local main = make("Frame", gui, {Size = UDim2.fromOffset(420, 260), Position = UDim2.new(0.5, -210, 0.5, -130),
	BackgroundColor3 = DARK, BorderSizePixel = 0})
local title = make("TextLabel", main, {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = PINK,
	Text = "🌸 SAKURA SĂN BIỂN | BY PHẠM LONG", TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.GothamBold, TextSize = 14})
draggable(title, main)

local float = button(gui, "🌸", UDim2.fromOffset(46, 46), UDim2.new(0, 12, 0.4, 0), PINK)
draggable(float, float)
connect(float.Activated, function() main.Visible = not main.Visible end)
connect(UIS.InputBegan, function(i)
	if i.KeyCode == Enum.KeyCode.F8 then main.Visible = not main.Visible end
end)

local pages = {}
local function tab(name, index)
	local page = make("ScrollingFrame", main, {Size = UDim2.new(1, -118, 1, -44), Position = UDim2.fromOffset(112, 39),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, Visible = index == 1,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y})
	make("UIListLayout", page, {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
	pages[index] = page
	local b = button(main, name, UDim2.fromOffset(100, 36), UDim2.fromOffset(6, 39 + (index - 1) * 42))
	connect(b.Activated, function()
		for i, p in ipairs(pages) do p.Visible = i == index end
	end)
	return page
end

local function toggle(page, text, key, callback)
	local b = button(page, text .. ": TẮT", UDim2.new(1, -8, 0, 34))
	local function flip()
		on[key] = not on[key]
		b.Text = text .. (on[key] and ": BẬT" or ": TẮT")
		b.BackgroundColor3 = on[key] and PINK or MID
		if callback then callback(on[key]) end
	end
	connect(b.Activated, flip)
	return flip
end

local function stepper(page, text, key, step, min, max)
	local row = make("Frame", page, {Size = UDim2.new(1, -8, 0, 34), BackgroundTransparency = 1})
	make("TextLabel", row, {Size = UDim2.new(0.4, 0, 1, 0), BackgroundTransparency = 1, Text = text,
		TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 14})
	local minus = button(row, "-", UDim2.new(0.15, 0, 1, 0), UDim2.fromScale(0.4, 0))
	local box = make("TextBox", row, {Size = UDim2.new(0.28, 0, 1, 0), Position = UDim2.fromScale(0.56, 0),
		BackgroundColor3 = MID, TextColor3 = Color3.new(1, 1, 1), Text = tostring(cfg[key]),
		Font = Enum.Font.GothamBold, TextSize = 14, ClearTextOnFocus = false})
	local plus = button(row, "+", UDim2.new(0.15, 0, 1, 0), UDim2.fromScale(0.85, 0))
	local function set(v)
		cfg[key] = math.clamp(math.floor(v or cfg[key]), min, max)
		box.Text = tostring(cfg[key])
	end
	connect(minus.Activated, function() set(cfg[key] - step) end)
	connect(plus.Activated, function() set(cfg[key] + step) end)
	connect(box.FocusLost, function() set(tonumber(box.Text)) end)
	set(cfg[key])
end

---------------- HITBOX (chỉ quái biển/NPC, không đụng người chơi) ----------------
local function targets()
	local list = {}
	for _, name in ipairs({"SeaBeasts", "Enemies"}) do
		local folder = workspace:FindFirstChild(name)
		if folder then
			for _, m in ipairs(folder:GetChildren()) do
				if m:IsA("Model") and not Players:GetPlayerFromCharacter(m) then table.insert(list, m) end
			end
		end
	end
	return list
end
local function restoreHitbox()
	for part, o in pairs(originals) do
		if part.Parent then part.Size, part.Transparency, part.CanCollide = o[1], o[2], o[3] end
	end
	table.clear(originals)
end
local function clearMarks()
	for m, h in pairs(marks) do h:Destroy(); marks[m] = nil end
end

---------------- ĐI TRÊN BIỂN ----------------
local water, waterSize
local function waterOff()
	if water and water.Parent then water.Size = waterSize end
	water = nil
end
local function waterOn()
	local map = workspace:FindFirstChild("Map")
	local p = map and map:FindFirstChild("WaterBase-Plane")
	if p and p ~= water then
		water, waterSize = p, p.Size
		p.Size = Vector3.new(waterSize.X, 112, waterSize.Z)
	end
end

---------------- CÁC TRANG ----------------
local sea = tab("Săn biển", 1)
toggle(sea, "Hitbox mod", "hitbox", function(v) if not v then restoreHitbox() end end)
toggle(sea, "Hiện khung hitbox", "show")
stepper(sea, "Trục X", "x", 5, 2, 200)
stepper(sea, "Trục Y", "y", 5, 2, 200)
stepper(sea, "Trục Z", "z", 5, 2, 200)
local save = button(sea, "💾 Lưu hitbox & thông số", UDim2.new(1, -8, 0, 34))
connect(save.Activated, function()
	local ok = writefile and pcall(writefile, FILE, Http:JSONEncode(cfg))
	save.Text = ok and "✅ Đã lưu" or "❌ Executor không hỗ trợ lưu"
	task.delay(1.5, function() save.Text = "💾 Lưu hitbox & thông số" end)
end)
toggle(sea, "Định vị quái biển", "esp", function(v) if not v then clearMarks() end end)

local move = tab("Di chuyển", 2)
toggle(move, "Đi trên biển", "water", function(v) if not v then waterOff() end end)
toggle(move, "Chạy nhanh", "run")
stepper(move, "Tốc độ", "speed", 10, 20, 300)
toggle(move, "Geppo vô hạn", "geppo")
toggle(move, "Nhảy cao", "high")
stepper(move, "Lực nhảy", "jump", 10, 50, 400)

local flyBtn
local flipFly = toggle(move, "Bay (chuột phải 2 lần)", "fly", function(v)
	flyBtn.BackgroundColor3 = v and PINK or MID
end)
stepper(move, "Tốc độ bay", "fly", 10, 30, 300)
flyBtn = button(gui, "🕊", UDim2.fromOffset(46, 46), UDim2.new(0, 12, 0.4, 54))
draggable(flyBtn, flyBtn)
connect(flyBtn.Activated, flipFly)

local lastClick = 0
connect(UIS.InputBegan, function(i, typing)
	if typing or i.UserInputType ~= Enum.UserInputType.MouseButton2 then return end
	if os.clock() - lastClick < 0.35 then flipFly(); lastClick = 0
	else lastClick = os.clock() end
end)

local boat, goBoat
local back = button(move, "⛵ Quay về thuyền", UDim2.new(1, -8, 0, 34))
connect(back.Activated, function()
	goBoat = boat ~= nil and boat.Parent ~= nil
	if not goBoat then
		back.Text = "Bạn chưa ngồi thuyền nào"
		task.delay(1.5, function() back.Text = "⛵ Quay về thuyền" end)
	end
end)

toggle(sea, "Báo quái biển", "alert")
local lowY
toggle(sea, "Máu thấp tự bay lên", "safe", function() lowY = nil end)
stepper(sea, "Mức máu %", "hp", 5, 10, 80)

local misc = tab("Khác", 3)
local Lighting = game:GetService("Lighting")
local hidden, shadows, wave = {}, nil, nil
local function hide(o)
	if (o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Smoke") or o:IsA("Fire")) and o.Enabled then
		hidden[o] = true
		o.Enabled = false
	end
end
local function lagOff()
	for o in pairs(hidden) do if o.Parent then o.Enabled = true end end
	table.clear(hidden)
	if shadows ~= nil then
		Lighting.GlobalShadows, workspace.Terrain.WaterWaveSize = shadows, wave
		shadows = nil
	end
end
toggle(misc, "Giảm lag", "lag", function(v)
	if not v then return lagOff() end
	shadows, wave = Lighting.GlobalShadows, workspace.Terrain.WaterWaveSize
	Lighting.GlobalShadows, workspace.Terrain.WaterWaveSize = false, 0
	for _, o in ipairs(workspace:GetDescendants()) do hide(o) end
end)
connect(workspace.DescendantAdded, function(o) if on.lag then hide(o) end end)
toggle(misc, "Chống AFK", "afk")
local del, armed = button(misc, "🗑 Xoá menu", UDim2.new(1, -8, 0, 34), nil, Color3.fromRGB(170, 50, 60)), false
connect(del.Activated, function()
	if armed then env.SakuraSeaStop() return end
	armed, del.Text = true, "Bấm lần nữa để xoá"
	task.delay(3, function() armed, del.Text = false, "🗑 Xoá menu" end)
end)

local fpsLabel = make("TextLabel", gui, {Size = UDim2.fromOffset(90, 26), Position = UDim2.new(1, -98, 1, -34),
	BackgroundColor3 = DARK, TextColor3 = PINK, Font = Enum.Font.GothamBold, TextSize = 14, Text = "FPS: --"})

local alert = make("TextLabel", gui, {Size = UDim2.fromOffset(240, 30), Position = UDim2.new(1, -248, 1, -70),
	BackgroundColor3 = DARK, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 13,
	Text = "", Visible = false})
local seen = setmetatable({}, {__mode = "k"})
local function checkSea(root)
	for _, m in ipairs(targets()) do
		local sea = m.Parent.Name == "SeaBeasts"
		for _, word in ipairs({"Ship", "Brigade", "Shark", "Terror", "Piranha"}) do
			if m.Name:find(word) then sea = true end
		end
		if sea and not seen[m] then
			seen[m] = true
			local d = math.floor((m:GetPivot().Position - root.Position).Magnitude)
			alert.Text, alert.Visible = "⚠ " .. m.Name .. " - " .. d .. "m", true
			task.delay(4, function() alert.Visible = false end)
		end
	end
end

---------------- VÒNG LẶP ----------------
local frames, clock, scan = 0, 0, 0
connect(RunService.Heartbeat, function(dt)
	local hum, root = char()
	if hum and root then
		local seat = hum.SeatPart
		if seat and seat:IsA("VehicleSeat") then boat = seat end
		if on.safe and hum.Health > 0 then
			local percent = hum.Health / hum.MaxHealth * 100
			if not lowY and percent < cfg.hp then
				lowY = root.Position.Y + 300
				hum.Sit = false
			elseif lowY and percent > math.min(cfg.hp + 30, 95) then
				lowY = nil
			end
		else
			lowY = nil
		end
		if lowY then
			goBoat = false
			local p = root.Position
			root.CFrame += Vector3.new(0, math.min(lowY - p.Y, 200 * dt), 0)
			root.AssemblyLinearVelocity = Vector3.zero
		elseif goBoat and boat and boat.Parent then
			hum.Sit = false
			local d = boat.Position + Vector3.new(0, 8, 0) - root.Position
			if d.Magnitude < 5 then goBoat = false
			else root.CFrame += d.Unit * math.min(d.Magnitude, 200 * dt) end
			root.AssemblyLinearVelocity = Vector3.zero
		elseif on.fly and not seat then
			local cam, dir = workspace.CurrentCamera.CFrame, hum.MoveDirection
			local flat = Vector3.new(cam.LookVector.X, 0, cam.LookVector.Z)
			if dir.Magnitude > 0 and flat.Magnitude > 0 then
				dir += Vector3.new(0, cam.LookVector.Y * dir:Dot(flat.Unit), 0)
				root.CFrame += dir * cfg.fly * dt
			end
			root.AssemblyLinearVelocity = Vector3.zero
		end
	end
	if on.run and not on.fly and hum and root and hum.MoveDirection.Magnitude > 0 then
		local extra = math.max(cfg.speed - hum.WalkSpeed, 0)
		root.CFrame += hum.MoveDirection * extra * dt
	end
	frames += 1; clock += dt; scan += dt
	if clock >= 1 then
		fpsLabel.Text = "FPS: " .. math.floor(frames / clock + 0.5)
		frames, clock = 0, 0
	end
	if scan < 0.5 then return end -- quét 2 lần/giây cho nhẹ máy
	scan = 0
	if on.water then waterOn() end
	if on.alert and root then checkSea(root) end
	if on.hitbox then
		for _, m in ipairs(targets()) do
			local p = m:FindFirstChild("HumanoidRootPart")
			if p then
				originals[p] = originals[p] or {p.Size, p.Transparency, p.CanCollide}
				p.Size = Vector3.new(cfg.x, cfg.y, cfg.z)
				p.Transparency = on.show and 0.7 or originals[p][2]
				p.CanCollide = false
			end
		end
	end
	if on.esp then
		local beasts = workspace:FindFirstChild("SeaBeasts")
		for _, m in ipairs(beasts and beasts:GetChildren() or {}) do
			if not marks[m] then marks[m] = make("Highlight", m, {FillColor = PINK}) end
		end
	end
end)

local lastJump = 0
connect(UIS.JumpRequest, function()
	local hum, root = char()
	if not (hum and root) or os.clock() - lastJump < 0.25 then return end
	local grounded = hum.FloorMaterial ~= Enum.Material.Air
	if on.geppo or (on.high and grounded) then
		lastJump = os.clock()
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
		task.defer(function()
			local v = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(v.X, on.high and cfg.jump or 60, v.Z)
		end)
	end
end)

connect(LP.Idled, function()
	if on.afk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

env.SakuraSeaStop = function()
	for _, c in ipairs(conns) do c:Disconnect() end
	table.clear(on)
	restoreHitbox(); clearMarks(); waterOff(); lagOff()
	gui:Destroy()
	env.SakuraSeaStop = nil
end
