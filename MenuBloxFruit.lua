--[[
    BF ULTRA V2 - Lightweight Blox Fruits client utility menu
    Designed for Delta Executor (client-side LuaU).

    Included:
      * Dark purple responsive menu, draggable + minimize + unload
      * One-time, batched graphics optimization with restore
      * Quick Boost and individual visual toggles
      * FPS display (sampled twice per second)
      * Visual-only FOV circle with adjustable radius
      * Manual player list (display/selection only)
      * Experimental local Water Walk platform + height slider

    Not included:
      * Silent aim / aimbot / auto-hunt / player targeting
      * Anti-cheat bypass, remote abuse, server manipulation

    Notes:
      * Client-side graphics changes may be reset by the game.
      * Local Water Walk may not replicate or be accepted by the server.
      * This script cannot guarantee FPS gains on CPU/network/server bottlenecks.
]]

if _G.BFUltraV2Cleanup then
    pcall(_G.BFUltraV2Cleanup)
end

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local alive = true
local optimizing = false
local optimized = false
local waterEnabled = false
local waterHeight = 2
local waterPlatform
local lastWaterCheck = 0
local fpsFrames, fpsElapsed, fpsValue = 0, 0, 0
local saved = {}
local connections = {}
local toggleSetters = {}
local selectedPlayerName = nil

local function connect(signal, callback)
    local c = signal:Connect(callback)
    table.insert(connections, c)
    return c
end

local function remember(obj, prop)
    if not obj or not obj.Parent then return end
    saved[obj] = saved[obj] or {}
    if saved[obj][prop] == nil then
        local ok, value = pcall(function() return obj[prop] end)
        if ok then saved[obj][prop] = value end
    end
end

local function setSaved(obj, prop, value)
    remember(obj, prop)
    pcall(function() obj[prop] = value end)
end

local function restoreGraphics()
    optimizing = false
    optimized = false
    for obj, props in pairs(saved) do
        if obj and obj.Parent then
            for prop, value in pairs(props) do
                pcall(function() obj[prop] = value end)
            end
        end
    end
    saved = {}
end

local function optimizeOne(obj)
    if not obj or not obj.Parent then return end

    if obj:IsA("BasePart") then
        setSaved(obj, "CastShadow", false)
    elseif obj:IsA("Decal") or obj:IsA("Texture") then
        setSaved(obj, "Transparency", 1)
    elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail")
        or obj:IsA("Beam") or obj:IsA("Smoke")
        or obj:IsA("Fire") or obj:IsA("Sparkles") then
        setSaved(obj, "Enabled", false)
    elseif obj:IsA("PostEffect") then
        setSaved(obj, "Enabled", false)
    elseif obj:IsA("PointLight") or obj:IsA("SpotLight")
        or obj:IsA("SurfaceLight") then
        setSaved(obj, "Shadows", false)
    end
end

local function optimizeGraphics()
    if optimizing or optimized then return end
    optimizing = true

    setSaved(Lighting, "GlobalShadows", false)
    setSaved(Lighting, "FogEnd", 1000000)

    task.spawn(function()
        local list = Workspace:GetDescendants()
        for i, obj in ipairs(list) do
            if not alive or not optimizing then
                optimizing = false
                return
            end
            optimizeOne(obj)
            if i % 160 == 0 then task.wait() end
        end

        local lightList = Lighting:GetDescendants()
        for i, obj in ipairs(lightList) do
            if not alive or not optimizing then
                optimizing = false
                return
            end
            optimizeOne(obj)
            if i % 120 == 0 then task.wait() end
        end

        optimized = true
        optimizing = false
    end)
end

-- UI helpers -----------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "BFUltraV2"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

local palette = {
    bg = Color3.fromRGB(19, 16, 29),
    panel = Color3.fromRGB(29, 24, 42),
    row = Color3.fromRGB(39, 32, 54),
    purple = Color3.fromRGB(151, 77, 205),
    purpleLight = Color3.fromRGB(194, 130, 235),
    text = Color3.fromRGB(243, 236, 250),
    muted = Color3.fromRGB(171, 158, 188),
    green = Color3.fromRGB(57, 174, 119),
    red = Color3.fromRGB(177, 67, 91),
}

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = obj
    return c
end

local function label(parent, text, size, color, font)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Text = text
    t.TextColor3 = color or palette.text
    t.Font = font or Enum.Font.Gotham
    t.TextSize = size or 12
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = parent
    return t
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(560, 390)
main.Position = UDim2.new(0.5, -280, 0.5, -195)
main.BackgroundColor3 = palette.bg
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 13)

local outline = Instance.new("UIStroke")
outline.Color = palette.purple
outline.Thickness = 1.4
outline.Parent = main

local scale = Instance.new("UIScale")
scale.Parent = main

local function updateScale()
    local camera = Workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    scale.Scale = math.clamp(math.min(viewport.X / 680, viewport.Y / 490), 0.68, 1)
end
updateScale()
if Workspace.CurrentCamera then
    connect(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), updateScale)
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 46)
header.BackgroundColor3 = Color3.fromRGB(43, 29, 61)
header.BorderSizePixel = 0
header.Parent = main
corner(header, 13)

local heading = label(header, "BF ULTRA  /  V2", 14, palette.text, Enum.Font.GothamBold)
heading.Position = UDim2.fromOffset(15, 0)
heading.Size = UDim2.new(1, -120, 1, 0)

local subtitle = label(header, "LIGHTWEIGHT CLIENT TOOLS", 8, palette.muted, Enum.Font.GothamMedium)
subtitle.Position = UDim2.fromOffset(16, 25)
subtitle.Size = UDim2.new(1, -120, 0, 13)

local function headerButton(text, x, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(29, 27)
    b.Position = UDim2.new(1, x, 0, 9)
    b.BackgroundColor3 = color
    b.Text = text
    b.TextColor3 = palette.text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.Parent = header
    corner(b, 7)
    return b
end

local minimizeButton = headerButton("—", -70, Color3.fromRGB(84, 61, 108))
local closeButton = headerButton("×", -36, palette.red)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(11, 57)
sidebar.Size = UDim2.new(0, 132, 1, -68)
sidebar.BackgroundColor3 = palette.panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main
corner(sidebar, 9)

local pageHolder = Instance.new("Frame")
pageHolder.Position = UDim2.fromOffset(153, 57)
pageHolder.Size = UDim2.new(1, -164, 1, -68)
pageHolder.BackgroundColor3 = palette.panel
pageHolder.BorderSizePixel = 0
pageHolder.Parent = main
corner(pageHolder, 9)

local pages = {}
local tabButtons = {}
local currentTab = "Dashboard"

local function newPage(name)
    local scroll = Instance.new("ScrollingFrame")
    scroll.Name = name
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = palette.purpleLight
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.CanvasSize = UDim2.new()
    scroll.Visible = name == currentTab
    scroll.Parent = pageHolder

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 11)
    pad.PaddingBottom = UDim.new(0, 12)
    pad.PaddingLeft = UDim.new(0, 11)
    pad.PaddingRight = UDim.new(0, 11)
    pad.Parent = scroll

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 8)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = scroll

    pages[name] = scroll
    return scroll
end

local dashboard = newPage("Dashboard")
local performance = newPage("Performance")
local movement = newPage("Movement")
local visual = newPage("Visual")
local playersPage = newPage("Players")
local settings = newPage("Settings")

local tabNames = {"Dashboard", "Performance", "Movement", "Visual", "Players", "Settings"}
local tabLabels = {
    Dashboard = "⌂   Home",
    Performance = "ϟ   Performance",
    Movement = "↟   Movement",
    Visual = "◉   Visual",
    Players = "♙   Players",
    Settings = "⚙   Settings",
}

local function switchTab(name)
    currentTab = name
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    for pageName, button in pairs(tabButtons) do
        button.BackgroundColor3 = pageName == name and palette.purple or palette.row
    end
end

for index, name in ipairs(tabNames) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -12, 0, 39)
    b.Position = UDim2.fromOffset(6, 8 + (index - 1) * 45)
    b.BackgroundColor3 = name == currentTab and palette.purple or palette.row
    b.Text = tabLabels[name]
    b.TextColor3 = palette.text
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 11
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Parent = sidebar
    corner(b, 7)
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 9)
    pad.Parent = b
    tabButtons[name] = b
    b.Activated:Connect(function() switchTab(name) end)
end

local function section(parent, text)
    local t = label(parent, text, 11, palette.purpleLight, Enum.Font.GothamBold)
    t.Size = UDim2.new(1, 0, 0, 22)
    return t
end

local function makeRow(parent, text, height)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, height or 43)
    holder.BackgroundColor3 = palette.row
    holder.BorderSizePixel = 0
    holder.Parent = parent
    corner(holder, 7)

    local t = label(holder, text, 11, palette.text)
    t.Position = UDim2.fromOffset(10, 0)
    t.Size = UDim2.new(1, -112, 1, 0)
    return holder
end

local function makeAction(parent, text, buttonText, callback, buttonColor)
    local holder = makeRow(parent, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(91, 28)
    b.Position = UDim2.new(1, -99, 0.5, -14)
    b.BackgroundColor3 = buttonColor or palette.purple
    b.Text = buttonText
    b.TextColor3 = palette.text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = holder
    corner(b, 6)
    b.Activated:Connect(callback)
    return b
end

local function makeToggle(parent, text, initial, callback)
    local holder = makeRow(parent, text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(48, 25)
    b.Position = UDim2.new(1, -57, 0.5, -12)
    b.TextColor3 = palette.text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 9
    b.Parent = holder
    corner(b, 6)

    local state = initial == true
    local function set(value, silent)
        state = value == true
        b.Text = state and "ON" or "OFF"
        b.BackgroundColor3 = state and palette.green or Color3.fromRGB(83, 75, 95)
        if not silent then callback(state) end
    end
    b.Activated:Connect(function() set(not state) end)
    set(state, true)
    toggleSetters[text] = set
    return set, function() return state end
end

local function makeSlider(parent, text, minValue, maxValue, initial, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 65)
    holder.BackgroundColor3 = palette.row
    holder.BorderSizePixel = 0
    holder.Parent = parent
    corner(holder, 7)

    local valueLabel = label(holder, "", 10, palette.text)
    valueLabel.Position = UDim2.fromOffset(10, 5)
    valueLabel.Size = UDim2.new(1, -20, 0, 18)

    local bar = Instance.new("Frame")
    bar.Position = UDim2.new(0, 10, 0, 39)
    bar.Size = UDim2.new(1, -20, 0, 6)
    bar.BackgroundColor3 = Color3.fromRGB(77, 67, 91)
    bar.BorderSizePixel = 0
    bar.Parent = holder
    corner(bar, 4)

    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = palette.purpleLight
    fill.BorderSizePixel = 0
    fill.Parent = bar
    corner(fill, 4)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(14, 14)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.BackgroundColor3 = palette.text
    knob.BorderSizePixel = 0
    knob.Parent = bar
    corner(knob, 10)

    local value = initial
    local dragging = false
    local function setValue(v)
        value = math.clamp(v, minValue, maxValue)
        local alpha = (value - minValue) / (maxValue - minValue)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        local shown = math.floor(value * 10 + 0.5) / 10
        valueLabel.Text = text .. "   •   " .. tostring(shown)
        callback(value)
    end
    local function updateFromX(x)
        local width = math.max(bar.AbsoluteSize.X, 1)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / width, 0, 1)
        setValue(minValue + alpha * (maxValue - minValue))
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromX(input.Position.X)
        end
    end)
    connect(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromX(input.Position.X)
        end
    end)
    connect(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    setValue(initial)
    return function() return value end
end

-- Dashboard ------------------------------------------------------------------
section(dashboard, "LIVE STATUS")
local fpsRow = makeRow(dashboard, "Client FPS")
local fpsText = label(fpsRow, "--", 13, palette.green, Enum.Font.GothamBold)
fpsText.Size = UDim2.fromOffset(90, 43)
fpsText.Position = UDim2.new(1, -98, 0, 0)
fpsText.TextXAlignment = Enum.TextXAlignment.Center

local boostRow = makeRow(dashboard, "Graphics profile")
local boostText = label(boostRow, "DEFAULT", 10, palette.muted, Enum.Font.GothamBold)
boostText.Size = UDim2.fromOffset(90, 43)
boostText.Position = UDim2.new(1, -98, 0, 0)
boostText.TextXAlignment = Enum.TextXAlignment.Center

section(dashboard, "ONE-TAP")
makeAction(dashboard, "Apply lightweight graphics", "QUICK BOOST", function()
    optimizeGraphics()
    boostText.Text = "OPTIMIZING"
    task.spawn(function()
        while alive and optimizing do task.wait(0.2) end
        if alive and optimized then boostText.Text = "BOOST ON" end
    end)
end, palette.green)
makeAction(dashboard, "Restore saved visual settings", "RESTORE", function()
    restoreGraphics()
    boostText.Text = "DEFAULT"
end, Color3.fromRGB(102, 75, 139))

local hint = label(dashboard,
    "Tip: Quick Boost scans once in small batches. Avoid repeatedly toggling it.",
    9, palette.muted)
hint.Size = UDim2.new(1, -4, 0, 32)
hint.TextWrapped = true

-- Performance ----------------------------------------------------------------
section(performance, "GRAPHICS OPTIMIZATION")
makeToggle(performance, "Ultra Anti-Lag", false, function(on)
    if on then
        optimizeGraphics()
        boostText.Text = "OPTIMIZING"
    else
        restoreGraphics()
        boostText.Text = "DEFAULT"
    end
end)
makeToggle(performance, "Disable 3D rendering", false, function(on)
    pcall(function() RunService:Set3dRenderingEnabled(not on) end)
end)
makeAction(performance, "Restore all changed properties", "RESTORE", function()
    restoreGraphics()
    local setter = toggleSetters["Ultra Anti-Lag"]
    if setter then setter(false, true) end
    boostText.Text = "DEFAULT"
end)

local perfNote = label(performance,
    "This changes client-side visuals only. It does not change network quality or server performance.",
    9, palette.muted)
perfNote.Size = UDim2.new(1, -4, 0, 38)
perfNote.TextWrapped = true

-- Movement / Water Walk ------------------------------------------------------
section(movement, "EXPERIMENTAL WATER WALK")
makeToggle(movement, "Water Walk", false, function(on)
    waterEnabled = on
    if not on and waterPlatform then
        waterPlatform:Destroy()
        waterPlatform = nil
    end
end)
makeSlider(movement, "Platform height above water", 0.5, 12, waterHeight, function(value)
    waterHeight = value
end)
local waterNote = label(movement,
    "A transparent local platform is placed only when water is detected below your character. Server collision may not replicate.",
    9, palette.muted)
waterNote.Size = UDim2.new(1, -4, 0, 48)
waterNote.TextWrapped = true

-- Visual / FOV ----------------------------------------------------------------
section(visual, "VISUAL FOV INDICATOR")
local fovCircle = Instance.new("Frame")
fovCircle.Name = "VisualFOVCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.fromScale(0.5, 0.5)
fovCircle.Size = UDim2.fromOffset(220, 220)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.Parent = gui
local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovCircle
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = palette.purpleLight
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.15
fovStroke.Parent = fovCircle

makeToggle(visual, "Show FOV circle (visual only)", false, function(on)
    fovCircle.Visible = on
end)
makeSlider(visual, "FOV circle diameter", 60, 600, 220, function(value)
    fovCircle.Size = UDim2.fromOffset(value, value)
end)
local fovNote = label(visual,
    "This is only a screen overlay for visual reference. It does not aim at or select targets.",
    9, palette.muted)
fovNote.Size = UDim2.new(1, -4, 0, 38)
fovNote.TextWrapped = true

-- Players list: manual display only -----------------------------------------
section(playersPage, "PLAYER LIST  /  MANUAL REFRESH")
local selectedLabel = label(playersPage, "Selected: none", 10, palette.muted)
selectedLabel.Size = UDim2.new(1, 0, 0, 22)

local listFrame = Instance.new("Frame")
listFrame.Size = UDim2.new(1, 0, 0, 155)
listFrame.BackgroundTransparency = 1
listFrame.Parent = playersPage

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 5)
listLayout.Parent = listFrame

local function refreshPlayers()
    for _, child in ipairs(listFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, -4, 0, 30)
            b.BackgroundColor3 = palette.row
            b.Text = player.DisplayName .. "  (@" .. player.Name .. ")"
            b.TextColor3 = palette.text
            b.Font = Enum.Font.Gotham
            b.TextSize = 10
            b.Parent = listFrame
            corner(b, 6)
            b.Activated:Connect(function()
                selectedPlayerName = player.Name
                selectedLabel.Text = "Selected: " .. player.DisplayName
            end)
        end
    end
end
makeAction(playersPage, "Update visible player list", "REFRESH", refreshPlayers)
refreshPlayers()

-- Settings -------------------------------------------------------------------
section(settings, "MENU SETTINGS")
makeAction(settings, "Minimize the menu", "MINIMIZE", function()
    sidebar.Visible = false
    pageHolder.Visible = false
    main.Size = UDim2.fromOffset(250, 46)
end)
makeAction(settings, "Unload and restore", "UNLOAD", function()
    if _G.BFUltraV2Cleanup then _G.BFUltraV2Cleanup() end
end, palette.red)

-- Drag window with mouse or touch --------------------------------------------
do
    local dragging = false
    local dragStart, startPosition, activeInput
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = main.Position
            activeInput = input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
        end
    end)
    connect(UserInputService.InputChanged, function(input)
        if dragging and input == activeInput then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

local minimized = false
minimizeButton.Activated:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    pageHolder.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(250, 46) or UDim2.fromOffset(560, 390)
end)

closeButton.Activated:Connect(function()
    if _G.BFUltraV2Cleanup then _G.BFUltraV2Cleanup() end
end)

-- Low-frequency FPS counter --------------------------------------------------
connect(RunService.RenderStepped, function(dt)
    if not alive then return end
    fpsFrames += 1
    fpsElapsed += dt
    if fpsElapsed >= 0.5 then
        fpsValue = math.floor(fpsFrames / fpsElapsed + 0.5)
        fpsText.Text = tostring(fpsValue) .. " FPS"
        fpsFrames = 0
        fpsElapsed = 0
    end
end)

-- Throttled experimental water platform -------------------------------------
connect(RunService.Heartbeat, function()
    if not alive or not waterEnabled then return end
    local now = os.clock()
    if now - lastWaterCheck < 0.15 then return end
    lastWaterCheck = now

    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character, waterPlatform}
    params.IgnoreWater = false

    local result = Workspace:Raycast(root.Position, Vector3.new(0, -350, 0), params)
    if result and result.Material == Enum.Material.Water then
        if not waterPlatform then
            waterPlatform = Instance.new("Part")
            waterPlatform.Name = "BFUltra_LocalWaterPlatform"
            waterPlatform.Size = Vector3.new(13, 0.8, 13)
            waterPlatform.Anchored = true
            waterPlatform.Transparency = 1
            waterPlatform.CanCollide = true
            waterPlatform.CanTouch = false
            waterPlatform.CanQuery = false
            waterPlatform.Parent = Workspace
        end
        waterPlatform.CFrame = CFrame.new(
            root.Position.X,
            result.Position.Y + waterHeight,
            root.Position.Z
        )
    elseif waterPlatform then
        waterPlatform:Destroy()
        waterPlatform = nil
    end
end)

local function cleanup()
    if not alive then return end
    alive = false
    optimizing = false
    optimized = false
    waterEnabled = false

    for _, c in ipairs(connections) do
        pcall(function() c:Disconnect() end)
    end
    connections = {}

    if waterPlatform then
        pcall(function() waterPlatform:Destroy() end)
        waterPlatform = nil
    end

    restoreGraphics()
    pcall(function() RunService:Set3dRenderingEnabled(true) end)
    pcall(function() gui:Destroy() end)
    _G.BFUltraV2Cleanup = nil
end

_G.BFUltraV2Cleanup = cleanup
