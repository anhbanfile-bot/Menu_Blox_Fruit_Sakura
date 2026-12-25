--[[ 
    PHAM LONG • SAKURA BLOX FRUITS HUB
    Gộp 5 module gốc: PvP / Săn biển / Visual / Farm / Misc
    Giao diện điều hướng trái • Floating button • F8 • Sakura greeting

    LƯU Ý:
    - Các hàm xử lý, Config, slider, dropdown, popup và vòng lặp chức năng
      được giữ từ 5 file gốc.
    - Các nút Xóa/Close/F8 riêng của từng giao diện con được ẩn/vô hiệu hóa
      để chỉ còn một bộ điều khiển menu chung.
]]

--====================================================
-- 0. SAKURA HUB SHELL (giao diện dùng chung)
--====================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local HubPlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function getHubParent()
    local ok, result = pcall(function()
        if typeof(gethui) == "function" then
            return gethui()
        end
        return game:GetService("CoreGui")
    end)
    if ok and result then
        return result
    end
    return HubPlayerGui
end

local HubParent = getHubParent()
local HUB_GUI_NAME = "PhamLong_Sakura_BloxFruitHub"

local oldHub = HubParent:FindFirstChild(HUB_GUI_NAME)
if oldHub then
    oldHub:Destroy()
end
local oldPlayerHub = HubPlayerGui:FindFirstChild(HUB_GUI_NAME)
if oldPlayerHub then
    oldPlayerHub:Destroy()
end

local SAKURA_IMAGE = "rbxassetid://140591008215259"
local FLOAT_IMAGE = "rbxassetid://121077822556232"

local HubGui = Instance.new("ScreenGui")
HubGui.Name = HUB_GUI_NAME
HubGui.ResetOnSpawn = false
HubGui.IgnoreGuiInset = true
HubGui.DisplayOrder = 900000
HubGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
HubGui.Parent = HubParent

local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(900, 650)
local sidebarWidth = math.clamp(math.floor(viewport.X * 0.21), 76, 126)

local HubFrame = Instance.new("Frame")
HubFrame.Name = "SakuraMain"
HubFrame.AnchorPoint = Vector2.new(0.5, 0.5)
HubFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
HubFrame.Size = UDim2.new(0.96, 0, 0.84, 0)
HubFrame.BackgroundColor3 = Color3.fromRGB(25, 14, 27)
HubFrame.BackgroundTransparency = 0.04
HubFrame.BorderSizePixel = 0
HubFrame.ClipsDescendants = true
HubFrame.Visible = false
HubFrame.Parent = HubGui
Instance.new("UICorner", HubFrame).CornerRadius = UDim.new(0, 15)

local HubConstraint = Instance.new("UISizeConstraint")
HubConstraint.MinSize = Vector2.new(280, 340)
HubConstraint.MaxSize = Vector2.new(940, 720)
HubConstraint.Parent = HubFrame

local HubStroke = Instance.new("UIStroke")
HubStroke.Color = Color3.fromRGB(245, 139, 190)
HubStroke.Thickness = 1.7
HubStroke.Transparency = 0.12
HubStroke.Parent = HubFrame

local HubHeader = Instance.new("Frame")
HubHeader.Name = "HubHeader"
HubHeader.Size = UDim2.new(1, 0, 0, 44)
HubHeader.BackgroundColor3 = Color3.fromRGB(54, 25, 49)
HubHeader.BorderSizePixel = 0
HubHeader.Parent = HubFrame
Instance.new("UICorner", HubHeader).CornerRadius = UDim.new(0, 14)

local HeaderAccent = Instance.new("Frame")
HeaderAccent.Size = UDim2.new(0, 4, 0, 24)
HeaderAccent.Position = UDim2.new(0, 12, 0.5, -12)
HeaderAccent.BackgroundColor3 = Color3.fromRGB(255, 165, 205)
HeaderAccent.BorderSizePixel = 0
HeaderAccent.Parent = HubHeader
Instance.new("UICorner", HeaderAccent).CornerRadius = UDim.new(1, 0)

local HubTitle = Instance.new("TextLabel")
HubTitle.BackgroundTransparency = 1
HubTitle.Position = UDim2.new(0, 24, 0, 0)
HubTitle.Size = UDim2.new(1, -104, 1, 0)
HubTitle.Font = Enum.Font.GothamBold
HubTitle.Text = "PHẠM LONG  •  SAKURA HUB"
HubTitle.TextColor3 = Color3.fromRGB(255, 225, 239)
HubTitle.TextSize = 14
HubTitle.TextXAlignment = Enum.TextXAlignment.Left
HubTitle.Parent = HubHeader

local HubHideButton = Instance.new("TextButton")
HubHideButton.Size = UDim2.new(0, 48, 0, 26)
HubHideButton.Position = UDim2.new(1, -104, 0.5, -13)
HubHideButton.BackgroundColor3 = Color3.fromRGB(117, 49, 83)
HubHideButton.Text = "ẨN"
HubHideButton.TextColor3 = Color3.fromRGB(255, 245, 250)
HubHideButton.Font = Enum.Font.GothamBold
HubHideButton.TextSize = 11
HubHideButton.AutoButtonColor = true
HubHideButton.Parent = HubHeader
Instance.new("UICorner", HubHideButton).CornerRadius = UDim.new(0, 7)

local HubDeleteButton = Instance.new("TextButton")
HubDeleteButton.Name = "DeleteHubButton"
HubDeleteButton.Size = UDim2.new(0, 44, 0, 26)
HubDeleteButton.Position = UDim2.new(1, -52, 0.5, -13)
HubDeleteButton.BackgroundColor3 = Color3.fromRGB(190, 54, 75)
HubDeleteButton.Text = "XÓA"
HubDeleteButton.TextColor3 = Color3.fromRGB(255, 255, 255)
HubDeleteButton.Font = Enum.Font.GothamBold
HubDeleteButton.TextSize = 10
HubDeleteButton.Parent = HubHeader
Instance.new("UICorner", HubDeleteButton).CornerRadius = UDim.new(0, 7)
HubDeleteButton.MouseButton1Click:Connect(function()
    if HubGui and HubGui.Parent then HubGui:Destroy() end
end)

local Sidebar = Instance.new("Frame")
Sidebar.Name = "LeftNavigation"
Sidebar.Position = UDim2.new(0, 9, 0, 53)
Sidebar.Size = UDim2.new(0, sidebarWidth, 1, -62)
Sidebar.BackgroundColor3 = Color3.fromRGB(38, 21, 39)
Sidebar.BackgroundTransparency = 0.10
Sidebar.BorderSizePixel = 0
Sidebar.Parent = HubFrame
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SidebarTitle = Instance.new("TextLabel")
SidebarTitle.BackgroundTransparency = 1
SidebarTitle.Position = UDim2.new(0, 7, 0, 7)
SidebarTitle.Size = UDim2.new(1, -14, 0, 26)
SidebarTitle.Text = "DANH MỤC"
SidebarTitle.TextColor3 = Color3.fromRGB(255, 177, 211)
SidebarTitle.Font = Enum.Font.GothamBold
SidebarTitle.TextSize = 10
SidebarTitle.Parent = Sidebar

local PageHost = Instance.new("Frame")
PageHost.Name = "PageHost"
PageHost.Position = UDim2.new(0, sidebarWidth + 18, 0, 53)
PageHost.Size = UDim2.new(1, -(sidebarWidth + 27), 1, -62)
PageHost.BackgroundColor3 = Color3.fromRGB(25, 14, 27)
PageHost.BackgroundTransparency = 0.12
PageHost.BorderSizePixel = 0
PageHost.ClipsDescendants = true
PageHost.Parent = HubFrame
Instance.new("UICorner", PageHost).CornerRadius = UDim.new(0, 10)

local SakuraBackground = Instance.new("ImageLabel")
SakuraBackground.Name = "SakuraBackground"
SakuraBackground.BackgroundTransparency = 1
SakuraBackground.Size = UDim2.new(1, 0, 1, 0)
SakuraBackground.Position = UDim2.new(0, 0, 0, 0)
SakuraBackground.Image = SAKURA_IMAGE
SakuraBackground.ImageTransparency = 0.48
SakuraBackground.ScaleType = Enum.ScaleType.Crop
SakuraBackground.Parent = PageHost

local HubPages = {}
local pageNames = {
    {Key = "Farm", Label = "🌾  Farm"},
    {Key = "PVP", Label = "⚔  PvP"},
    {Key = "Sea", Label = "🌊  Săn biển"},
    {Key = "Visual", Label = "🌸  Visual"},
    {Key = "Misc", Label = "⚙  Boost / Misc"},
}

for index, info in ipairs(pageNames) do
    local page = Instance.new("Frame")
    page.Name = info.Key .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Position = UDim2.new(0, 0, 0, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.Visible = index == 1
    page.ClipsDescendants = true
    page.Parent = PageHost
    HubPages[info.Key] = page
end

local selectedPage = "PVP"
local navButtons = {}

local function selectHubPage(pageKey)
    selectedPage = pageKey
    for key, page in pairs(HubPages) do
        page.Visible = key == pageKey
    end
    for key, button in pairs(navButtons) do
        local active = key == pageKey
        button.BackgroundColor3 = active and Color3.fromRGB(177, 74, 125) or Color3.fromRGB(61, 35, 62)
        button.TextColor3 = active and Color3.fromRGB(255, 245, 250) or Color3.fromRGB(231, 197, 216)
        local outline = button:FindFirstChildOfClass("UIStroke")
        if outline then
            outline.Transparency = active and 0.05 or 0.60
        end
    end
end

for index, info in ipairs(pageNames) do
    local button = Instance.new("TextButton")
    button.Name = info.Key .. "Tab"
    button.Position = UDim2.new(0, 7, 0, 38 + (index - 1) * 47)
    button.Size = UDim2.new(1, -14, 0, 39)
    button.BackgroundColor3 = index == 1 and Color3.fromRGB(177, 74, 125) or Color3.fromRGB(61, 35, 62)
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Text = info.Label
    button.TextColor3 = index == 1 and Color3.fromRGB(255, 245, 250) or Color3.fromRGB(231, 197, 216)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 11
    button.TextWrapped = true
    button.Parent = Sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(255, 166, 205)
    outline.Thickness = 1
    outline.Transparency = index == 1 and 0.05 or 0.60
    outline.Parent = button
    navButtons[info.Key] = button
    button.MouseButton1Click:Connect(function()
        selectHubPage(info.Key)
    end)
end

local SidebarHint = Instance.new("TextLabel")
SidebarHint.BackgroundTransparency = 1
SidebarHint.AnchorPoint = Vector2.new(0.5, 1)
SidebarHint.Position = UDim2.new(0.5, 0, 1, -7)
SidebarHint.Size = UDim2.new(1, -12, 0, 30)
SidebarHint.Text = "F8  •  ẨN / HIỆN"
SidebarHint.TextColor3 = Color3.fromRGB(208, 159, 188)
SidebarHint.Font = Enum.Font.Gotham
SidebarHint.TextSize = 9
SidebarHint.TextWrapped = true
SidebarHint.Parent = Sidebar

local function setPageFrame(frame)
    frame.AnchorPoint = Vector2.new(0, 0)
    frame.Position = UDim2.new(0, 0, 0, 0)
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.Active = false
    frame.Draggable = false
    frame.BackgroundColor3 = Color3.fromRGB(39, 21, 38)
    frame.BackgroundTransparency = 0.18
    local stroke = frame:FindFirstChildOfClass("UIStroke")
    if stroke then
        stroke.Color = Color3.fromRGB(237, 131, 183)
        stroke.Transparency = 0.22
    end
end

-- Floating button: bấm để mở/ẩn menu, có thể kéo bằng chuột hoặc cảm ứng.
local FloatingButton = Instance.new("ImageButton")
FloatingButton.Name = "SakuraFloatingButton"
FloatingButton.Size = UDim2.new(0, 56, 0, 56)
FloatingButton.Position = UDim2.new(0, 16, 0.62, 0)
FloatingButton.BackgroundColor3 = Color3.fromRGB(68, 29, 57)
FloatingButton.BackgroundTransparency = 0.08
FloatingButton.Image = FLOAT_IMAGE
FloatingButton.ScaleType = Enum.ScaleType.Crop
FloatingButton.AutoButtonColor = true
FloatingButton.Active = true
FloatingButton.ZIndex = 80
FloatingButton.Parent = HubGui
Instance.new("UICorner", FloatingButton).CornerRadius = UDim.new(1, 0)
local floatingStroke = Instance.new("UIStroke")
floatingStroke.Color = Color3.fromRGB(255, 164, 205)
floatingStroke.Thickness = 2
floatingStroke.Parent = FloatingButton
floatingStroke.ZIndex = 81

local GreetingShown = _G.__PhamLongSakuraGreetingShown == true

local Splash = Instance.new("Frame")
Splash.Name = "FirstOpenGreeting"
Splash.Size = UDim2.new(1, 0, 1, 0)
Splash.Position = UDim2.new(0, 0, 0, 0)
Splash.BackgroundColor3 = Color3.fromRGB(34, 13, 31)
Splash.BackgroundTransparency = 0.10
Splash.Visible = false
Splash.ZIndex = 60
Splash.Parent = HubFrame
Instance.new("UICorner", Splash).CornerRadius = UDim.new(0, 14)

local SplashImage = Instance.new("ImageLabel")
SplashImage.BackgroundTransparency = 1
SplashImage.AnchorPoint = Vector2.new(0.5, 0.5)
SplashImage.Position = UDim2.new(0.5, 0, 0.43, 0)
SplashImage.Size = UDim2.new(0.58, 0, 0.62, 0)
SplashImage.Image = SAKURA_IMAGE
SplashImage.ImageTransparency = 0.28
SplashImage.ScaleType = Enum.ScaleType.Fit
SplashImage.ZIndex = 61
SplashImage.Parent = Splash

local GreetingText = Instance.new("TextLabel")
GreetingText.BackgroundTransparency = 1
GreetingText.AnchorPoint = Vector2.new(0.5, 0.5)
GreetingText.Position = UDim2.new(0.5, 0, 0.78, 0)
GreetingText.Size = UDim2.new(0.9, 0, 0, 50)
GreetingText.Font = Enum.Font.GothamBlack
GreetingText.Text = "XIN CHÀO  •  BY PHẠM LONG"
GreetingText.TextColor3 = Color3.fromRGB(255, 225, 240)
GreetingText.TextStrokeTransparency = 0.35
GreetingText.TextStrokeColor3 = Color3.fromRGB(106, 32, 77)
GreetingText.TextSize = 21
GreetingText.TextWrapped = true
GreetingText.ZIndex = 62
GreetingText.Parent = Splash

local GreetingSubText = Instance.new("TextLabel")
GreetingSubText.BackgroundTransparency = 1
GreetingSubText.AnchorPoint = Vector2.new(0.5, 0.5)
GreetingSubText.Position = UDim2.new(0.5, 0, 0.87, 0)
GreetingSubText.Size = UDim2.new(0.9, 0, 0, 24)
GreetingSubText.Font = Enum.Font.GothamMedium
GreetingSubText.Text = "SAKURA EDITION"
GreetingSubText.TextColor3 = Color3.fromRGB(255, 172, 210)
GreetingSubText.TextSize = 11
GreetingSubText.ZIndex = 62
GreetingSubText.Parent = Splash

local function playFirstGreeting()
    if GreetingShown then
        return
    end
    GreetingShown = true
    _G.__PhamLongSakuraGreetingShown = true

    Splash.Visible = true
    Splash.BackgroundTransparency = 0.10
    SplashImage.ImageTransparency = 1
    GreetingText.TextTransparency = 1
    GreetingText.TextStrokeTransparency = 1
    GreetingSubText.TextTransparency = 1

    TweenService:Create(SplashImage, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0.28
    }):Play()
    TweenService:Create(GreetingText, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0,
        TextStrokeTransparency = 0.35
    }):Play()
    TweenService:Create(GreetingSubText, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    }):Play()

    task.delay(1.35, function()
        if not Splash or not Splash.Parent then return end
        local fadeInfo = TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TweenService:Create(Splash, fadeInfo, {BackgroundTransparency = 1}):Play()
        TweenService:Create(SplashImage, fadeInfo, {ImageTransparency = 1}):Play()
        TweenService:Create(GreetingText, fadeInfo, {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
        TweenService:Create(GreetingSubText, fadeInfo, {TextTransparency = 1}):Play()
        task.delay(1.0, function()
            if Splash and Splash.Parent then
                Splash.Visible = false
            end
        end)
    end)
end

local function setHubVisible(visible)
    HubFrame.Visible = visible
    if visible then
        playFirstGreeting()
    end
end

local function toggleHub()
    setHubVisible(not HubFrame.Visible)
end

HubHideButton.MouseButton1Click:Connect(function()
    setHubVisible(false)
end)

local floatingDragging = false
local floatingDragMoved = false
local floatingDragStart = nil
local floatingStartPos = nil

FloatingButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        floatingDragging = true
        floatingDragMoved = false
        floatingDragStart = input.Position
        floatingStartPos = FloatingButton.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not floatingDragging or not floatingDragStart or not floatingStartPos then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - floatingDragStart
        if delta.Magnitude > 6 then
            floatingDragMoved = true
        end
        FloatingButton.Position = UDim2.new(
            floatingStartPos.X.Scale, floatingStartPos.X.Offset + delta.X,
            floatingStartPos.Y.Scale, floatingStartPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        floatingDragging = false
    end
end)

FloatingButton.Activated:Connect(function()
    if floatingDragMoved then
        floatingDragMoved = false
        return
    end
    toggleHub()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.F8 then
        toggleHub()
    end
end)

--====================================================
-- 1. PVP MODULE
--====================================================
do


-- [[ BLOX FRUITS PVP HUB - DELTA V10 ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local function getUiParent()
    local ok, ui = pcall(function()
        if gethui then
            return gethui()
        end
        return game:GetService("CoreGui")
    end)
    if ok and ui then
        return ui
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local UiParent = getUiParent()

for _, name in ipairs({"BF_PvPHub_UI", "BF_PvPHub_Delta"}) do
    local old = UiParent:FindFirstChild(name)
    if old then old:Destroy() end
    local pGui = LocalPlayer:FindFirstChild("PlayerGui")
    if pGui and pGui:FindFirstChild(name) then
        pGui[name]:Destroy()
    end
end

-- [[ CẤU HÌNH ]] --
local Config = {
    SilentAim = false,         -- 1. Aimbot khi giữ chuột trái (trong vòng FOV)
    FovRadius = 150,           -- Bán kính vòng FOV (pixels)
    ShowFovCircle = true,      -- Hiện vòng FOV
    HoverAboveEnemy = false,   -- 2. Bay trên đầu địch (xuyên tường)
    HoverHeight = 25,          -- Độ cao bay trên đầu (tối đa 150 studs)
    RunSpeedEnabled = false,   -- 3a. Bật/tắt chạy nhanh
    RunSpeed = 200,            -- Tốc độ chạy (200 - 500)
    FlySpeedEnabled = false,   -- 3b. Bật/tắt tốc độ bay
    FlySpeed = 170,            -- Tốc độ bay (100 - 300)
    InfiniteJump = false,      -- 4. Nhảy vô hạn
    AutoHuntPlayer = false,    -- 5. Tìm người đánh (bay xuyên tường từ từ tới)
    SafeEvadePvP = false,      -- 6. Né PvP (bay xuyên tường lên cao liên tục)
    SelectedTargetName = ""    -- Tên người chơi được chọn
}

local Connections = {}
local DefaultWalkSpeed = 16
local CachedTarget = nil
local LastTargetScan = 0
local IsHoldingLeftClick = false
local LockedAimTarget = nil
local LockedAimRoot = nil

local function getCharacter()
    return LocalPlayer.Character
end

local function getRoot()
    local char = getCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local char = getCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

do
    local hum = getHumanoid()
    if hum then
        DefaultWalkSpeed = hum.WalkSpeed
    end
end

local function getFlyMoveSpeed()
    if Config.FlySpeedEnabled then
        return math.clamp(Config.FlySpeed, 100, 300)
    end
    return 170
end

-- [[ GIAO DIỆN CHÍNH ]] --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BF_PvPHub_Delta"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = UiParent

local FovCircle = Instance.new("Frame")
FovCircle.Name = "AimbotFovCircle"
FovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FovCircle.Size = UDim2.new(0, Config.FovRadius * 2, 0, Config.FovRadius * 2)
FovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FovCircle.BackgroundTransparency = 1
FovCircle.Visible = false
FovCircle.Parent = ScreenGui

local FovCorner = Instance.new("UICorner")
FovCorner.CornerRadius = UDim.new(1, 0)
FovCorner.Parent = FovCircle

local FovStroke = Instance.new("UIStroke")
FovStroke.Color = Color3.fromRGB(90, 210, 255)
FovStroke.Thickness = 1.8
FovStroke.Transparency = 0.2
FovStroke.Parent = FovCircle

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 386, 0, 470)
MainFrame.Position = UDim2.new(0.5, -193, 0.5, -235)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 19, 27)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = HubPages.PVP
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)
setPageFrame(MainFrame)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(52, 62, 86)
MainStroke.Thickness = 1
MainStroke.Transparency = 0.35
MainStroke.Parent = MainFrame
setPageFrame(MainFrame)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(24, 29, 41)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local AccentBar = Instance.new("Frame")
AccentBar.Size = UDim2.new(0, 4, 0, 18)
AccentBar.Position = UDim2.new(0, 12, 0.5, -9)
AccentBar.BackgroundColor3 = Color3.fromRGB(78, 175, 255)
AccentBar.BorderSizePixel = 0
AccentBar.Parent = Header
Instance.new("UICorner", AccentBar).CornerRadius = UDim.new(1, 0)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -134, 1, 0)
Title.Position = UDim2.new(0, 24, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "BLOX FRUITS PVP  •  DELTA V10"
Title.TextColor3 = Color3.fromRGB(242, 247, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -104, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(42, 50, 68)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(240, 245, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
MinBtn.Parent = Header
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local DestroyBtn = Instance.new("TextButton")
DestroyBtn.Size = UDim2.new(0, 68, 0, 24)
DestroyBtn.Position = UDim2.new(1, -72, 0.5, -12)
DestroyBtn.BackgroundColor3 = Color3.fromRGB(195, 58, 72)
DestroyBtn.Text = "Xóa Menu"
DestroyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DestroyBtn.Font = Enum.Font.GothamBold
DestroyBtn.TextSize = 11
DestroyBtn.Parent = Header
Instance.new("UICorner", DestroyBtn).CornerRadius = UDim.new(0, 6)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -14, 1, -50)
Scroll.Position = UDim2.new(0, 7, 0, 46)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = Color3.fromRGB(85, 105, 145)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 760)
Scroll.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 7)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Scroll

local ScrollPadding = Instance.new("UIPadding")
ScrollPadding.PaddingTop = UDim.new(0, 2)
ScrollPadding.PaddingBottom = UDim.new(0, 8)
ScrollPadding.Parent = Scroll

MinBtn.Visible = false
DestroyBtn.Visible = false

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    Scroll.Visible = not isMinimized
    MainFrame.Size = isMinimized and UDim2.new(0, 386, 0, 40) or UDim2.new(0, 386, 0, 470)
    MinBtn.Text = isMinimized and "+" or "-"
end)

-- [[ HÀM TẠO SECTION, TOGGLE GẠT & SLIDER ]] --
local function createSection(titleText, order)
    local lbl = Instance.new("TextLabel")
    lbl.LayoutOrder = order
    lbl.Size = UDim2.new(1, -6, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = string.upper(titleText)
    lbl.TextColor3 = Color3.fromRGB(125, 155, 205)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = Scroll
end

local function createToggle(titleText, order, defaultVal, callback)
    local card = Instance.new("Frame")
    card.LayoutOrder = order
    card.Size = UDim2.new(1, -6, 0, 36)
    card.BackgroundColor3 = Color3.fromRGB(24, 29, 41)
    card.BorderSizePixel = 0
    card.Parent = Scroll
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = Color3.fromRGB(45, 54, 76)
    cardStroke.Thickness = 0.8
    cardStroke.Transparency = 0.55
    cardStroke.Parent = card

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -72, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = titleText
    lbl.TextColor3 = Color3.fromRGB(235, 241, 252)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 11.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    -- Nút gạt (Switch Toggle)
    local switchBg = Instance.new("TextButton")
    switchBg.Size = UDim2.new(0, 46, 0, 24)
    switchBg.Position = UDim2.new(1, -56, 0.5, -12)
    switchBg.BackgroundColor3 = defaultVal and Color3.fromRGB(46, 185, 112) or Color3.fromRGB(54, 62, 82)
    switchBg.Text = ""
    switchBg.AutoButtonColor = false
    switchBg.Parent = card
    Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = defaultVal and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = switchBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = defaultVal
    local function applyVisual(s)
        switchBg.BackgroundColor3 = s and Color3.fromRGB(46, 185, 112) or Color3.fromRGB(54, 62, 82)
        knob:TweenPosition(
            s and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.14,
            true
        )
    end

    switchBg.MouseButton1Click:Connect(function()
        state = not state
        applyVisual(state)
        callback(state)
    end)
end

local function createSlider(titleText, order, minVal, maxVal, defaultVal, unitSuffix, callback)
    local card = Instance.new("Frame")
    card.LayoutOrder = order
    card.Size = UDim2.new(1, -6, 0, 46)
    card.BackgroundColor3 = Color3.fromRGB(24, 29, 41)
    card.BorderSizePixel = 0
    card.Parent = Scroll
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = Color3.fromRGB(45, 54, 76)
    cardStroke.Thickness = 0.8
    cardStroke.Transparency = 0.55
    cardStroke.Parent = card

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -24, 0, 18)
    lbl.Position = UDim2.new(0, 12, 0, 5)
    lbl.BackgroundTransparency = 1
    lbl.Text = string.format("%s: %d%s", titleText, defaultVal, unitSuffix)
    lbl.TextColor3 = Color3.fromRGB(220, 230, 246)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -24, 0, 7)
    track.Position = UDim2.new(0, 12, 0, 29)
    track.BackgroundColor3 = Color3.fromRGB(13, 16, 23)
    track.BorderSizePixel = 0
    track.Parent = card
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local ratio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(ratio, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(78, 155, 255)
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local thumb = Instance.new("Frame")
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Size = UDim2.new(0, 13, 0, 13)
    thumb.Position = UDim2.new(ratio, 0, 0.5, 0)
    thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    thumb.BorderSizePixel = 0
    thumb.Parent = track
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function updateFromX(posX)
        local rel = math.clamp((posX - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local val = math.floor(minVal + rel * (maxVal - minVal) + 0.5)
        local exactRel = math.clamp((val - minVal) / (maxVal - minVal), 0, 1)
        fill.Size = UDim2.new(exactRel, 0, 1, 0)
        thumb.Position = UDim2.new(exactRel, 0, 0.5, 0)
        lbl.Text = string.format("%s: %d%s", titleText, val, unitSuffix)
        callback(val)
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromX(input.Position.X)
        end
    end)

    table.insert(Connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromX(input.Position.X)
        end
    end))

    table.insert(Connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
end

-- [[ CÁC CHỨC NĂNG ]] --
createSection("Combat & FOV", 0)

createToggle("1. Aimbot Giữ Chuột Trái (Trong FOV)", 1, Config.SilentAim, function(v)
    Config.SilentAim = v
    if not v then
        LockedAimTarget = nil
        LockedAimRoot = nil
    end
    FovCircle.Visible = v and Config.ShowFovCircle
end)

createSlider("   └ Phạm vi vòng FOV Aimbot", 2, 30, 500, Config.FovRadius, " px", function(val)
    Config.FovRadius = val
    FovCircle.Size = UDim2.new(0, val * 2, 0, val * 2)
end)

createSection("Di Chuyển & Tốc Độ", 3)

createToggle("2. Chạy Nhanh (200 - 500)", 4, Config.RunSpeedEnabled, function(v)
    Config.RunSpeedEnabled = v
    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = v and Config.RunSpeed or DefaultWalkSpeed
    end
end)

createSlider("   └ Tốc độ chạy", 5, 200, 500, Config.RunSpeed, "", function(val)
    Config.RunSpeed = val
    local hum = getHumanoid()
    if hum and Config.RunSpeedEnabled then
        hum.WalkSpeed = val
    end
end)

createToggle("3. Tốc Độ Bay (100 - 300)", 6, Config.FlySpeedEnabled, function(v)
    Config.FlySpeedEnabled = v
end)

createSlider("   └ Tốc độ bay", 7, 100, 300, Config.FlySpeed, "", function(val)
    Config.FlySpeed = val
end)

createToggle("4. Nhảy Vô Hạn", 8, Config.InfiniteJump, function(v)
    Config.InfiniteJump = v
end)

createSection("Auto PvP & Né Đòn", 9)

createToggle("5. Auto Bay Trên Đầu Địch (Xuyên tường)", 10, Config.HoverAboveEnemy, function(v)
    Config.HoverAboveEnemy = v
end)

createSlider("   └ Độ cao bay trên đầu địch", 11, 5, 150, Config.HoverHeight, " studs", function(val)
    Config.HoverHeight = val
end)

createToggle("6. Tìm Người Đánh (Bay xuyên tường từ từ)", 12, Config.AutoHuntPlayer, function(v)
    Config.AutoHuntPlayer = v
    if v then
        Config.SafeEvadePvP = false
    end
end)

createToggle("7. Né PvP (Bay xuyên tường lên cao liên tục)", 13, Config.SafeEvadePvP, function(v)
    Config.SafeEvadePvP = v
    if v then
        Config.AutoHuntPlayer = false
        Config.HoverAboveEnemy = false
    end
end)

-- Khung chọn & lọc người chơi
local TargetBox = Instance.new("Frame")
TargetBox.LayoutOrder = 14
TargetBox.Size = UDim2.new(1, -6, 0, 150)
TargetBox.BackgroundColor3 = Color3.fromRGB(22, 27, 38)
TargetBox.BorderSizePixel = 0
TargetBox.Parent = Scroll
Instance.new("UICorner", TargetBox).CornerRadius = UDim.new(0, 8)

local TargetStroke = Instance.new("UIStroke")
TargetStroke.Color = Color3.fromRGB(45, 54, 76)
TargetStroke.Thickness = 0.8
TargetStroke.Transparency = 0.55
TargetStroke.Parent = TargetBox

local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Size = UDim2.new(1, -94, 0, 22)
SelectedLabel.Position = UDim2.new(0, 10, 0, 6)
SelectedLabel.BackgroundTransparency = 1
SelectedLabel.Text = "Mục tiêu: Gần nhất (Tự động)"
SelectedLabel.TextColor3 = Color3.fromRGB(255, 215, 105)
SelectedLabel.Font = Enum.Font.GothamBold
SelectedLabel.TextSize = 11
SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left
SelectedLabel.Parent = TargetBox

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Size = UDim2.new(0, 72, 0, 22)
RefreshBtn.Position = UDim2.new(1, -80, 0, 6)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(58, 112, 205)
RefreshBtn.Text = "Làm mới"
RefreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.TextSize = 10.5
RefreshBtn.Parent = TargetBox
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 6)

local SearchInput = Instance.new("TextBox")
SearchInput.Size = UDim2.new(1, -20, 0, 25)
SearchInput.Position = UDim2.new(0, 10, 0, 33)
SearchInput.BackgroundColor3 = Color3.fromRGB(13, 16, 23)
SearchInput.PlaceholderText = "Lọc tên người chơi..."
SearchInput.Text = ""
SearchInput.TextColor3 = Color3.fromRGB(240, 244, 252)
SearchInput.PlaceholderColor3 = Color3.fromRGB(125, 134, 154)
SearchInput.Font = Enum.Font.Gotham
SearchInput.TextSize = 11
SearchInput.ClearTextOnFocus = false
SearchInput.Parent = TargetBox
Instance.new("UICorner", SearchInput).CornerRadius = UDim.new(0, 6)

local PlayerListScroll = Instance.new("ScrollingFrame")
PlayerListScroll.Size = UDim2.new(1, -20, 0, 80)
PlayerListScroll.Position = UDim2.new(0, 10, 0, 63)
PlayerListScroll.BackgroundColor3 = Color3.fromRGB(15, 18, 26)
PlayerListScroll.BorderSizePixel = 0
PlayerListScroll.ScrollBarThickness = 3
PlayerListScroll.CanvasSize = UDim2.new(0, 0, 0, 400)
PlayerListScroll.Parent = TargetBox
Instance.new("UICorner", PlayerListScroll).CornerRadius = UDim.new(0, 6)

local PListLayout = Instance.new("UIListLayout")
PListLayout.Padding = UDim.new(0, 3)
PListLayout.Parent = PlayerListScroll

-- [[ KIỂM TRA MỤC TIÊU ]] --
local function isSameMarineTeam(plr)
    if not LocalPlayer.Team or not plr.Team then return false end
    return LocalPlayer.Team.Name == "Marines" and plr.Team.Name == "Marines"
end

local function isValidTarget(plr, allowAlly)
    if not plr or plr == LocalPlayer then return false end
    local char = plr.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return false end

    if not allowAlly then
        if isSameMarineTeam(plr) then return false end
        if char:FindFirstChildOfClass("ForceField") then return false end
    end
    return true
end

local function getTargetPlayer()
    local now = os.clock()
    if now - LastTargetScan < 0.14 and CachedTarget then
        local explicitChoice = (Config.SelectedTargetName ~= "")
        if isValidTarget(CachedTarget, explicitChoice) then
            return CachedTarget
        end
    end
    LastTargetScan = now

    if Config.SelectedTargetName ~= "" then
        local chosen = Players:FindFirstChild(Config.SelectedTargetName)
        if isValidTarget(chosen, true) then
            CachedTarget = chosen
            return chosen
        end
    end

    local myRoot = getRoot()
    if not myRoot then
        CachedTarget = nil
        return nil
    end

    local nearest = nil
    local bestDist = math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if isValidTarget(plr, false) then
            local r = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            if r then
                local d = (r.Position - myRoot.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    nearest = plr
                end
            end
        end
    end

    CachedTarget = nearest
    return nearest
end

local function getTargetInFov()
    if not Camera then return nil end
    local centerPos = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
    local bestPlr = nil
    local closestScreenDist = Config.FovRadius

    local hunted = getTargetPlayer()
    if Config.AutoHuntPlayer and hunted and isValidTarget(hunted, true) then
        local hRoot = hunted.Character:FindFirstChild("HumanoidRootPart")
        if hRoot then
            local sp, onScreen = Camera:WorldToViewportPoint(hRoot.Position)
            if onScreen and sp.Z > 0 then
                local d = (Vector2.new(sp.X, sp.Y) - centerPos).Magnitude
                if d <= Config.FovRadius then
                    return hunted
                end
            end
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if isValidTarget(plr, Config.SelectedTargetName == plr.Name) then
            local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local screenPt, onScreen = Camera:WorldToViewportPoint(root.Position)
                if onScreen and screenPt.Z > 0 then
                    local dist2D = (Vector2.new(screenPt.X, screenPt.Y) - centerPos).Magnitude
                    if dist2D <= closestScreenDist then
                        closestScreenDist = dist2D
                        bestPlr = plr
                    end
                end
            end
        end
    end

    return bestPlr
end

local function refreshPlayerList()
    for _, child in ipairs(PlayerListScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local filterText = string.lower(SearchInput.Text)
    local allPlayers = Players:GetPlayers()
    local rowCount = 1

    local nearBtn = Instance.new("TextButton")
    nearBtn.Size = UDim2.new(1, -6, 0, 22)
    nearBtn.BackgroundColor3 = (Config.SelectedTargetName == "") and Color3.fromRGB(45, 135, 85) or Color3.fromRGB(32, 38, 52)
    nearBtn.Text = string.format("[Tự động địch gần nhất] (%d người)", math.max(0, #allPlayers - 1))
    nearBtn.TextColor3 = Color3.fromRGB(235, 245, 235)
    nearBtn.Font = Enum.Font.GothamSemibold
    nearBtn.TextSize = 10.5
    nearBtn.Parent = PlayerListScroll
    Instance.new("UICorner", nearBtn).CornerRadius = UDim.new(0, 5)

    nearBtn.MouseButton1Click:Connect(function()
        Config.SelectedTargetName = ""
        CachedTarget = nil
        SelectedLabel.Text = "Mục tiêu: Gần nhất (Tự động)"
        refreshPlayerList()
    end)

    for _, plr in ipairs(allPlayers) do
        if plr ~= LocalPlayer then
            local pName = plr.Name
            local dName = plr.DisplayName
            if filterText == ""
                or string.find(string.lower(pName), filterText, 1, true)
                or string.find(string.lower(dName), filterText, 1, true)
            then
                rowCount += 1
                local tag = ""
                local char = plr.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if isSameMarineTeam(plr) then
                    tag = " [Cùng phe]"
                elseif char and char:FindFirstChildOfClass("ForceField") then
                    tag = " [SafeZone]"
                elseif not hum or hum.Health <= 0 then
                    tag = " [Chết/Chưa vào]"
                end

                local item = Instance.new("TextButton")
                item.Size = UDim2.new(1, -6, 0, 22)
                item.BackgroundColor3 = (Config.SelectedTargetName == pName) and Color3.fromRGB(45, 135, 85) or Color3.fromRGB(32, 38, 52)
                item.Text = string.format("%s (@%s)%s", dName, pName, tag)
                item.TextColor3 = (tag ~= "") and Color3.fromRGB(185, 190, 205) or Color3.fromRGB(240, 244, 252)
                item.Font = Enum.Font.Gotham
                item.TextSize = 10.5
                item.TextXAlignment = Enum.TextXAlignment.Left
                item.Parent = PlayerListScroll
                Instance.new("UICorner", item).CornerRadius = UDim.new(0, 5)

                item.MouseButton1Click:Connect(function()
                    Config.SelectedTargetName = pName
                    CachedTarget = plr
                    SelectedLabel.Text = "Mục tiêu: " .. dName
                    refreshPlayerList()
                end)
            end
        end
    end

    PlayerListScroll.CanvasSize = UDim2.new(0, 0, 0, math.max(90, rowCount * 26))
end

RefreshBtn.MouseButton1Click:Connect(refreshPlayerList)
SearchInput:GetPropertyChangedSignal("Text"):Connect(refreshPlayerList)
table.insert(Connections, Players.PlayerAdded:Connect(refreshPlayerList))
table.insert(Connections, Players.PlayerRemoving:Connect(function(plr)
    if plr.Name == Config.SelectedTargetName then
        Config.SelectedTargetName = ""
        CachedTarget = nil
        SelectedLabel.Text = "Mục tiêu: Gần nhất (Target rời)"
    end
    refreshPlayerList()
end))
refreshPlayerList()

-- [[ 1. AIMBOT GIỮ CHUỘT TRÁI TRONG VÒNG FOV ]] --
local function isLockedTargetStillValid(plr)
    if not plr or not plr.Parent then return false end
    local char = plr.Character
    if not char or not char.Parent then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return false end
    return true
end

table.insert(Connections, UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        IsHoldingLeftClick = true
        if Config.SilentAim then
            local found = getTargetInFov()
            if found then
                LockedAimTarget = found
                LockedAimRoot = found.Character and found.Character:FindFirstChild("HumanoidRootPart")
            end
        end
    end
end))

table.insert(Connections, UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        IsHoldingLeftClick = false
        LockedAimTarget = nil
        LockedAimRoot = nil
    end
end))

task.spawn(function()
    pcall(function()
        if hookmetamethod then
            local oldIndex
            oldIndex = hookmetamethod(game, "__index", function(self, key)
                if Config.SilentAim and IsHoldingLeftClick and not checkcaller() and typeof(self) == "Instance" and self:IsA("Mouse") then
                    if key == "Hit" or key == "Target" or key == "UnitRay" then
                        local root = LockedAimRoot
                        if LockedAimTarget and isLockedTargetStillValid(LockedAimTarget) then
                            root = LockedAimTarget.Character:FindFirstChild("HumanoidRootPart")
                            LockedAimRoot = root
                        end
                        if root and root.Parent then
                            if key == "Hit" then
                                return root.CFrame
                            elseif key == "Target" then
                                return root
                            elseif key == "UnitRay" and Camera then
                                local dir = (root.Position - Camera.CFrame.Position).Unit
                                return Ray.new(Camera.CFrame.Position, dir)
                            end
                        end
                    end
                end
                return oldIndex(self, key)
            end)
        end
    end)
end)

-- [[ 4. NHẢY VÔ HẠN ]] --
table.insert(Connections, UserInputService.JumpRequest:Connect(function()
    if Config.InfiniteJump then
        local hum = getHumanoid()
        if hum and hum.Health > 0 then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end))

-- [[ BAY XUYÊN TƯỜNG & DI CHUYỂN TỪ TỪ ]] --
local function forceNoclip(char, enabled)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not enabled
            if enabled then
                part.AssemblyLinearVelocity = Vector3.zero
                part.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end
end

local function moveSmoothlyToward(root, hum, goalPos, speed, dt)
    local delta = goalPos - root.Position
    local dist = delta.Magnitude
    if hum then
        hum.PlatformStand = false
    end
    if dist <= 0.1 then
        root.CFrame = CFrame.new(goalPos)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        return
    end

    local step = math.min(dist, speed * dt)
    local nextPos = root.Position + delta.Unit * step
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    root.CFrame = CFrame.new(nextPos)
end

-- [[ VÒNG LẶP CHÍNH ]] --
table.insert(Connections, RunService.Heartbeat:Connect(function(dt)
    if not ScreenGui.Parent then return end

    if FovCircle.Visible and Camera then
        FovCircle.Position = UDim2.new(0, Camera.ViewportSize.X * 0.5, 0, Camera.ViewportSize.Y * 0.5)
        FovCircle.Size = UDim2.new(0, Config.FovRadius * 2, 0, Config.FovRadius * 2)
        FovStroke.Color = IsHoldingLeftClick and Color3.fromRGB(80, 255, 140) or Color3.fromRGB(90, 210, 255)
    end

    local char = getCharacter()
    local root = getRoot()
    local hum = getHumanoid()
    if not char or not root or not hum or hum.Health <= 0 then return end

    -- 2. Chạy nhanh riêng biệt (200 - 500)
    if Config.RunSpeedEnabled then
        local desiredWalk = math.clamp(Config.RunSpeed, 200, 500)
        if hum.WalkSpeed ~= desiredWalk then
            hum.WalkSpeed = desiredWalk
        end
        local moveDir = hum.MoveDirection
        if moveDir.Magnitude > 0.05 and not Config.AutoHuntPlayer and not Config.HoverAboveEnemy and not Config.SafeEvadePvP then
            local flatDir = Vector3.new(moveDir.X, 0, moveDir.Z)
            if flatDir.Magnitude > 0.01 then
                local boostStep = flatDir.Unit * (desiredWalk * 0.16) * dt
                root.CFrame = root.CFrame + boostStep
            end
        end
    elseif hum.WalkSpeed > DefaultWalkSpeed + 35 then
        hum.WalkSpeed = DefaultWalkSpeed
    end

    -- 1. Aimbot khi giữ chuột trái trong vòng FOV
    if IsHoldingLeftClick and Config.SilentAim then
        if not isLockedTargetStillValid(LockedAimTarget) then
            LockedAimTarget = getTargetInFov()
            LockedAimRoot = LockedAimTarget and LockedAimTarget.Character and LockedAimTarget.Character:FindFirstChild("HumanoidRootPart")
        elseif LockedAimTarget and LockedAimTarget.Character then
            LockedAimRoot = LockedAimTarget.Character:FindFirstChild("HumanoidRootPart")
        end

        if LockedAimRoot and LockedAimRoot.Parent then
            local flatLook = Vector3.new(LockedAimRoot.Position.X, root.Position.Y, LockedAimRoot.Position.Z)
            if (flatLook - root.Position).Magnitude > 0.2 then
                root.CFrame = CFrame.lookAt(root.Position, flatLook)
            end
            if Camera and not HubFrame.Visible then
                local camPos = Camera.CFrame.Position
                local targetCamCf = CFrame.lookAt(camPos, LockedAimRoot.Position)
                Camera.CFrame = Camera.CFrame:Lerp(targetCamCf, math.clamp(dt * 18, 0, 1))
            end
        end
    end

    local moveSpeed = getFlyMoveSpeed()

    -- 7. Né PvP: Bay xuyên tường lên cao liên tục
    if Config.SafeEvadePvP then
        forceNoclip(char, true)
        local climbGoal = root.Position + Vector3.new(0, math.max(120, moveSpeed * dt * 2), 0)
        moveSmoothlyToward(root, hum, climbGoal, moveSpeed, dt)
        return
    end

    -- 5 & 6. Tìm người đánh / Bay trên đầu địch (bay xuyên tường từ từ tới & dùng tốc độ bay)
    if Config.AutoHuntPlayer or Config.HoverAboveEnemy then
        local target = getTargetPlayer()
        local tRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")

        if tRoot then
            forceNoclip(char, true)
            local yOffset = Config.HoverAboveEnemy and Config.HoverHeight or 4
            local goalPos = tRoot.Position + Vector3.new(0, yOffset, 0)
            moveSmoothlyToward(root, hum, goalPos, moveSpeed, dt)
        else
            forceNoclip(char, false)
        end
    else
        forceNoclip(char, false)
    end
end))

-- Xóa Menu sạch sẽ
DestroyBtn.MouseButton1Click:Connect(function()
    Config.SilentAim = false
    Config.HoverAboveEnemy = false
    Config.RunSpeedEnabled = false
    Config.FlySpeedEnabled = false
    Config.InfiniteJump = false
    Config.AutoHuntPlayer = false
    Config.SafeEvadePvP = false
    IsHoldingLeftClick = false
    LockedAimTarget = nil
    LockedAimRoot = nil
    FovCircle.Visible = false

    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = DefaultWalkSpeed
        hum.PlatformStand = false
    end

    local char = getCharacter()
    if char then
        forceNoclip(char, false)
    end

    for _, conn in ipairs(Connections) do
        if conn then
            conn:Disconnect()
        end
    end

    ScreenGui:Destroy()
end)



end -- PVP MODULE

--====================================================
-- 2. SEA EVENT MODULE
--====================================================
do


-- [[ BLOX FRUITS - SEA EVENT & ISLAND HUNTER MENU (V4.4 LEVEL FLY + 300 RANGE) ]] --

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local SEA_LEVEL_Y = 0
local BOAT_SEARCH_RANGE = 300

local Config = {
    AutoSail = false,
    BoatSpeed = 200,
    TargetSea = "Infinity",

    BoatFly = false,
    FlyHeight = 40,

    NightVision = false,

    AutoHuntIsland = false,
    TargetIsland = "Mirage Island",

    WalkOnWater = false,
    WalkHeight = 2
}

local SeaZones = {
    ["Sea 1"] = 2500,
    ["Sea 2"] = 5000,
    ["Sea 3"] = 8000,
    ["Sea 4"] = 11500,
    ["Sea 5"] = 15000,
    ["Sea 6"] = 19000,
    ["Infinity"] = math.huge
}

local SeaIslands = {
    "Mirage Island",
    "Kitsune Island",
    "Frozen Dimension",
    "Prehistoric Island",
    "Haunted Shipwreck",
    "Sea Castle"
}

local TikiOrigin = Vector3.new(-16200, 10, 400)

local OriginalLighting = {
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    Brightness = Lighting.Brightness,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient
}

if PlayerGui:FindFirstChild("SeaEventHubUI") then
    PlayerGui.SeaEventHubUI:Destroy()
end

-- ==========================================
-- GIAO DIỆN MODERN DARK GLASS UI
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SeaEventHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 345, 0, 480)
MainFrame.Position = UDim2.new(0.5, -172, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
MainFrame.BackgroundTransparency = 0.08
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = HubPages.Sea
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)
setPageFrame(MainFrame)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(56, 189, 248)
MainStroke.Thickness = 1.2
MainStroke.Transparency = 0.5
MainStroke.Parent = MainFrame
setPageFrame(MainFrame)

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 42)
TopBar.BackgroundColor3 = Color3.fromRGB(24, 30, 42)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -80, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "SEA EVENT & ISLAND HUB V4.4"
TitleLabel.TextColor3 = Color3.fromRGB(56, 189, 248)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TopBar

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 28, 0, 28)
MinimizeBtn.Position = UDim2.new(1, -66, 0.5, -14)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(35, 43, 58)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(220, 230, 245)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 14
MinimizeBtn.Parent = TopBar
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)
MinimizeBtn.Visible = false
CloseBtn.Visible = false

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -24, 0, 24)
StatusLabel.Position = UDim2.new(0, 12, 0, 46)
StatusLabel.BackgroundColor3 = Color3.fromRGB(13, 17, 23)
StatusLabel.Text = " Trạng thái: Sẵn sàng (Tầm tìm thuyền: " .. BOAT_SEARCH_RANGE .. ")"
StatusLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = MainFrame
Instance.new("UICorner", StatusLabel).CornerRadius = UDim.new(0, 6)

local ScrollContainer = Instance.new("ScrollingFrame")
ScrollContainer.Size = UDim2.new(1, -16, 1, -82)
ScrollContainer.Position = UDim2.new(0, 8, 0, 76)
ScrollContainer.BackgroundTransparency = 1
ScrollContainer.ScrollBarThickness = 3
ScrollContainer.ScrollBarImageColor3 = Color3.fromRGB(56, 189, 248)
ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, 680)
ScrollContainer.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 10)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = ScrollContainer

local function CreateSection(titleText, order, height)
    local Section = Instance.new("Frame")
    Section.Size = UDim2.new(1, -8, 0, height)
    Section.BackgroundColor3 = Color3.fromRGB(26, 32, 44)
    Section.BorderSizePixel = 0
    Section.LayoutOrder = order
    Section.Parent = ScrollContainer
    Instance.new("UICorner", Section).CornerRadius = UDim.new(0, 10)

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(45, 55, 72)
    Stroke.Thickness = 1
    Stroke.Parent = Section

    local Header = Instance.new("TextLabel")
    Header.Size = UDim2.new(1, -20, 0, 26)
    Header.Position = UDim2.new(0, 10, 0, 4)
    Header.BackgroundTransparency = 1
    Header.Text = titleText
    Header.TextColor3 = Color3.fromRGB(56, 189, 248)
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 12
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.Parent = Section

    return Section
end

local function CreateToggle(parent, text, yPos, defaultVal, callback)
    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(1, -20, 0, 30)
    Holder.Position = UDim2.new(0, 10, 0, yPos)
    Holder.BackgroundTransparency = 1
    Holder.Parent = parent

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -55, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(226, 232, 240)
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Holder

    local SwitchBg = Instance.new("TextButton")
    SwitchBg.Size = UDim2.new(0, 44, 0, 22)
    SwitchBg.Position = UDim2.new(1, -44, 0.5, -11)
    SwitchBg.BackgroundColor3 = defaultVal and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(51, 65, 85)
    SwitchBg.Text = ""
    SwitchBg.Parent = Holder
    Instance.new("UICorner", SwitchBg).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 18, 0, 18)
    Knob.Position = defaultVal and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.Parent = SwitchBg
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local state = defaultVal
    SwitchBg.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(SwitchBg, TweenInfo.new(0.2), {
            BackgroundColor3 = state and Color3.fromRGB(14, 165, 233) or Color3.fromRGB(51, 65, 85)
        }):Play()
        TweenService:Create(Knob, TweenInfo.new(0.2), {
            Position = state and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
        }):Play()
        callback(state)
    end)
end

local function CreateSlider(parent, text, yPos, minVal, maxVal, defaultVal, callback)
    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(1, -20, 0, 42)
    Holder.Position = UDim2.new(0, 10, 0, yPos)
    Holder.BackgroundTransparency = 1
    Holder.Parent = parent

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 18)
    Label.BackgroundTransparency = 1
    Label.Text = text .. ": " .. tostring(defaultVal)
    Label.TextColor3 = Color3.fromRGB(203, 213, 225)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Holder

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, 0, 0, 6)
    Track.Position = UDim2.new(0, 0, 0, 24)
    Track.BackgroundColor3 = Color3.fromRGB(51, 65, 85)
    Track.Parent = Holder
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    local initPercent = (defaultVal - minVal) / (maxVal - minVal)
    Fill.Size = UDim2.new(initPercent, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
    Fill.Parent = Track
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function updateSlider(input)
        local relX = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        local value = math.floor(minVal + (maxVal - minVal) * relX)
        Fill.Size = UDim2.new(relX, 0, 1, 0)
        Label.Text = text .. ": " .. tostring(value)
        callback(value)
    end

    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateSlider(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function CreateDropdown(parent, labelText, yPos, options, defaultOption, callback)
    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(1, -20, 0, 32)
    Holder.Position = UDim2.new(0, 10, 0, yPos)
    Holder.BackgroundTransparency = 1
    Holder.ZIndex = 5
    Holder.Parent = parent

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.45, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = labelText
    Label.TextColor3 = Color3.fromRGB(203, 213, 225)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Holder

    local DropBtn = Instance.new("TextButton")
    DropBtn.Size = UDim2.new(0.55, 0, 0, 26)
    DropBtn.Position = UDim2.new(0.45, 0, 0.5, -13)
    DropBtn.BackgroundColor3 = Color3.fromRGB(35, 43, 58)
    DropBtn.Text = defaultOption
    DropBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropBtn.Font = Enum.Font.GothamSemibold
    DropBtn.TextSize = 11
    DropBtn.ZIndex = 6
    DropBtn.Parent = Holder
    Instance.new("UICorner", DropBtn).CornerRadius = UDim.new(0, 6)

    local ListFrame = Instance.new("ScrollingFrame")
    ListFrame.Size = UDim2.new(0.55, 0, 0, math.min(#options * 24, 110))
    ListFrame.Position = UDim2.new(0.45, 0, 1, 2)
    ListFrame.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
    ListFrame.BorderSizePixel = 0
    ListFrame.Visible = false
    ListFrame.ZIndex = 20
    ListFrame.ScrollBarThickness = 2
    ListFrame.CanvasSize = UDim2.new(0, 0, 0, #options * 24)
    ListFrame.Parent = Holder
    Instance.new("UICorner", ListFrame).CornerRadius = UDim.new(0, 6)

    local ListStroke = Instance.new("UIStroke")
    ListStroke.Color = Color3.fromRGB(56, 189, 248)
    ListStroke.Thickness = 1
    ListStroke.Parent = ListFrame

    local LLayout = Instance.new("UIListLayout")
    LLayout.Parent = ListFrame

    for _, opt in ipairs(options) do
        local OptBtn = Instance.new("TextButton")
        OptBtn.Size = UDim2.new(1, 0, 0, 24)
        OptBtn.BackgroundColor3 = Color3.fromRGB(28, 35, 48)
        OptBtn.BackgroundTransparency = 0.2
        OptBtn.Text = opt
        OptBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
        OptBtn.Font = Enum.Font.Gotham
        OptBtn.TextSize = 11
        OptBtn.ZIndex = 21
        OptBtn.Parent = ListFrame

        OptBtn.MouseButton1Click:Connect(function()
            DropBtn.Text = opt
            ListFrame.Visible = false
            callback(opt)
        end)
    end

    DropBtn.MouseButton1Click:Connect(function()
        ListFrame.Visible = not ListFrame.Visible
    end)
end

local function SetNightVision(enabled)
    if enabled then
        Lighting.FogEnd = 1e6
        Lighting.FogStart = 1e6
        Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(190, 190, 190)
        Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
        for _, obj in ipairs(Lighting:GetDescendants()) do
            if obj:IsA("Atmosphere") then
                obj.Density = 0
                obj.Haze = 0
            elseif obj:IsA("ColorCorrectionEffect") or obj:IsA("BlurEffect") then
                obj.Enabled = false
            end
        end
    else
        Lighting.FogEnd = OriginalLighting.FogEnd
        Lighting.FogStart = OriginalLighting.FogStart
        Lighting.Brightness = OriginalLighting.Brightness
        Lighting.Ambient = OriginalLighting.Ambient
        Lighting.OutdoorAmbient = OriginalLighting.OutdoorAmbient
    end
end

-- ==========================================
-- CÁC MỤC CHỨC NĂNG
-- ==========================================
local Sec1 = CreateSection("1. TỐC ĐỘ LÁI & TỰ ĐỘNG CHẠY BIỂN", 1, 148)
CreateToggle(Sec1, "Tự động lên thuyền & Chạy", 32, Config.AutoSail, function(v)
    Config.AutoSail = v
end)
CreateSlider(Sec1, "Tốc độ thuyền", 66, 100, 300, Config.BoatSpeed, function(v)
    Config.BoatSpeed = v
end)
CreateDropdown(Sec1, "Vùng biển mục tiêu:", 110, {"Sea 1", "Sea 2", "Sea 3", "Sea 4", "Sea 5", "Sea 6", "Infinity"}, Config.TargetSea, function(v)
    Config.TargetSea = v
end)

local Sec2 = CreateSection("2. NÂNG ĐỀU THÂN THUYỀN (KHÔNG CHỔNG MŨI)", 2, 112)
CreateToggle(Sec2, "Bật nâng thuyền", 32, Config.BoatFly, function(v)
    Config.BoatFly = v
end)
CreateSlider(Sec2, "Độ cao bay (Studs)", 66, 20, 400, Config.FlyHeight, function(v)
    Config.FlyHeight = v
end)

local Sec3 = CreateSection("3. NIGHT VISION (XÓA SƯƠNG MÙ)", 3, 72)
CreateToggle(Sec3, "Xóa sương mù & Sáng bản đồ", 32, Config.NightVision, function(v)
    Config.NightVision = v
    SetNightVision(v)
end)

local Sec4 = CreateSection("4. SĂN ĐẢO SỰ KIỆN (WIKI 2026)", 4, 112)
CreateToggle(Sec4, "Tự động ra khơi tìm đảo", 32, Config.AutoHuntIsland, function(v)
    Config.AutoHuntIsland = v
end)
CreateDropdown(Sec4, "Chọn đảo cần săn:", 70, SeaIslands, Config.TargetIsland, function(v)
    Config.TargetIsland = v
end)

local Sec5 = CreateSection("5. ĐI TRÊN NƯỚC (NÂNG THEO ĐỘ CAO)", 5, 112)
CreateToggle(Sec5, "Bật đi trên nước", 32, Config.WalkOnWater, function(v)
    Config.WalkOnWater = v
end)
CreateSlider(Sec5, "Độ cao đi được (Studs)", 66, 0, 150, Config.WalkHeight, function(v)
    Config.WalkHeight = v
end)

-- ==========================================
-- LOGIC THUYỀN (TẦM 300, NÂNG ĐỀU THÂN, CHẠY MƯỢT)
-- ==========================================
local function IsSeaEventBoat(model)
    if not model then return false end
    local nameLower = string.lower(model.Name)
    for _, badWord in ipairs({"pirate", "ghost", "brigade", "enemy", "raid", "event", "boss", "terror", "shark"}) do
        if string.find(nameLower, badWord, 1, true) then
            return true
        end
    end
    if model:FindFirstChildOfClass("Humanoid") then
        return true
    end
    return false
end

local function GetModelCenterAndBounds(model, fallbackPart)
    if not model then
        local pos = fallbackPart and fallbackPart.Position or Vector3.zero
        return pos, 2
    end
    local minX, minY, minZ = math.huge, math.huge, math.huge
    local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge
    local found = false

    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then
            found = true
            local p = d.Position
            local hs = d.Size * 0.5
            minX = math.min(minX, p.X - hs.X)
            minY = math.min(minY, p.Y - hs.Y)
            minZ = math.min(minZ, p.Z - hs.Z)
            maxX = math.max(maxX, p.X + hs.X)
            maxY = math.max(maxY, p.Y + hs.Y)
            maxZ = math.max(maxZ, p.Z + hs.Z)
        end
    end

    if not found then
        local pos = fallbackPart and fallbackPart.Position or Vector3.zero
        return pos, 2
    end
    return Vector3.new((minX + maxX) * 0.5, (minY + maxY) * 0.5, (minZ + maxZ) * 0.5), (maxY - minY) * 0.5
end

local function GetBoatTarget()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (char and hum and hrp) then return nil, nil, nil, false end

    local seatedPart = hum.SeatPart
    if seatedPart and (seatedPart:IsA("VehicleSeat") or seatedPart:IsA("Seat")) then
        local model = seatedPart:FindFirstAncestorOfClass("Model")
        if IsSeaEventBoat(model) then
            return nil, nil, nil, false
        end
        local root = (model and model.PrimaryPart) or seatedPart
        return model, root, seatedPart, true
    end

    local bestModel, bestPart, bestSeat, bestDist = nil, nil, nil, BOAT_SEARCH_RANGE
    local boatsFolder = workspace:FindFirstChild("Boats")
    local scanRoots = boatsFolder and {boatsFolder} or {workspace}

    for _, rootContainer in ipairs(scanRoots) do
        for _, obj in ipairs(rootContainer:GetDescendants()) do
            if obj:IsA("VehicleSeat") or obj:IsA("Seat") then
                local model = obj:FindFirstAncestorOfClass("Model")
                if not IsSeaEventBoat(model) then
                    local root = (model and model.PrimaryPart) or obj
                    if root then
                        local d = (root.Position - hrp.Position).Magnitude
                        if d < bestDist then
                            bestDist = d
                            bestModel = model
                            bestPart = root
                            bestSeat = obj
                        end
                    end
                end
            end
        end
    end

    return bestModel, bestPart, bestSeat, false
end

local function GetDriveVector(seat, hum)
    local look = seat and seat.CFrame.LookVector or Vector3.new(0, 0, -1)
    local flatLook = Vector3.new(look.X, 0, look.Z)
    if flatLook.Magnitude < 0.01 then flatLook = Vector3.new(0, 0, -1) end
    flatLook = flatLook.Unit
    local flatRight = Vector3.new(-flatLook.Z, 0, flatLook.X)

    local forward = 0
    local strafe = 0

    if UserInputService:IsKeyDown(Enum.KeyCode.W) or UserInputService:IsKeyDown(Enum.KeyCode.Up) then
        forward += 1
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) or UserInputService:IsKeyDown(Enum.KeyCode.Down) then
        forward -= 1
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) or UserInputService:IsKeyDown(Enum.KeyCode.Right) then
        strafe += 1
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) or UserInputService:IsKeyDown(Enum.KeyCode.Left) then
        strafe -= 1
    end

    if forward == 0 and seat and math.abs(seat.ThrottleFloat) > 0.05 then
        forward = math.sign(seat.ThrottleFloat)
    end
    if strafe == 0 and seat and math.abs(seat.SteerFloat) > 0.05 then
        strafe = math.sign(seat.SteerFloat)
    end

    if forward == 0 and strafe == 0 and hum and hum.MoveDirection.Magnitude > 0.05 then
        return Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z).Unit
    end

    local dir = (flatLook * forward) + (flatRight * strafe)
    if dir.Magnitude > 0.01 then
        return dir.Unit
    end
    return Vector3.zero
end

-- Nâng và di chuyển đều toàn bộ thuyền theo phương ngang phẳng để tránh chổng mũi
local function MoveBoatLevel(boatModel, boatPart, dt, horizVel, targetCenterY, useFlyY)
    if not boatPart or IsSeaEventBoat(boatModel) then return end

    local center, halfHeight = GetModelCenterAndBounds(boatModel, boatPart)
    local nextX = center.X + horizVel.X * dt
    local nextZ = center.Z + horizVel.Z * dt
    local nextCenterY = center.Y

    if useFlyY then
        local desiredCenterY = SEA_LEVEL_Y + Config.FlyHeight + halfHeight
        nextCenterY = center.Y + (desiredCenterY - center.Y) * math.clamp(dt * 4, 0, 1)
    end

    local look = boatPart.CFrame.LookVector
    local flatLook = Vector3.new(look.X, 0, look.Z)
    if flatLook.Magnitude < 0.01 then flatLook = Vector3.new(0, 0, -1) end
    flatLook = flatLook.Unit

    local delta = Vector3.new(nextX - center.X, nextCenterY - center.Y, nextZ - center.Z)
    if boatModel and boatModel.PrimaryPart then
        local curCF = boatModel:GetPivot()
        local curPos = curCF.Position + delta
        local flatCurrentLook = Vector3.new(curCF.LookVector.X, 0, curCF.LookVector.Z)
        if flatCurrentLook.Magnitude < 0.01 then flatCurrentLook = flatLook end
        boatModel:PivotTo(CFrame.lookAt(curPos, curPos + flatCurrentLook.Unit))
    else
        local curPos = boatPart.Position + delta
        boatPart.CFrame = CFrame.lookAt(curPos, curPos + flatLook)
    end

    local vy = useFlyY and 0 or boatPart.AssemblyLinearVelocity.Y
    boatPart.AssemblyLinearVelocity = Vector3.new(horizVel.X, vy, horizVel.Z)
end

local function FindTargetIsland(islandName)
    local cleanName = string.lower(islandName)
    local searchRoots = {
        workspace:FindFirstChild("_WorldOrigin"),
        workspace:FindFirstChild("Map"),
        workspace:FindFirstChild("Locations"),
        workspace
    }
    for _, root in ipairs(searchRoots) do
        if root then
            for _, obj in ipairs(root:GetDescendants()) do
                if (obj:IsA("Model") or obj:IsA("BasePart") or obj:IsA("Folder")) then
                    local lower = string.lower(obj.Name)
                    if string.find(lower, cleanName, 1, true) then
                        return obj
                    end
                end
            end
        end
    end
    return nil
end

local waterPlatform = Instance.new("Part")
waterPlatform.Name = "SeaHubWalkPlatform"
waterPlatform.Size = Vector3.new(18, 1, 18)
waterPlatform.Anchored = true
waterPlatform.CanCollide = true
waterPlatform.Transparency = 1
waterPlatform.Parent = workspace

local lastSit = 0

local MainLoop = RunService.Heartbeat:Connect(function(dt)
    dt = math.min(dt, 0.05)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (char and hum and hrp) then return end

    if Config.NightVision then
        Lighting.FogEnd = 1e6
        Lighting.FogStart = 1e6
    end

    local isSeated = (hum.SeatPart ~= nil and (hum.SeatPart:IsA("VehicleSeat") or hum.SeatPart:IsA("Seat")))
    if Config.WalkOnWater and not isSeated then
        local floorY = SEA_LEVEL_Y + Config.WalkHeight
        waterPlatform.CanCollide = true
        waterPlatform.CFrame = CFrame.new(hrp.Position.X, floorY - 0.5, hrp.Position.Z)

        local minHrpY = floorY + 3.0
        if hrp.Position.Y < minHrpY then
            hrp.CFrame = CFrame.new(hrp.Position.X, minHrpY, hrp.Position.Z) * hrp.CFrame.Rotation
            hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 0, hrp.AssemblyLinearVelocity.Z)
        end
    else
        waterPlatform.CanCollide = false
        waterPlatform.CFrame = CFrame.new(0, -5000, 0)
    end

    local boatModel, boatPart, seat, seatedOnBoat = GetBoatTarget()

    if Config.AutoHuntIsland then
        local foundIsland = FindTargetIsland(Config.TargetIsland)
        if foundIsland then
            StatusLabel.Text = " Đã tìm thấy: " .. Config.TargetIsland
            StatusLabel.TextColor3 = Color3.fromRGB(74, 222, 128)
            Config.AutoHuntIsland = false
            Config.AutoSail = false
            return
        end
    end

    if (Config.AutoSail or Config.AutoHuntIsland) and seat and not seatedOnBoat then
        if os.clock() - lastSit > 0.7 then
            lastSit = os.clock()
            hrp.CFrame = seat.CFrame + Vector3.new(0, 2.2, 0)
            seat:Sit(hum)
        end
    end

    local canFlyBoat = Config.BoatFly and seatedOnBoat and not IsSeaEventBoat(boatModel)

    if boatPart and not IsSeaEventBoat(boatModel) then
        local horizVel = Vector3.zero
        local shouldMove = false

        if Config.AutoSail or Config.AutoHuntIsland then
            local reachedZone = false
            if Config.AutoSail and not Config.AutoHuntIsland then
                local dist = (boatPart.Position - TikiOrigin).Magnitude
                local maxDist = SeaZones[Config.TargetSea] or math.huge
                if dist >= maxDist then
                    reachedZone = true
                    StatusLabel.Text = " Đã tới vùng: " .. Config.TargetSea
                    StatusLabel.TextColor3 = Color3.fromRGB(56, 189, 248)
                end
            end

            if not reachedZone then
                local look = (seat and seat.CFrame.LookVector) or boatPart.CFrame.LookVector
                local flat = Vector3.new(look.X, 0, look.Z)
                if flat.Magnitude > 0.01 then
                    horizVel = flat.Unit * Config.BoatSpeed
                    shouldMove = true
                end
                StatusLabel.Text = " Tự chạy | Tốc độ: " .. Config.BoatSpeed
                StatusLabel.TextColor3 = Color3.fromRGB(56, 189, 248)
            end
        elseif seatedOnBoat then
            local driveDir = GetDriveVector(seat, hum)
            if driveDir.Magnitude > 0.01 then
                horizVel = driveDir * Config.BoatSpeed
                shouldMove = true
                StatusLabel.Text = " Đang lái | Tốc độ: " .. Config.BoatSpeed
                StatusLabel.TextColor3 = Color3.fromRGB(74, 222, 128)
            else
                StatusLabel.Text = " Đang ngồi thuyền | Tốc độ: " .. Config.BoatSpeed
                StatusLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
            end
        else
            StatusLabel.Text = " Thuyền trong tầm " .. BOAT_SEARCH_RANGE .. " | Tốc độ: " .. Config.BoatSpeed
            StatusLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
        end

        if shouldMove or canFlyBoat then
            MoveBoatLevel(boatModel, boatPart, dt, horizVel, SEA_LEVEL_Y + Config.FlyHeight, canFlyBoat)
        end
    else
        if Config.WalkOnWater then
            StatusLabel.Text = " Đi trên nước | Độ cao: " .. Config.WalkHeight
            StatusLabel.TextColor3 = Color3.fromRGB(74, 222, 128)
        elseif Config.AutoSail or Config.AutoHuntIsland or Config.BoatFly then
            StatusLabel.Text = " Không thấy thuyền trong tầm " .. BOAT_SEARCH_RANGE
            StatusLabel.TextColor3 = Color3.fromRGB(251, 191, 36)
        else
            StatusLabel.Text = " Sẵn sàng (Tầm tìm: " .. BOAT_SEARCH_RANGE .. ")"
            StatusLabel.TextColor3 = Color3.fromRGB(148, 163, 184)
        end
    end
end)

-- ==========================================
-- KÉO THẢ, THU GỌN & ĐÓNG MENU
-- ==========================================
local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {
        Size = minimized and UDim2.new(0, 345, 0, 42) or UDim2.new(0, 345, 0, 480)
    }):Play()
end)

CloseBtn.MouseButton1Click:Connect(function()
    Config.AutoSail = false
    Config.BoatFly = false
    Config.AutoHuntIsland = false
    Config.WalkOnWater = false
    SetNightVision(false)
    if waterPlatform then waterPlatform:Destroy() end
    if MainLoop then MainLoop:Disconnect() end
    ScreenGui:Destroy()
end)




end -- SEA EVENT MODULE

--====================================================
-- 3. VISUAL MODULE
--====================================================
do


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("BF_Visual_Hub_Gui") then
	PlayerGui:FindFirstChild("BF_Visual_Hub_Gui"):Destroy()
end

-- ==========================================
-- 1. CẤU HÌNH & DỮ LIỆU
-- ==========================================
local Config = {
	SelectedSea = 2,
	FlySpeed = 220, -- Tối đa 300 (dùng chung cho chức năng 2, 3, 4, 5)
	HitboxSize = 150,

	-- Chức năng 0: Xuyên tường chủ động (Nhân vật + Thuyền)
	BoatAndCharNoclip = false,

	-- Chức năng 1: Định vị người chơi & Hitbox
	PlayerESP = false,
	EnemyHitbox = false,
	ModHitbox = false,

	-- Chức năng 2: Định vị trái ác quỷ
	FruitESP = false,
	AutoPickupFruit = false,

	-- Chức năng 3: Định vị trái berry
	BerryESP = false,
	AutoPickupBerry = false,

	-- Chức năng 4: Di chuyển đến đảo khác (bay lên cao độ an toàn)
	AutoFlyIsland = false,
	TargetIslandName = nil,
	SafeIslandY = nil,

	-- Chức năng 5: Định vị & nhặt rương toàn server
	ChestESP = false,
	AutoCollectChest = false,
}

local FruitKeywords = {
	["Rocket"] = {"rocket"},
	["Spin"] = {"spin"},
	["Blade"] = {"blade"},
	["Chop"] = {"chop"},
	["Spring"] = {"spring"},
	["Bomb"] = {"bomb"},
	["Smoke"] = {"smoke"},
	["Spike"] = {"spike"},
	["Flame"] = {"flame"},
	["Falcon"] = {"falcon"},
	["Ice"] = {"ice"},
	["Sand"] = {"sand"},
	["Dark"] = {"dark"},
	["Diamond"] = {"diamond"},
	["Light"] = {"light"},
	["Rubber"] = {"rubber"},
	["Ghost"] = {"ghost"},
	["Revive"] = {"revive"},
	["Magma"] = {"magma"},
	["Quake"] = {"quake"},
	["Buddha"] = {"buddha"},
	["Love"] = {"love"},
	["Spider"] = {"spider"},
	["Sound"] = {"sound"},
	["Phoenix"] = {"phoenix"},
	["Portal"] = {"portal"},
	["Rumble"] = {"rumble"},
	["Pain"] = {"pain"},
	["Paw"] = {"paw"},
	["Blizzard"] = {"blizzard"},
	["Gravity"] = {"gravity"},
	["Mammoth"] = {"mammoth"},
	["T-Rex"] = {"t-rex", "trex", "t rex"},
	["Dough"] = {"dough"},
	["Shadow"] = {"shadow"},
	["Venom"] = {"venom"},
	["Control"] = {"control"},
	["Gas"] = {"gas"},
	["Spirit"] = {"spirit"},
	["Leopard"] = {"leopard"},
	["Yeti"] = {"yeti"},
	["Dragon (West)"] = {"dragon (west)", "west dragon", "dragon west"},
	["Dragon (East)"] = {"dragon (east)", "east dragon", "dragon east"},
	["Dragon"] = {"dragon"},
	["Kitsune"] = {"kitsune"},
	["Creation"] = {"creation"},
	["Eagle"] = {"eagle"},
}

local BerryNamePatterns = {
	"yellow star", "red strawberry", "blue blueberry",
	"pink blossom", "green apple", "green toad",
	"orange berry", "white berry", "purple berry",
	"starberry", "strawberry", "blueberry", "berry"
}

local SeaIslands = {
	[1] = {
		{Name = "Starter Island (Pirate)", Pos = Vector3.new(1050, 18, 1545), MapKeys = {"starter", "pirate"}},
		{Name = "Starter Island (Marine)", Pos = Vector3.new(-2573, 10, 2046), MapKeys = {"marine"}},
		{Name = "Jungle", Pos = Vector3.new(-1223, 15, 390), MapKeys = {"jungle"}},
		{Name = "Pirate Village", Pos = Vector3.new(-1181, 8, 3804), MapKeys = {"piratevillage", "village"}},
		{Name = "Desert", Pos = Vector3.new(945, 10, 4202), MapKeys = {"desert"}},
		{Name = "Frozen Village", Pos = Vector3.new(1348, 90, -1325), MapKeys = {"frozen", "snow"}},
		{Name = "Marine Fortress", Pos = Vector3.new(-4505, 24, 4260), MapKeys = {"fortress"}},
		{Name = "Skylands (Lower)", Pos = Vector3.new(-4869, 720, -2622), MapKeys = {"sky"}},
		{Name = "Skylands (Upper)", Pos = Vector3.new(-4607, 875, -1667), MapKeys = {"sky"}},
		{Name = "Prison", Pos = Vector3.new(4854, 10, 736), MapKeys = {"prison"}},
		{Name = "Colosseum", Pos = Vector3.new(-1428, 10, -3014), MapKeys = {"colosseum"}},
		{Name = "Magma Village", Pos = Vector3.new(-5231, 12, 8468), MapKeys = {"magma"}},
		{Name = "Underwater City", Pos = Vector3.new(61164, 22, 1567), MapKeys = {"underwater", "fish"}},
		{Name = "Fountain City", Pos = Vector3.new(5127, 63, 4105), MapKeys = {"fountain"}},
	},
	[2] = {
		{Name = "Kingdom of Rose", Pos = Vector3.new(-394, 122, 1245), MapKeys = {"dressrosa", "rose"}},
		{Name = "Cafe", Pos = Vector3.new(-382, 76, 290), MapKeys = {"cafe"}},
		{Name = "Green Zone", Pos = Vector3.new(-2448, 76, -3210), MapKeys = {"greenzone", "green"}},
		{Name = "Graveyard", Pos = Vector3.new(-5411, 52, -688), MapKeys = {"graveyard"}},
		{Name = "Snow Mountain", Pos = Vector3.new(753, 410, -5274), MapKeys = {"snowmountain", "snow"}},
		{Name = "Hot and Cold", Pos = Vector3.new(-5600, 18, -5000), MapKeys = {"hotandcold", "hot", "cold", "lab"}},
		{Name = "Cursed Ship", Pos = Vector3.new(923, 128, 32852), MapKeys = {"cursedship", "ship", "ghostship"}},
		{Name = "Ice Castle", Pos = Vector3.new(5409, 32, -6236), MapKeys = {"icecastle", "castle"}},
		{Name = "Forgotten Island", Pos = Vector3.new(-3032, 242, -10175), MapKeys = {"forgotten"}},
		{Name = "Dark Arena", Pos = Vector3.new(3780, 18, -3498), MapKeys = {"darkarena", "arena"}},
	},
	[3] = {
		{Name = "Port Town", Pos = Vector3.new(-290, 48, 5580), MapKeys = {"port"}},
		{Name = "Hydra Island", Pos = Vector3.new(5228, 608, 345), MapKeys = {"hydra"}},
		{Name = "Great Tree", Pos = Vector3.new(2281, 30, -6488), MapKeys = {"tree"}},
		{Name = "Floating Turtle", Pos = Vector3.new(-13274, 336, -7762), MapKeys = {"turtle"}},
		{Name = "Mansion", Pos = Vector3.new(-12463, 378, -7552), MapKeys = {"mansion"}},
		{Name = "Haunted Castle", Pos = Vector3.new(-9515, 145, 6073), MapKeys = {"haunted"}},
		{Name = "Sea of Treats (Cake Land)", Pos = Vector3.new(-2151, 74, -12395), MapKeys = {"cake"}},
		{Name = "Chocolate Island", Pos = Vector3.new(131, 28, -12480), MapKeys = {"chocolate"}},
		{Name = "Ice Cream Island", Pos = Vector3.new(-902, 82, -10988), MapKeys = {"icecream"}},
		{Name = "Peanut Island", Pos = Vector3.new(-2063, 42, -10288), MapKeys = {"peanut"}},
		{Name = "Tiki Outpost", Pos = Vector3.new(-16218, 12, 439), MapKeys = {"tiki"}},
	}
}

local function detectInitialSea()
	local placeId = game.PlaceId
	if placeId == 2753915549 then return 1 end
	if placeId == 4442272183 then return 2 end
	if placeId == 7449423635 then return 3 end
	local map = Workspace:FindFirstChild("Map")
	if map then
		if map:FindFirstChild("Turtle") or map:FindFirstChild("Hydra") then
			return 3
		elseif map:FindFirstChild("Dressrosa") or map:FindFirstChild("Swan") then
			return 2
		end
	end
	return 2
end
Config.SelectedSea = detectInitialSea()

-- ==========================================
-- 2. TRẠNG THÁI RUNTIME & FONT SẮC NÉT
-- ==========================================
local FONT_CRISP = Enum.Font.GothamBold

local Connections = {}
local ESPObjects = {}
local OriginalHitboxes = {}
local ModifiedBoatParts = {}
local VisitedChests = {}

local CachedFruits = {}
local CachedBerries = {}
local CachedChests = {}

local IsScanningNow = false
local IsFlyingActive = false
local MenuVisible = true
local ScriptDestroyed = false
local LastBerryKeyPress = 0

local function styleCrispText(lbl, textSize, color)
	lbl.Font = FONT_CRISP
	lbl.TextSize = textSize or 14
	lbl.TextScaled = false
	lbl.TextColor3 = color or Color3.fromRGB(255, 255, 255)
	lbl.TextStrokeTransparency = 0.25
	lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
end

local function trackConn(conn)
	table.insert(Connections, conn)
	return conn
end

local function getCharacter()
	return LocalPlayer.Character
end

local function getHRP(char)
	char = char or getCharacter()
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid(char)
	char = char or getCharacter()
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function hasNPCIndicators(inst)
	if not inst then return false end
	if inst:IsA("Model") then
		if inst:FindFirstChildOfClass("Humanoid") or inst:FindFirstChild("Head") then
			return true
		end
		if Players:GetPlayerFromCharacter(inst) then
			return true
		end
	end
	local ancModel = inst:FindFirstAncestorOfClass("Model")
	if ancModel then
		if ancModel:FindFirstChildOfClass("Humanoid") or ancModel:FindFirstChild("Head") then
			return true
		end
		if Players:GetPlayerFromCharacter(ancModel) then
			return true
		end
	end
	local n = string.lower(inst.Name)
	if string.find(n, "npc", 1, true) or string.find(n, "dealer", 1, true)
		or string.find(n, "quest", 1, true) or string.find(n, "shop", 1, true)
		or string.find(n, "bloxy", 1, true) or string.find(n, "misc", 1, true) then
		return true
	end
	return false
end

local function isPlayerOwned(inst)
	if not inst then return false end
	if inst:IsDescendantOf(LocalPlayer) then return true end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character and inst:IsDescendantOf(plr.Character) then
			return true
		end
		local bp = plr:FindFirstChild("Backpack")
		if bp and inst:IsDescendantOf(bp) then
			return true
		end
	end
	return false
end

-- ==========================================
-- 3. TÌM ĐẢO CHÍNH XÁC & XUYÊN TƯỜNG (0, 2, 3, 4, 5)
-- ==========================================
local function resolveIslandPosition(islandEntry)
	if not islandEntry then return nil end
	local mapFolder = Workspace:FindFirstChild("Map")
	if mapFolder and islandEntry.MapKeys then
		for _, child in ipairs(mapFolder:GetChildren()) do
			local cleanName = string.gsub(string.lower(child.Name), "[%s_%-]", "")
			for _, key in ipairs(islandEntry.MapKeys) do
				if islandEntry.Name == "Hot and Cold" and string.find(cleanName, "ship", 1, true) then
					continue
				end
				if string.find(cleanName, key, 1, true) then
					if child:IsA("Model") then
						local piv = child:GetPivot()
						if piv.Position.Magnitude > 5 then
							return piv.Position
						end
					elseif child:IsA("BasePart") then
						return child.Position
					end
				end
			end
		end
	end
	return islandEntry.Pos
end

local function isAnyAutoFlyOrPickupEnabled()
	return Config.AutoPickupFruit
		or Config.AutoPickupBerry
		or Config.AutoFlyIsland
		or Config.AutoCollectChest
end

local function shouldNoclipBeActive()
    -- Noclip is opt-in only. Auto-pickup/auto-fly must not silently disable collisions.
    return Config.BoatAndCharNoclip
end

local function setCharNoclip(enabled)
	local char = getCharacter()
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			if enabled then
				if part:GetAttribute("OrigCanCollide") == nil then
					part:SetAttribute("OrigCanCollide", part.CanCollide)
				end
				part.CanCollide = false
				part.AssemblyAngularVelocity = Vector3.zero
			else
				local orig = part:GetAttribute("OrigCanCollide")
				if orig ~= nil then
					part.CanCollide = orig
					part:SetAttribute("OrigCanCollide", nil)
				end
			end
		end
	end
end

local function restoreBoatNoclip()
	for part, origCollide in pairs(ModifiedBoatParts) do
		if part and part.Parent then
			pcall(function()
				part.CanCollide = origCollide
			end)
		end
		ModifiedBoatParts[part] = nil
	end
end

local function stepNoclipPhysics()
	local wantNoclip = shouldNoclipBeActive()
	setCharNoclip(wantNoclip)

	if not Config.BoatAndCharNoclip then
		restoreBoatNoclip()
		return
	end

	local hrp = getHRP()
	local hum = getHumanoid()
	if not hrp then return end

	local boatModels = {}
	if hum and hum.SeatPart then
		local boatModel = hum.SeatPart:FindFirstAncestorOfClass("Model")
		if boatModel and boatModel ~= getCharacter() then
			boatModels[boatModel] = true
		end
	end

	local boatsFolder = Workspace:FindFirstChild("Boats")
	if boatsFolder then
		for _, b in ipairs(boatsFolder:GetChildren()) do
			if b:IsA("Model") then
				local p = b.PrimaryPart or b:FindFirstChildWhichIsA("BasePart", true)
				if p and (p.Position - hrp.Position).Magnitude <= 95 then
					boatModels[b] = true
				end
			end
		end
	end

	for _, obj in ipairs(Workspace:GetChildren()) do
		if obj:IsA("Model") and obj ~= getCharacter() and not hasNPCIndicators(obj) then
			local seat = obj:FindFirstChildWhichIsA("VehicleSeat", true)
			local bn = string.lower(obj.Name)
			if seat or string.find(bn, "boat", 1, true) or string.find(bn, "ship", 1, true) or string.find(bn, "raft", 1, true) then
				local p = obj.PrimaryPart or (seat and seat) or obj:FindFirstChildWhichIsA("BasePart", true)
				if p and (p.Position - hrp.Position).Magnitude <= 95 then
					boatModels[obj] = true
				end
			end
		end
	end

	local activeBoatParts = {}
	for boatModel in pairs(boatModels) do
		for _, desc in ipairs(boatModel:GetDescendants()) do
			if desc:IsA("BasePart") then
				activeBoatParts[desc] = true
				if ModifiedBoatParts[desc] == nil then
					ModifiedBoatParts[desc] = desc.CanCollide
				end
				desc.CanCollide = false
			end
		end
	end

	for part, origCollide in pairs(ModifiedBoatParts) do
		if not activeBoatParts[part] then
			if part and part.Parent then
				pcall(function() part.CanCollide = origCollide end)
			end
			ModifiedBoatParts[part] = nil
		end
	end
end

local function ensureBodyMover(hrp)
	local bv = hrp:FindFirstChild("BF_FlyVelocity")
	if not bv then
		bv = Instance.new("BodyVelocity")
		bv.Name = "BF_FlyVelocity"
		bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		bv.P = 1800
		bv.Velocity = Vector3.zero
		bv.Parent = hrp
	end
	return bv
end

local function clearBodyMover()
	local hrp = getHRP()
	if hrp then
		local bv = hrp:FindFirstChild("BF_FlyVelocity")
		if bv then bv:Destroy() end
	end
end

local function flyStepToward(targetPos, dt, speedOverride)
	local char = getCharacter()
	local hrp = getHRP(char)
	local hum = getHumanoid(char)
	if not char or not hrp or not hum or hum.Health <= 0 then
		IsFlyingActive = false
		return false
	end

	IsFlyingActive = true
	setCharNoclip(true)

	if hum.Sit then
		hum.Sit = false
	end
	pcall(function()
		hum:ChangeState(Enum.HumanoidStateType.Physics)
	end)

	local speed = math.clamp(speedOverride or Config.FlySpeed, 10, 300)
	local currentPos = hrp.Position
	local delta = targetPos - currentPos
	local dist = delta.Magnitude

	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	local bv = ensureBodyMover(hrp)

	if dist <= 5.5 then
		bv.Velocity = Vector3.zero
		return true
	end

	local stepDist = math.min(dist, speed * dt)
	local nextPos = currentPos + delta.Unit * stepDist
	bv.Velocity = delta.Unit * speed
	hrp.CFrame = CFrame.lookAt(nextPos, Vector3.new(targetPos.X, targetPos.Y, targetPos.Z))
	setCharNoclip(true)
	return false
end

local function computeSafeIslandY(hrpPos, islandPos)
	local minSafeY = math.max(islandPos.Y + 8, 18)
	if hrpPos.Y < minSafeY then
		return minSafeY
	end
	return hrpPos.Y
end

-- ==========================================
-- 4. QUÉT NHẸ & NHẶT RƯƠNG NHANH
-- ==========================================
local function detectPlayerFruit(player)
	local backpack = player:FindFirstChild("Backpack")
	local char = player.Character

	local function checkTool(tool)
		if not tool or not tool:IsA("Tool") then return nil end
		local lowerName = string.lower(tool.Name)
		local bestMatch = nil
		local bestLen = 0
		for fruitName, keywords in pairs(FruitKeywords) do
			for _, kw in ipairs(keywords) do
				if string.find(lowerName, kw, 1, true) and #kw > bestLen then
					bestMatch = fruitName
					bestLen = #kw
				end
			end
		end
		if bestMatch then return bestMatch end
		if string.find(lowerName, "fruit", 1, true) then
			return tool.Name
		end
		return nil
	end

	if char then
		for _, item in ipairs(char:GetChildren()) do
			local found = checkTool(item)
			if found then return found end
		end
	end
	if backpack then
		for _, item in ipairs(backpack:GetChildren()) do
			local found = checkTool(item)
			if found then return found end
		end
	end
	return "Không có / Chưa rõ"
end

local function isBerryStr(s)
	if type(s) ~= "string" then return false end
	local l = string.lower(s)
	if string.find(l, "bush", 1, true) or string.find(l, "spawn", 1, true) then
		return false
	end
	for _, pat in ipairs(BerryNamePatterns) do
		if string.find(l, pat, 1, true) then
			return true
		end
	end
	return false
end

local function isGuidLike(s)
	if type(s) ~= "string" then return true end
	if string.match(s, "^%{?%x+%-%x+%-%x+%-%x+%-%x+%}?$") then return true end
	if #s > 24 and string.find(s, "-", 1, true) then return true end
	return false
end

local function isActualBerry(obj, part)
	if not obj or not part or not part.Parent then return false end
	local prompt = obj:IsA("ProximityPrompt") and obj or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
	if not prompt and part then
		prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
	end
	if prompt then
		if not prompt.Enabled then return false end
		local txt = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or ""))
		if isBerryStr(txt) or isBerryStr(obj.Name) or isBerryStr(part.Name) then
			return true
		end
		return false
	end
	-- Nếu không có ProximityPrompt, chỉ nhận nếu part hiển thị rõ ràng và đúng tên berry
	if part:IsA("BasePart") and part.Transparency >= 0.95 then
		return false
	end
	if isBerryStr(obj.Name) and not isGuidLike(obj.Name) then
		return true
	end
	return false
end

local function resolveItemPart(obj)
	if not obj then return nil end
	if obj:IsA("BasePart") then
		return obj
	elseif obj:IsA("Attachment") then
		return obj.Parent and obj.Parent:IsA("BasePart") and obj.Parent or obj:FindFirstAncestorWhichIsA("BasePart")
	elseif obj:IsA("ProximityPrompt") then
		local p = obj.Parent
		if p and p:IsA("BasePart") then return p end
		if p and p:IsA("Attachment") then return p.Parent and p.Parent:IsA("BasePart") and p.Parent or nil end
		return p and p:FindFirstChildWhichIsA("BasePart", true) or nil
	elseif obj:IsA("Model") then
		if obj.PrimaryPart then return obj.PrimaryPart end
		for _, d in ipairs(obj:GetChildren()) do
			if d:IsA("BasePart") then
				return d
			end
		end
		return obj:FindFirstChildWhichIsA("BasePart", true)
	elseif obj:IsA("Tool") then
		return obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true)
	end
	return nil
end

local function getBerryDisplayName(obj, part)
	local prompt = obj:IsA("ProximityPrompt") and obj or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
	if prompt and type(prompt.ObjectText) == "string" and prompt.ObjectText ~= "" and not isGuidLike(prompt.ObjectText) then
		return prompt.ObjectText
	end
	if part and part ~= obj and isBerryStr(part.Name) and not isGuidLike(part.Name) then
		return part.Name
	end
	if obj and isBerryStr(obj.Name) and not isGuidLike(obj.Name) then
		return obj.Name
	end
	return "Berry"
end

local function triggerScanAsync()
	if ScriptDestroyed or IsScanningNow then return end
	local needFruit = Config.FruitESP or Config.AutoPickupFruit
	local needBerry = Config.BerryESP or Config.AutoPickupBerry
	local needChest = Config.ChestESP or Config.AutoCollectChest
	if not (needFruit or needBerry or needChest) then return end

	IsScanningNow = true
	task.spawn(function()
		local now = os.clock()
		for chest, expTime in pairs(VisitedChests) do
			if now >= expTime or not chest or not chest.Parent then
				VisitedChests[chest] = nil
			end
		end

		local newFruits = {}
		local newBerries = {}
		local newChests = {}
		local seenF, seenB, seenC = {}, {}, {}

		local enemiesFolder = Workspace:FindFirstChild("Enemies")
		local npcFolder = Workspace:FindFirstChild("NPCs")

		local topChildren = Workspace:GetChildren()
		for i, obj in ipairs(topChildren) do
			if ScriptDestroyed then break end
			if obj ~= enemiesFolder and obj ~= npcFolder and not isPlayerOwned(obj) then
				local n = string.lower(obj.Name)

				if needFruit and not hasNPCIndicators(obj) and (obj:IsA("Tool") or obj:IsA("Model")) and string.find(n, "fruit", 1, true) then
					local isNumberedProp = string.match(n, "^fruit%.?%d+$") ~= nil
					if not isNumberedProp then
						local p = resolveItemPart(obj)
						if p and not seenF[p] then
							seenF[p] = true
							table.insert(newFruits, {
								Instance = obj, Part = p, Name = obj.Name, Pos = p.Position
							})
						end
					end
				end

				if needBerry and not hasNPCIndicators(obj) then
					local p = resolveItemPart(obj)
					if p and not seenB[p] and isActualBerry(obj, p) then
						seenB[p] = true
						table.insert(newBerries, {
							Instance = obj, Part = p, Name = getBerryDisplayName(obj, p), Pos = p.Position
						})
					end
				end

				if needChest and not VisitedChests[obj] and string.find(n, "chest", 1, true) then
					local p = resolveItemPart(obj)
					if p and not seenC[p] then
						seenC[p] = true
						table.insert(newChests, {
							Instance = obj, Part = p, Name = obj.Name, Pos = p.Position
						})
					end
				end

				if obj:IsA("Folder") or obj:IsA("Model") then
					local subList = obj:GetDescendants()
					for j, d in ipairs(subList) do
						if ScriptDestroyed then break end
						if isPlayerOwned(d) then continue end
						local dn = string.lower(d.Name)

						if needChest and not VisitedChests[d] and string.find(dn, "chest", 1, true) then
							local p = resolveItemPart(d)
							if p and not seenC[p] then
								seenC[p] = true
								table.insert(newChests, {
									Instance = d, Part = p, Name = d.Name, Pos = p.Position
								})
							end
						end

						if needBerry and not hasNPCIndicators(d) then
							if d:IsA("ProximityPrompt") or isBerryStr(dn) then
								local p = resolveItemPart(d)
								if p and not seenB[p] and isActualBerry(d, p) then
									seenB[p] = true
									table.insert(newBerries, {
										Instance = d, Part = p, Name = getBerryDisplayName(d, p), Pos = p.Position
									})
								end
							end
						end

						if needFruit and not hasNPCIndicators(d) and (d:IsA("Tool") or d:IsA("Model")) and string.find(dn, "fruit", 1, true) then
							local isNumberedProp = string.match(dn, "^fruit%.?%d+$") ~= nil
							if not isNumberedProp and not d:FindFirstChildWhichIsA("ProximityPrompt", true) then
								local p = resolveItemPart(d)
								if p and not seenF[p] then
									seenF[p] = true
									table.insert(newFruits, {
										Instance = d, Part = p, Name = d.Name, Pos = p.Position
									})
								end
							end
						end

						if j % 450 == 0 then
							task.wait()
						end
					end
				end
			end

			if i % 30 == 0 then
				task.wait()
			end
		end

		if not ScriptDestroyed then
			if needFruit then CachedFruits = newFruits end
			if needBerry then CachedBerries = newBerries end
			if needChest then CachedChests = newChests end
		end
		IsScanningNow = false
	end)
end

local function fastPickupItem(itemObj, part)
	local hrp = getHRP()
	if not hrp or not part then return end
	if firetouchinterest then
		pcall(function()
			firetouchinterest(hrp, part, 0)
			firetouchinterest(hrp, part, 1)
		end)
	end
	if itemObj and itemObj:IsA("Tool") and LocalPlayer.Character then
		pcall(function()
			itemObj.Parent = LocalPlayer.Character
		end)
	end
end

local function pressKeyEForBerry(berryObj, part)
	local now = os.clock()
	if now - LastBerryKeyPress < 0.28 then
		return
	end
	LastBerryKeyPress = now

	local prompt = nil
	if berryObj and berryObj:IsA("ProximityPrompt") then
		prompt = berryObj
	elseif berryObj then
		prompt = berryObj:FindFirstChildWhichIsA("ProximityPrompt", true)
	end
	if not prompt and part then
		prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
		if not prompt and part.Parent then
			prompt = part.Parent:FindFirstChildWhichIsA("ProximityPrompt", true)
		end
	end

	if prompt and fireproximityprompt then
		pcall(function()
			fireproximityprompt(prompt)
		end)
	end

	pcall(function()
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
		task.delay(0.05, function()
			pcall(function()
				VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
			end)
		end)
	end)

	fastPickupItem(berryObj, part)
end

-- ==========================================
-- 5. HITBOX (NGƯỜI CHƠI & MOD)
-- ==========================================
local function restoreAllHitboxes()
	for part, data in pairs(OriginalHitboxes) do
		if part and part.Parent then
			pcall(function()
				part.Size = data.Size
				part.CanCollide = data.CanCollide
				part.Transparency = data.Transparency
			end)
		end
	end
	table.clear(OriginalHitboxes)
end

local function expandTargetHitbox(model, targetSize)
	if not model or not model.Parent then return end
	local part = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
	if not part or not part:IsA("BasePart") then return end

	if not OriginalHitboxes[part] then
		OriginalHitboxes[part] = {
			Size = part.Size,
			CanCollide = part.CanCollide,
			Transparency = part.Transparency
		}
	end

	pcall(function()
		part.Size = Vector3.new(targetSize, targetSize, targetSize)
		part.CanCollide = false
		part.Transparency = 0.8
	end)
end

local function updateHitboxes()
	local activeParts = {}
	local myChar = getCharacter()
	local myHRP = getHRP(myChar)

	if Config.EnemyHitbox then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character then
				expandTargetHitbox(plr.Character, Config.HitboxSize)
				local pHRP = plr.Character:FindFirstChild("HumanoidRootPart")
				if pHRP then activeParts[pHRP] = true end
			end
		end
	end

	if Config.ModHitbox then
		local enemiesFolder = Workspace:FindFirstChild("Enemies")
		if enemiesFolder then
			for _, mob in ipairs(enemiesFolder:GetChildren()) do
				if mob:IsA("Model") then
					local hum = mob:FindFirstChildOfClass("Humanoid")
					if not hum or hum.Health > 0 then
						expandTargetHitbox(mob, Config.HitboxSize)
						local mHRP = mob:FindFirstChild("HumanoidRootPart")
						if mHRP then activeParts[mHRP] = true end
					end
				end
			end
		end
	end

	for part, data in pairs(OriginalHitboxes) do
		if not activeParts[part] then
			if part and part.Parent then
				pcall(function()
					part.Size = data.Size
					part.CanCollide = data.CanCollide
					part.Transparency = data.Transparency
				end)
			end
			OriginalHitboxes[part] = nil
		end
	end

	if (Config.EnemyHitbox or Config.ModHitbox) and myHRP then
		for part in pairs(OriginalHitboxes) do
			if part and part.Parent then
				local dist = (myHRP.Position - part.Position).Magnitude
				if dist <= (Config.HitboxSize * 0.5 + 12) then
					if myHRP.AssemblyLinearVelocity.Magnitude > 85 then
						myHRP.AssemblyLinearVelocity = myHRP.AssemblyLinearVelocity * 0.15
					end
				end
			end
		end
	end
end

-- ==========================================
-- 6. HỆ THỐNG ESP VISUAL (CHỮ SẮC NÉT, KHÔNG NHÒE)
-- ==========================================
local function clearESPGroup(groupKey)
	if not ESPObjects[groupKey] then
		ESPObjects[groupKey] = {}
		return
	end
	for key, gui in pairs(ESPObjects[groupKey]) do
		if typeof(gui) == "Instance" and gui.Parent then
			gui:Destroy()
		end
		ESPObjects[groupKey][key] = nil
	end
end

local function createBillboardESP(adornee, tagId, groupKey, text, borderColor)
	if not adornee or not adornee.Parent then return end
	ESPObjects[groupKey] = ESPObjects[groupKey] or {}
	local existing = ESPObjects[groupKey][tagId]
	if existing and existing.Parent and existing.Adornee == adornee then
		local lbl = existing:FindFirstChild("TextLabel")
		if lbl then
			lbl.Text = text
			styleCrispText(lbl, 14, Color3.fromRGB(255, 255, 255))
		end
		return
	end
	if existing then existing:Destroy() end

	local bb = Instance.new("BillboardGui")
	bb.Name = "BF_ESP_" .. groupKey
	bb.Adornee = adornee
	bb.Size = UDim2.new(0, 265, 0, 50)
	bb.StudsOffset = Vector3.new(0, 3.2, 0)
	bb.AlwaysOnTop = true
	bb.MaxDistance = math.huge -- Phạm vi định vị toàn map
	bb.Parent = PlayerGui

	local lbl = Instance.new("TextLabel")
	lbl.Name = "TextLabel"
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 0.12
	lbl.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
	lbl.TextWrapped = true
	lbl.Text = text
	styleCrispText(lbl, 14, Color3.fromRGB(255, 255, 255))
	lbl.Parent = bb

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = lbl

	local stroke = Instance.new("UIStroke")
	stroke.Color = borderColor or Color3.fromRGB(255, 255, 255)
	stroke.Thickness = 1.2
	stroke.Parent = lbl

	ESPObjects[groupKey][tagId] = bb
end

local function updatePlayerESP()
	if not Config.PlayerESP then
		clearESPGroup("Players")
		return
	end

	local myHRP = getHRP()
	local activeKeys = {}

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local head = plr.Character:FindFirstChild("Head")
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if head and hum and hum.Health > 0 then
				local key = tostring(plr.UserId)
				activeKeys[key] = true

				local lvlVal = "?"
				local dataFolder = plr:FindFirstChild("Data")
				if dataFolder and dataFolder:FindFirstChild("Level") then
					lvlVal = tostring(dataFolder.Level.Value)
				end

				local hpText = string.format("%d/%d", math.floor(hum.Health), math.floor(hum.MaxHealth))
				local fruitName = detectPlayerFruit(plr)
				local distText = myHRP and string.format(" | %.0fm", (head.Position - myHRP.Position).Magnitude) or ""

				local info = string.format(
					"%s [Lv.%s]%s\nMáu: %s | Trái: %s",
					plr.DisplayName, lvlVal, distText, hpText, fruitName
				)
				createBillboardESP(head, key, "Players", info, Color3.fromRGB(255, 110, 110))
			end
		end
	end

	for key, gui in pairs(ESPObjects["Players"] or {}) do
		if not activeKeys[key] then
			if gui then gui:Destroy() end
			ESPObjects["Players"][key] = nil
		end
	end
end

local function updateFruitESP()
	if not Config.FruitESP then
		clearESPGroup("Fruits")
		return
	end
	local myHRP = getHRP()
	local activeKeys = {}

	for idx, item in ipairs(CachedFruits) do
		if item.Part and item.Part.Parent then
			local key = tostring(item.Part) .. "_" .. idx
			activeKeys[key] = true
			local dist = myHRP and (item.Part.Position - myHRP.Position).Magnitude or 0
			local txt = string.format("🍎 %s\nKhoảng cách: %.0fm", item.Name, dist)
			createBillboardESP(item.Part, key, "Fruits", txt, Color3.fromRGB(255, 200, 50))
		end
	end

	for key, gui in pairs(ESPObjects["Fruits"] or {}) do
		if not activeKeys[key] then
			if gui then gui:Destroy() end
			ESPObjects["Fruits"][key] = nil
		end
	end
end

local function updateBerryESP()
	if not Config.BerryESP then
		clearESPGroup("Berries")
		return
	end
	local myHRP = getHRP()
	local activeKeys = {}

	for idx, item in ipairs(CachedBerries) do
		if item.Part and item.Part.Parent then
			local key = tostring(item.Part) .. "_" .. idx
			activeKeys[key] = true
			local dist = myHRP and (item.Part.Position - myHRP.Position).Magnitude or 0
			local txt = string.format("🫐 %s\nKhoảng cách: %.0fm", item.Name, dist)
			createBillboardESP(item.Part, key, "Berries", txt, Color3.fromRGB(175, 130, 255))
		end
	end

	for key, gui in pairs(ESPObjects["Berries"] or {}) do
		if not activeKeys[key] then
			if gui then gui:Destroy() end
			ESPObjects["Berries"][key] = nil
		end
	end
end

local function updateChestESP()
	if not Config.ChestESP then
		clearESPGroup("Chests")
		return
	end
	local myHRP = getHRP()
	local activeKeys = {}
	local now = os.clock()

	for idx, item in ipairs(CachedChests) do
		local exp = VisitedChests[item.Instance]
		if item.Part and item.Part.Parent and (not exp or now >= exp) then
			local key = tostring(item.Part) .. "_" .. idx
			activeKeys[key] = true
			local dist = myHRP and (item.Part.Position - myHRP.Position).Magnitude or 0
			local txt = string.format("📦 %s\nCách: %.0fm", item.Name, dist)
			createBillboardESP(item.Part, key, "Chests", txt, Color3.fromRGB(85, 240, 165))
		end
	end

	for key, gui in pairs(ESPObjects["Chests"] or {}) do
		if not activeKeys[key] then
			if gui then gui:Destroy() end
			ESPObjects["Chests"][key] = nil
		end
	end
end

-- ==========================================
-- 7. GIAO DIỆN MENU GỌN ĐẸP & CHỮ SẮC NÉT
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BF_Visual_Hub_Gui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 445, 0, 500)
MainFrame.Position = UDim2.new(0.5, -222, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = HubPages.Visual
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)
setPageFrame(MainFrame)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(80, 108, 165)
MainStroke.Thickness = 1.6
MainStroke.Parent = MainFrame
setPageFrame(MainFrame)

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 25, 38)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -135, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "BF VISUAL HUB  •  [F8] Ẩn/Hiện"
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
styleCrispText(TitleLabel, 13, Color3.fromRGB(255, 255, 255))
TitleLabel.Parent = TopBar

local HideBtn = Instance.new("TextButton")
HideBtn.Size = UDim2.new(0, 48, 0, 26)
HideBtn.Position = UDim2.new(1, -112, 0.5, -13)
HideBtn.BackgroundColor3 = Color3.fromRGB(55, 75, 115)
HideBtn.Text = "Ẩn"
styleCrispText(HideBtn, 11, Color3.fromRGB(255, 255, 255))
HideBtn.Parent = TopBar
Instance.new("UICorner", HideBtn).CornerRadius = UDim.new(0, 6)

local DestroyBtn = Instance.new("TextButton")
DestroyBtn.Size = UDim2.new(0, 54, 0, 26)
DestroyBtn.Position = UDim2.new(1, -58, 0.5, -13)
DestroyBtn.BackgroundColor3 = Color3.fromRGB(195, 45, 55)
DestroyBtn.Text = "Xóa"
styleCrispText(DestroyBtn, 11, Color3.fromRGB(255, 255, 255))
DestroyBtn.Parent = TopBar
Instance.new("UICorner", DestroyBtn).CornerRadius = UDim.new(0, 6)
HideBtn.Visible = false
DestroyBtn.Visible = false

local SeaBar = Instance.new("Frame")
SeaBar.Size = UDim2.new(1, -20, 0, 32)
SeaBar.Position = UDim2.new(0, 10, 0, 46)
SeaBar.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
SeaBar.BorderSizePixel = 0
SeaBar.Parent = MainFrame
Instance.new("UICorner", SeaBar).CornerRadius = UDim.new(0, 8)

local SeaLabel = Instance.new("TextLabel")
SeaLabel.Size = UDim2.new(0, 96, 1, 0)
SeaLabel.Position = UDim2.new(0, 8, 0, 0)
SeaLabel.BackgroundTransparency = 1
SeaLabel.Text = "Chọn Vùng Biển:"
SeaLabel.TextXAlignment = Enum.TextXAlignment.Left
styleCrispText(SeaLabel, 11, Color3.fromRGB(255, 255, 255))
SeaLabel.Parent = SeaBar

local SeaButtons = {}
local refreshIslandList

local function selectSea(seaNum)
	Config.SelectedSea = seaNum
	for s = 1, 3 do
		local btn = SeaButtons[s]
		if btn then
			if s == seaNum then
				btn.BackgroundColor3 = Color3.fromRGB(60, 138, 255)
			else
				btn.BackgroundColor3 = Color3.fromRGB(36, 44, 62)
			end
		end
	end
	if refreshIslandList then
		refreshIslandList()
	end
end

for s = 1, 3 do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 98, 0, 24)
	b.Position = UDim2.new(0, 106 + (s - 1) * 106, 0.5, -12)
	b.Text = "Sea " .. s
	styleCrispText(b, 12, Color3.fromRGB(255, 255, 255))
	b.Parent = SeaBar
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	SeaButtons[s] = b
	trackConn(b.MouseButton1Click:Connect(function()
		selectSea(s)
	end))
end

local SpeedCard = Instance.new("Frame")
SpeedCard.Size = UDim2.new(1, -20, 0, 44)
SpeedCard.Position = UDim2.new(0, 10, 0, 84)
SpeedCard.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
SpeedCard.BorderSizePixel = 0
SpeedCard.Parent = MainFrame
Instance.new("UICorner", SpeedCard).CornerRadius = UDim.new(0, 8)

local SpeedText = Instance.new("TextLabel")
SpeedText.Size = UDim2.new(1, -16, 0, 18)
SpeedText.Position = UDim2.new(0, 8, 0, 3)
SpeedText.BackgroundTransparency = 1
SpeedText.Text = "Tốc độ bay chung (2,3,4,5): " .. Config.FlySpeed .. " / 300 (Xuyên tường)"
SpeedText.TextXAlignment = Enum.TextXAlignment.Left
styleCrispText(SpeedText, 11, Color3.fromRGB(140, 230, 255))
SpeedText.Parent = SpeedCard

local SliderTrack = Instance.new("TextButton")
SliderTrack.Size = UDim2.new(1, -16, 0, 12)
SliderTrack.Position = UDim2.new(0, 8, 0, 25)
SliderTrack.BackgroundColor3 = Color3.fromRGB(40, 48, 70)
SliderTrack.Text = ""
SliderTrack.AutoButtonColor = false
SliderTrack.Parent = SpeedCard
Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(Config.FlySpeed / 300, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(70, 175, 255)
SliderFill.BorderSizePixel = 0
SliderFill.Parent = SliderTrack
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local draggingSlider = false
local function updateSliderFromX(absX)
	local rel = math.clamp((absX - SliderTrack.AbsolutePosition.X) / math.max(SliderTrack.AbsoluteSize.X, 1), 0, 1)
	local val = math.clamp(math.floor(rel * 300), 10, 300)
	Config.FlySpeed = val
	SliderFill.Size = UDim2.new(val / 300, 0, 1, 0)
	SpeedText.Text = "Tốc độ bay chung (2,3,4,5): " .. val .. " / 300 (Xuyên tường)"
end

trackConn(SliderTrack.MouseButton1Down:Connect(function(x)
	draggingSlider = true
	updateSliderFromX(x)
end))
trackConn(UserInputService.InputChanged:Connect(function(input)
	if draggingSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
		updateSliderFromX(input.Position.X)
	end
end))
trackConn(UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		draggingSlider = false
	end
end))

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -142)
ScrollFrame.Position = UDim2.new(0, 10, 0, 134)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 5
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(95, 125, 185)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 880)
ScrollFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 8)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = ScrollFrame

trackConn(ListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 14)
end))

local function createCard(titleText, height, orderIndex)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, height)
	card.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
	card.BorderSizePixel = 0
	card.LayoutOrder = orderIndex
	card.Parent = ScrollFrame
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(52, 66, 98)
	stroke.Thickness = 1.2
	stroke.Parent = card

	local hdr = Instance.new("TextLabel")
	hdr.Size = UDim2.new(1, -16, 0, 24)
	hdr.Position = UDim2.new(0, 10, 0, 4)
	hdr.BackgroundTransparency = 1
	hdr.Text = titleText
	hdr.TextXAlignment = Enum.TextXAlignment.Left
	styleCrispText(hdr, 12, Color3.fromRGB(255, 255, 255))
	hdr.Parent = card

	return card
end

local function createToggleRow(parent, labelText, yPos, initialState, onToggle)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -16, 0, 26)
	row.Position = UDim2.new(0, 8, 0, yPos)
	row.BackgroundColor3 = Color3.fromRGB(26, 33, 48)
	row.BorderSizePixel = 0
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -76, 1, 0)
	lbl.Position = UDim2.new(0, 8, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd
	styleCrispText(lbl, 11, Color3.fromRGB(255, 255, 255))
	lbl.Parent = row

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 60, 0, 20)
	btn.Position = UDim2.new(1, -66, 0.5, -10)
	styleCrispText(btn, 11, Color3.fromRGB(255, 255, 255))
	btn.Parent = row
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

	local state = initialState
	local function applyVisual()
		if state then
			btn.BackgroundColor3 = Color3.fromRGB(45, 185, 105)
			btn.Text = "BẬT"
		else
			btn.BackgroundColor3 = Color3.fromRGB(65, 75, 98)
			btn.Text = "TẮT"
		end
	end
	applyVisual()

	trackConn(btn.MouseButton1Click:Connect(function()
		state = not state
		applyVisual()
		onToggle(state)
	end))

	return btn
end

-- Mục 0: Xuyên tường Nhân vật + Thuyền
local c0 = createCard("0. Xuyên Tường Chủ Động (Nhân Vật + Thuyền)", 62, 0)
createToggleRow(c0, "Xuyên tường cho cả Nhân vật & Thuyền", 30, Config.BoatAndCharNoclip, function(v)
	Config.BoatAndCharNoclip = v
	stepNoclipPhysics()
end)

-- Mục 1
local c1 = createCard("1. Định Vị Người Chơi & Hitbox (150)", 122, 1)
createToggleRow(c1, "Hiện ESP người chơi (Tên, Lv, Máu, Trái)", 30, Config.PlayerESP, function(v)
	Config.PlayerESP = v
	if not v then clearESPGroup("Players") end
end)
createToggleRow(c1, "Phóng to Hitbox Địch (150) - Ít đẩy khi bắn", 60, Config.EnemyHitbox, function(v)
	Config.EnemyHitbox = v
	updateHitboxes()
end)
createToggleRow(c1, "Phóng to Hitbox Mod (150) - Ít đẩy khi bắn", 90, Config.ModHitbox, function(v)
	Config.ModHitbox = v
	updateHitboxes()
end)

-- Mục 2
local c2 = createCard("2. Định Vị Trái Ác Quỷ (Xuyên Tường)", 92, 2)
createToggleRow(c2, "Hiện Trái (Tên trái, Khoảng cách)", 30, Config.FruitESP, function(v)
	Config.FruitESP = v
	if v then triggerScanAsync() else clearESPGroup("Fruits") end
end)
createToggleRow(c2, "Tự động bay nhặt Trái (Xuyên tường)", 60, Config.AutoPickupFruit, function(v)
	Config.AutoPickupFruit = v
	stepNoclipPhysics()
	if v then triggerScanAsync() end
end)

-- Mục 3
local c3 = createCard("3. Định Vị Trái Berry (Xuyên Tường)", 92, 3)
createToggleRow(c3, "Hiện Berry (Tên trái, Khoảng cách)", 30, Config.BerryESP, function(v)
	Config.BerryESP = v
	if v then triggerScanAsync() else clearESPGroup("Berries") end
end)
createToggleRow(c3, "Tự động bay nhặt Berry (Bấm E khi tới)", 60, Config.AutoPickupBerry, function(v)
	Config.AutoPickupBerry = v
	stepNoclipPhysics()
	if v then triggerScanAsync() end
end)

-- Mục 4
local c4 = createCard("4. Bay Đến Đảo Khác (Xuyên Tường & Cao Độ An Toàn)", 196, 4)
createToggleRow(c4, "Bay tới đảo đã chọn (Xuyên tường)", 30, Config.AutoFlyIsland, function(v)
	Config.AutoFlyIsland = v
	if not v then
		Config.SafeIslandY = nil
	end
	stepNoclipPhysics()
end)

local IslandStatus = Instance.new("TextLabel")
IslandStatus.Size = UDim2.new(1, -16, 0, 18)
IslandStatus.Position = UDim2.new(0, 8, 0, 60)
IslandStatus.BackgroundTransparency = 1
IslandStatus.Text = "Đảo chọn: Chưa chọn | Cao độ an toàn: --"
IslandStatus.TextXAlignment = Enum.TextXAlignment.Left
styleCrispText(IslandStatus, 11, Color3.fromRGB(160, 225, 255))
IslandStatus.Parent = c4

local IslandListBox = Instance.new("ScrollingFrame")
IslandListBox.Size = UDim2.new(1, -16, 0, 108)
IslandListBox.Position = UDim2.new(0, 8, 0, 80)
IslandListBox.BackgroundColor3 = Color3.fromRGB(12, 16, 26)
IslandListBox.ScrollBarThickness = 4
IslandListBox.CanvasSize = UDim2.new(0, 0, 0, 0)
IslandListBox.Parent = c4
Instance.new("UICorner", IslandListBox).CornerRadius = UDim.new(0, 6)

local IslandLayout = Instance.new("UIListLayout")
IslandLayout.Padding = UDim.new(0, 4)
IslandLayout.Parent = IslandListBox

refreshIslandList = function()
	for _, child in ipairs(IslandListBox:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	local list = SeaIslands[Config.SelectedSea] or {}
	for _, isl in ipairs(list) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, -8, 0, 24)
		b.BackgroundColor3 = (Config.TargetIslandName == isl.Name) and Color3.fromRGB(60, 138, 255) or Color3.fromRGB(32, 40, 58)
		b.Text = isl.Name
		styleCrispText(b, 11, Color3.fromRGB(255, 255, 255))
		b.Parent = IslandListBox
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

		trackConn(b.MouseButton1Click:Connect(function()
			Config.TargetIslandName = isl.Name
			local resolvedPos = resolveIslandPosition(isl) or isl.Pos
			local hrp = getHRP()
			if hrp then
				Config.SafeIslandY = computeSafeIslandY(hrp.Position, resolvedPos)
			else
				Config.SafeIslandY = math.max(resolvedPos.Y + 8, 18)
			end
			IslandStatus.Text = string.format("Đảo: %s | Y an toàn: %.1f", isl.Name, Config.SafeIslandY)
			refreshIslandList()
		end))
	end
	IslandListBox.CanvasSize = UDim2.new(0, 0, 0, #list * 28 + 4)
end

-- Mục 5
local c5 = createCard("5. Định Vị & Nhặt Rương Toàn Server (Xuyên Tường)", 92, 5)
createToggleRow(c5, "Hiện Rương toàn server (ESP)", 30, Config.ChestESP, function(v)
	Config.ChestESP = v
	if v then triggerScanAsync() else clearESPGroup("Chests") end
end)
createToggleRow(c5, "Tự động bay nhặt Rương nhanh (Xuyên tường)", 60, Config.AutoCollectChest, function(v)
	Config.AutoCollectChest = v
	stepNoclipPhysics()
	if v then triggerScanAsync() end
end)

selectSea(Config.SelectedSea)

-- ==========================================
-- 8. VÒNG LẶP ĐIỀU KHIỂN CHÍNH
-- ==========================================
local scanTimer = 0
local espTimer = 0

trackConn(RunService.Stepped:Connect(function()
	if ScriptDestroyed then return end
	stepNoclipPhysics()
end))

trackConn(RunService.Heartbeat:Connect(function(dt)
	if ScriptDestroyed then return end

	stepNoclipPhysics()
	updateHitboxes()

	scanTimer += dt
	if scanTimer >= 5.0 then
		scanTimer = 0
		triggerScanAsync()
	end

	espTimer += dt
	if espTimer >= 0.35 then
		espTimer = 0
		updatePlayerESP()
		updateFruitESP()
		updateBerryESP()
		updateChestESP()
	end

	local handledFly = false

	-- 2. Nhặt Trái Ác Quỷ
	if Config.AutoPickupFruit then
		local hrp = getHRP()
		if #CachedFruits > 0 and hrp then
			table.sort(CachedFruits, function(a, b)
				local pa = a.Part and a.Part.Position or a.Pos
				local pb = b.Part and b.Part.Position or b.Pos
				return (pa - hrp.Position).Magnitude < (pb - hrp.Position).Magnitude
			end)
			local target = CachedFruits[1]
			if target and target.Part and target.Part.Parent and not hasNPCIndicators(target.Instance) then
				local tPos = target.Part.Position
				local arrived = flyStepToward(tPos, dt, Config.FlySpeed)
				if arrived or (tPos - hrp.Position).Magnitude <= 9 then
					fastPickupItem(target.Instance, target.Part)
				end
				handledFly = true
			end
		end
	end

	-- 3. Nhặt Berry (chỉ bay tới berry đã xác thực tồn tại, bấm phím E khi tới sát)
	if not handledFly and Config.AutoPickupBerry then
		local hrp = getHRP()
		if #CachedBerries > 0 and hrp then
			table.sort(CachedBerries, function(a, b)
				local pa = a.Part and a.Part.Position or a.Pos
				local pb = b.Part and b.Part.Position or b.Pos
				return (pa - hrp.Position).Magnitude < (pb - hrp.Position).Magnitude
			end)
			local target = CachedBerries[1]
			if target and target.Part and target.Part.Parent and isActualBerry(target.Instance, target.Part) then
				local tPos = target.Part.Position
				local arrived = flyStepToward(tPos, dt, Config.FlySpeed)
				if arrived or (tPos - hrp.Position).Magnitude <= 11 then
					pressKeyEForBerry(target.Instance, target.Part)
				end
				handledFly = true
			end
		end
	end

	-- 4. Bay đến đảo khác
	if not handledFly and Config.AutoFlyIsland and Config.TargetIslandName then
		local hrp = getHRP()
		local chosenIsland
		for _, isl in ipairs(SeaIslands[Config.SelectedSea] or {}) do
			if isl.Name == Config.TargetIslandName then
				chosenIsland = isl
				break
			end
		end
		if chosenIsland and hrp then
			local resolvedPos = resolveIslandPosition(chosenIsland) or chosenIsland.Pos
			local safeY = Config.SafeIslandY or computeSafeIslandY(hrp.Position, resolvedPos)
			Config.SafeIslandY = safeY
			local safeTargetPos = Vector3.new(resolvedPos.X, safeY, resolvedPos.Z)
			IslandStatus.Text = string.format("Đảo: %s | Y an toàn: %.1f", chosenIsland.Name, safeY)
			local arrived = flyStepToward(safeTargetPos, dt, Config.FlySpeed)
			if arrived then
				Config.AutoFlyIsland = false
				Config.SafeIslandY = nil
			end
			handledFly = true
		end
	end

	-- 5. Nhặt Rương nhanh (lọc bỏ rương đã qua trong 45s để không lặp A <-> B)
	if not handledFly and Config.AutoCollectChest then
		local hrp = getHRP()
		if #CachedChests > 0 and hrp then
			local now = os.clock()
			local bestTarget = nil
			local bestDist = math.huge
			for _, item in ipairs(CachedChests) do
				local exp = VisitedChests[item.Instance]
				if (not exp or now >= exp) and item.Part and item.Part.Parent then
					local d = (item.Part.Position - hrp.Position).Magnitude
					if d < bestDist then
						bestDist = d
						bestTarget = item
					end
				end
			end
			if bestTarget then
				local tPos = bestTarget.Part.Position
				local arrived = flyStepToward(tPos, dt, Config.FlySpeed)
				if arrived or (tPos - hrp.Position).Magnitude <= 10 then
					fastPickupItem(bestTarget.Instance, bestTarget.Part)
					VisitedChests[bestTarget.Instance] = now + 45.0
				end
				handledFly = true
			end
		end
	end

	if not handledFly and IsFlyingActive then
		IsFlyingActive = false
		clearBodyMover()
		if not shouldNoclipBeActive() then
			setCharNoclip(false)
		end
	end
end))

local function toggleMenuVisibility()
	if ScriptDestroyed then return end
	MenuVisible = not MenuVisible
	MainFrame.Visible = MenuVisible
end

trackConn(HideBtn.MouseButton1Click:Connect(toggleMenuVisibility))

local function destroyScript()
	if ScriptDestroyed then return end
	ScriptDestroyed = true

	Config.BoatAndCharNoclip = false
	Config.PlayerESP = false
	Config.EnemyHitbox = false
	Config.ModHitbox = false
	Config.FruitESP = false
	Config.AutoPickupFruit = false
	Config.BerryESP = false
	Config.AutoPickupBerry = false
	Config.AutoFlyIsland = false
	Config.ChestESP = false
	Config.AutoCollectChest = false

	clearESPGroup("Players")
	clearESPGroup("Fruits")
	clearESPGroup("Berries")
	clearESPGroup("Chests")
	restoreAllHitboxes()
	restoreBoatNoclip()
	clearBodyMover()
	setCharNoclip(false)

	for _, conn in ipairs(Connections) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(Connections)

	if ScreenGui and ScreenGui.Parent then
		ScreenGui:Destroy()
	end
end

trackConn(DestroyBtn.MouseButton1Click:Connect(destroyScript))



end -- VISUAL MODULE

--====================================================
-- 4. FARM MODULE
--====================================================
do


-- [[ BLOX FRUITS FARM - V7.2 (HORIZONTAL FLIGHT / HITBOX FIX / COMPACT MENU) ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("BF_FarmHub_V7") then
    PlayerGui:FindFirstChild("BF_FarmHub_V7"):Destroy()
end

local function detectSea()
    local pid = game.PlaceId
    if pid == 2753915549 then return 1
    elseif pid == 4442272183 then return 2
    elseif pid == 7449423635 then return 3 end

    local enemies = Workspace:FindFirstChild("Enemies")
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            local n = string.lower(m.Name)
            if string.find(n, "swan pirate") or string.find(n, "zombie") or string.find(n, "magma ninja") then
                return 2
            elseif string.find(n, "dragon crew") or string.find(n, "cookie crafter") or string.find(n, "isle outlaw") then
                return 3
            end
        end
    end
    return 1
end

local CurrentSea = detectSea()

local Config = {
    FarmLevel = false,
    FarmNearest = false,
    FarmMaterial = false,
    FarmBoss = false,
    SelectedMaterial = "Magma Ore",
    SelectedBoss = nil,
    FlySpeed = 210,
    WeaponType = "Melee",
    AutoClick = false,
    FreezeMobs = false,
    HoverHeight = 2.5,
    ClickInterval = 0.045, -- Ổn định hơn để không nuốt đòn
    AutoHaki = true,
    LowHpRetreat = true
}

local SeaQuests = {
    [1] = {
        {MinLv = 1, MaxLv = 9, Island = "Starter Island", NPC = "Bandit Quest Giver", ID = 1, Mob = "Bandit", Pos = Vector3.new(1059, 17, 1544)},
        {MinLv = 10, MaxLv = 29, Island = "Jungle", NPC = "Adventurer", ID = 1, Mob = "Monkey", Pos = Vector3.new(-1598, 37, 153)},
        {MinLv = 30, MaxLv = 59, Island = "Pirate Village", NPC = "Pirate Adventurer", ID = 1, Mob = "Pirate", Pos = Vector3.new(-1141, 5, 3827)},
        {MinLv = 60, MaxLv = 89, Island = "Desert", NPC = "Desert Adventurer", ID = 1, Mob = "Desert Bandit", Pos = Vector3.new(894, 7, 4390)},
        {MinLv = 90, MaxLv = 119, Island = "Frozen Village", NPC = "Villager", ID = 1, Mob = "Snow Bandit", Pos = Vector3.new(1386, 88, -1298)},
        {MinLv = 120, MaxLv = 149, Island = "Marine Fortress", NPC = "Marine", ID = 1, Mob = "Chief Petty Officer", Pos = Vector3.new(-5039, 29, 4324)},
        {MinLv = 150, MaxLv = 189, Island = "Skylands", NPC = "Sky Adventurer", ID = 1, Mob = "Sky Bandit", Pos = Vector3.new(-4841, 718, -2623)},
        {MinLv = 190, MaxLv = 249, Island = "Prison", NPC = "Jail Keeper", ID = 1, Mob = "Prisoner", Pos = Vector3.new(5308, 2, 474)},
        {MinLv = 250, MaxLv = 299, Island = "Colosseum", NPC = "Colosseum Quest Giver", ID = 1, Mob = "Toga Warrior", Pos = Vector3.new(-1576, 8, -2985)},
        {MinLv = 300, MaxLv = 374, Island = "Magma Village", NPC = "The Mayor", ID = 1, Mob = "Military Soldier", Pos = Vector3.new(-5316, 13, 8517)},
        {MinLv = 375, MaxLv = 449, Island = "Underwater City", NPC = "King Neptune", ID = 1, Mob = "Fishman Warrior", Pos = Vector3.new(61122, 19, 1569)},
        {MinLv = 450, MaxLv = 524, Island = "Upper Skylands", NPC = "Mole", ID = 1, Mob = "God's Guard", Pos = Vector3.new(-4721, 846, -1953)},
        {MinLv = 525, MaxLv = 9999, Island = "Fountain City", NPC = "Freezeburg Quest Giver", ID = 1, Mob = "Royal Squad", Pos = Vector3.new(5258, 39, 4050)},
    },
    [2] = {
        {MinLv = 700, MaxLv = 774, Island = "Kingdom of Rose", NPC = "Area 1 Quest Giver", ID = 1, Mob = "Raider", Pos = Vector3.new(-427, 73, 1836)},
        {MinLv = 775, MaxLv = 874, Island = "Kingdom of Rose", NPC = "Area 2 Quest Giver", ID = 1, Mob = "Swan Pirate", Pos = Vector3.new(638, 73, 918)},
        {MinLv = 875, MaxLv = 949, Island = "Green Zone", NPC = "Marine Quest Giver", ID = 1, Mob = "Marine Lieutenant", Pos = Vector3.new(-2440, 73, -3217)},
        {MinLv = 950, MaxLv = 999, Island = "Graveyard", NPC = "Graveyard Quest Giver", ID = 1, Mob = "Zombie", Pos = Vector3.new(-5494, 48, -794)},
        {MinLv = 1000, MaxLv = 1099, Island = "Snow Mountain", NPC = "Snow Mountain Quest Giver", ID = 1, Mob = "Snow Trooper", Pos = Vector3.new(605, 401, -5371)},
        {MinLv = 1100, MaxLv = 1174, Island = "Hot and Cold", NPC = "Ice Side Quest Giver", ID = 1, Mob = "Lab Subordinate", Pos = Vector3.new(-6061, 16, -5042)},
        {MinLv = 1175, MaxLv = 1249, Island = "Hot and Cold", NPC = "Fire Side Quest Giver", ID = 1, Mob = "Magma Ninja", Pos = Vector3.new(-5429, 16, -5297)},
        {MinLv = 1250, MaxLv = 1349, Island = "Cursed Ship", NPC = "Ship Quest Giver", ID = 1, Mob = "Ship Deckhand", Pos = Vector3.new(1033, 125, 32911)},
        {MinLv = 1350, MaxLv = 1424, Island = "Ice Castle", NPC = "Frost Quest Giver", ID = 1, Mob = "Arctic Warrior", Pos = Vector3.new(5667, 28, -6484)},
        {MinLv = 1425, MaxLv = 9999, Island = "Forgotten Island", NPC = "Forgotten Quest Giver", ID = 1, Mob = "Sea Soldier", Pos = Vector3.new(-3054, 236, -10142)},
    },
    [3] = {
        {MinLv = 1500, MaxLv = 1574, Island = "Port Town", NPC = "Pirate Port Quest Giver", ID = 1, Mob = "Pirate Millionaire", Pos = Vector3.new(-290, 44, 5580)},
        {MinLv = 1575, MaxLv = 1699, Island = "Hydra Island", NPC = "Dragon Crew Quest Giver", ID = 1, Mob = "Dragon Crew Warrior", Pos = Vector3.new(5833, 1016, -73)},
        {MinLv = 1700, MaxLv = 1774, Island = "Great Tree", NPC = "Marine Tree Quest Giver", ID = 1, Mob = "Marine Commodore", Pos = Vector3.new(2180, 29, -6737)},
        {MinLv = 1775, MaxLv = 1974, Island = "Floating Turtle", NPC = "Deep Forest Quest Giver", ID = 1, Mob = "Fishman Raider", Pos = Vector3.new(-13234, 332, -7625)},
        {MinLv = 1975, MaxLv = 2074, Island = "Haunted Castle", NPC = "Haunted Castle Quest Giver 1", ID = 1, Mob = "Reborn Skeleton", Pos = Vector3.new(-9479, 142, 5566)},
        {MinLv = 2075, MaxLv = 2199, Island = "Sea of Treats", NPC = "Peanut Quest Giver", ID = 1, Mob = "Peanut Scout", Pos = Vector3.new(-2104, 38, -10194)},
        {MinLv = 2200, MaxLv = 2299, Island = "Cake Land", NPC = "Cake Quest Giver 1", ID = 1, Mob = "Cookie Crafter", Pos = Vector3.new(-2022, 37, -12028)},
        {MinLv = 2300, MaxLv = 2399, Island = "Chocolate Land", NPC = "Chocolate Quest Giver 1", ID = 1, Mob = "Cocoa Warrior", Pos = Vector3.new(233, 25, -12201)},
        {MinLv = 2400, MaxLv = 2449, Island = "Candy Cane", NPC = "Candy Cane Quest Giver", ID = 1, Mob = "Candy Pirate", Pos = Vector3.new(-1150, 16, -14446)},
        {MinLv = 2450, MaxLv = 9999, Island = "Tiki Outpost", NPC = "Tiki Quest Giver 1", ID = 1, Mob = "Isle Outlaw", Pos = Vector3.new(-16547, 55, 1051)},
    }
}

local SeaMaterials = {
    [1] = {
        {Name = "Magma Ore", Label = "Dung nham (Magma Ore)", Mobs = {"Military Soldier", "Military Spy", "Magma Admiral"}, Spot = Vector3.new(-5316, 48, 8517)},
        {Name = "Angel Wings", Label = "Cánh thiên thần (Angel Wings)", Mobs = {"God's Guard", "Shanda", "Royal Squad", "Royal Soldier", "Wysper"}, Spot = Vector3.new(-4721, 875, -1953)},
        {Name = "Fish Tail", Label = "Đuôi cá (Fish Tail)", Mobs = {"Fishman Warrior", "Fishman Commando", "Fishman Lord"}, Spot = Vector3.new(61122, 55, 1569)},
    },
    [2] = {
        {Name = "Magma Ore", Label = "Dung nham (Magma Ore)", Mobs = {"Magma Ninja", "Lava Pirate"}, Spot = Vector3.new(-5429, 48, -5297)},
        {Name = "Ectoplasm", Label = "Ectoplasm", Mobs = {"Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Cursed Captain"}, Spot = Vector3.new(1033, 155, 32911)},
        {Name = "Mystic Droplet", Label = "Giọt nước thần bí (Mystic Droplet)", Mobs = {"Sea Soldier", "Water Fighter", "Tide Keeper"}, Spot = Vector3.new(-3054, 265, -10142)},
        {Name = "Radioactive Material", Label = "Vật liệu phóng xạ (Radioactive)", Mobs = {"Factory Staff"}, Spot = Vector3.new(638, 105, 918)},
    },
    [3] = {
        {Name = "Fish Tail", Label = "Đuôi cá (Fish Tail)", Mobs = {"Fishman Raider", "Fishman Captain"}, Spot = Vector3.new(-13234, 365, -7625)},
        {Name = "Conjured Cocoa", Label = "Ca cao (Conjured Cocoa)", Mobs = {"Cocoa Warrior", "Chocolate Bar Battler"}, Spot = Vector3.new(233, 62, -12201)},
        {Name = "Dragon Scale", Label = "Vảy rồng (Dragon Scale)", Mobs = {"Dragon Crew Warrior", "Dragon Crew Archer"}, Spot = Vector3.new(5833, 1045, -73)},
        {Name = "Gunpowder", Label = "Thuốc súng (Gunpowder)", Mobs = {"Pistol Billionaire"}, Spot = Vector3.new(-290, 82, 5580)},
        {Name = "Demonic Wisp", Label = "Ma trơi (Demonic Wisp)", Mobs = {"Demonic Soul"}, Spot = Vector3.new(-9516, 195, 6078)},
        {Name = "Bones", Label = "Xương (Bones)", Mobs = {"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"}, Spot = Vector3.new(-9479, 175, 5566)},
        {Name = "Fool's Gold", Label = "Vàng giả (Fool's Gold)", Mobs = {"Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion"}, Spot = Vector3.new(-16547, 82, 1051)},
    }
}

local SeaBosses = {
    [1] = {
        {Name = "The Gorilla King", Island = "Jungle", Pos = Vector3.new(-1243, 25, -456)},
        {Name = "Bobby", Island = "Pirate Village", Pos = Vector3.new(-1147, 25, 4350)},
        {Name = "Vice Admiral", Island = "Marine Fortress", Pos = Vector3.new(-4807, 30, 4360)},
        {Name = "Warden", Island = "Prison", Pos = Vector3.new(5278, 18, 799)},
        {Name = "Chief Warden", Island = "Prison", Pos = Vector3.new(5236, 18, 922)},
        {Name = "Swan", Island = "Prison", Pos = Vector3.new(5232, 18, 1044)},
        {Name = "Magma Admiral", Island = "Magma Village", Pos = Vector3.new(-5690, 32, 8740)},
        {Name = "Fishman Lord", Island = "Underwater City", Pos = Vector3.new(61460, 32, 1245)},
        {Name = "Wysper", Island = "Upper Skylands", Pos = Vector3.new(-7927, 5558, -636)},
        {Name = "Cyborg", Island = "Fountain City", Pos = Vector3.new(5550, 68, 4450)},
    },
    [2] = {
        {Name = "Diamond", Island = "Kingdom of Rose", Pos = Vector3.new(-1576, 205, -3158)},
        {Name = "Jeremy", Island = "Kingdom of Rose", Pos = Vector3.new(2006, 455, 756)},
        {Name = "Fajita", Island = "Green Zone", Pos = Vector3.new(-2086, 80, -4208)},
        {Name = "Smoke Admiral", Island = "Hot and Cold", Pos = Vector3.new(-5115, 32, -5300)},
        {Name = "Cursed Captain", Island = "Cursed Ship", Pos = Vector3.new(916, 132, 33420)},
        {Name = "Awakened Ice Admiral", Island = "Ice Castle", Pos = Vector3.new(6400, 308, -5600)},
        {Name = "Tide Keeper", Island = "Forgotten Island", Pos = Vector3.new(-3570, 130, -11555)},
        {Name = "Darkbeard", Island = "Dark Arena", Pos = Vector3.new(3677, 22, -3268)},
    },
    [3] = {
        {Name = "Stone", Island = "Port Town", Pos = Vector3.new(-1049, 48, 6791)},
        {Name = "Island Empress", Island = "Hydra Island", Pos = Vector3.new(5730, 610, 199)},
        {Name = "Kilo Admiral", Island = "Great Tree", Pos = Vector3.new(2864, 432, -7200)},
        {Name = "Captain Elephant", Island = "Floating Turtle", Pos = Vector3.new(-13376, 325, -8406)},
        {Name = "Beautiful Pirate", Island = "Floating Turtle", Pos = Vector3.new(5241, 32, 129)},
        {Name = "Cake Queen", Island = "Cake Land", Pos = Vector3.new(-709, 390, -11411)},
        {Name = "rip_indra True Form", Island = "Castle on the Sea", Pos = Vector3.new(-5344, 432, -2725)},
    }
}

local function getMaterialsForSea(sea) return SeaMaterials[sea] or SeaMaterials[1] end
local function isBossAlive(bossName)
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return false end
    local low = string.lower(bossName)
    for _, m in ipairs(enemies:GetDescendants()) do
        if m:IsA("Model") then
            local hum = m:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and string.find(string.lower(m.Name), low, 1, true) then return true end
        end
    end
    return false
end
local function getServerBossesForSea(sea)
    -- Do not hide bosses just because their model has not streamed to the client yet.
    local available = {}
    for _, b in ipairs(SeaBosses[sea] or SeaBosses[1]) do
        table.insert(available, b)
    end
    return available
end
local function syncMaterialForSea(sea)
    local mats = getMaterialsForSea(sea)
    for _, m in ipairs(mats) do
        if m.Name == Config.SelectedMaterial then return end
    end
    if mats[1] then Config.SelectedMaterial = mats[1].Name end
end
syncMaterialForSea(CurrentSea)

local function getMaterialEntry(name)
    for _, item in ipairs(getMaterialsForSea(CurrentSea)) do
        if item.Name == name then return item end
    end
    return getMaterialsForSea(CurrentSea)[1]
end
local function getBossEntry(name)
    for _, b in ipairs(SeaBosses[CurrentSea] or SeaBosses[1]) do
        if b.Name == name then return b end
    end
    return (SeaBosses[CurrentSea] or SeaBosses[1])[1]
end

-- [[ MENU GỌN ĐẸP ]] --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BF_FarmHub_V7"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 352)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -176)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = HubPages.Farm
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
setPageFrame(MainFrame)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(64, 74, 96)
Stroke.Thickness = 1.3
Stroke.Parent = MainFrame
setPageFrame(MainFrame)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 38)
Header.BackgroundColor3 = Color3.fromRGB(26, 30, 40)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 132, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "BF V7.2 • S" .. tostring(CurrentSea)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local seaBtns = {}
local rebuildMaterialPopup, rebuildBossPopup

local function applySeaSelection(sea)
    CurrentSea = sea
    syncMaterialForSea(sea)
    Title.Text = "BF V7.2 • S" .. tostring(CurrentSea)
    for s = 1, 3 do
        local b = seaBtns[s]
        if b then b.BackgroundColor3 = (s == sea) and Color3.fromRGB(58, 134, 255) or Color3.fromRGB(42, 49, 64) end
    end
    if rebuildMaterialPopup then rebuildMaterialPopup() end
    if rebuildBossPopup then rebuildBossPopup() end
end

for s = 1, 3 do
    local sb = Instance.new("TextButton")
    sb.Size = UDim2.new(0, 44, 0, 24)
    sb.Position = UDim2.new(0, 144 + (s - 1) * 48, 0.5, -12)
    sb.Text = "S" .. tostring(s)
    sb.TextColor3 = Color3.fromRGB(255, 255, 255)
    sb.Font = Enum.Font.GothamBold
    sb.TextSize = 11
    sb.Parent = Header
    Instance.new("UICorner", sb).CornerRadius = UDim.new(0, 6)
    seaBtns[s] = sb
    sb.MouseButton1Click:Connect(function() applySeaSelection(s) end)
end

local DeleteBtn = Instance.new("TextButton")
DeleteBtn.Size = UDim2.new(0, 64, 0, 24)
DeleteBtn.Position = UDim2.new(1, -74, 0.5, -12)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(200, 48, 60)
DeleteBtn.Text = "Xóa"
DeleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DeleteBtn.Font = Enum.Font.GothamBold
DeleteBtn.TextSize = 11
DeleteBtn.Parent = Header
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 6)
DeleteBtn.Visible = false

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -14, 1, -46)
Scroll.Position = UDim2.new(0, 7, 0, 42)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 3
Scroll.CanvasSize = UDim2.new(0, 0, 0, 455)
Scroll.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Scroll

local toggleRefreshers = {}
local function setExclusiveMode(activeKey)
    if not Config[activeKey] then return end
    for _, k in ipairs({"FarmLevel", "FarmNearest", "FarmMaterial", "FarmBoss"}) do
        if k ~= activeKey then Config[k] = false end
    end
end
local function refreshAllToggles()
    for _, fn in pairs(toggleRefreshers) do fn() end
end

local function makeSwitch(parent, keyName, labelText, widthScale, xPos, onChanged)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(widthScale, -3, 1, 0)
    holder.Position = UDim2.new(xPos, 1.5, 0, 0)
    holder.BackgroundColor3 = Color3.fromRGB(34, 39, 50)
    holder.Parent = parent
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -52, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 10.5
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = holder

    local track = Instance.new("TextButton")
    track.Size = UDim2.new(0, 38, 0, 20)
    track.Position = UDim2.new(1, -45, 0.5, -10)
    track.Text = ""
    track.Parent = holder
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local active = Config[keyName]
        track.BackgroundColor3 = active and Color3.fromRGB(36, 180, 96) or Color3.fromRGB(72, 79, 94)
        knob.Position = active and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    end
    refresh()
    toggleRefreshers[keyName] = refresh

    track.MouseButton1Click:Connect(function()
        Config[keyName] = not Config[keyName]
        if onChanged then onChanged() end
        refreshAllToggles()
    end)
    return holder
end

local RowFarmTop = Instance.new("Frame")
RowFarmTop.LayoutOrder = 1
RowFarmTop.Size = UDim2.new(1, -4, 0, 34)
RowFarmTop.BackgroundTransparency = 1
RowFarmTop.Parent = Scroll
makeSwitch(RowFarmTop, "FarmLevel", "Farm Level", 0.5, 0, function() if Config.FarmLevel then setExclusiveMode("FarmLevel") end end)
makeSwitch(RowFarmTop, "FarmNearest", "Quái gần", 0.5, 0.5, function() if Config.FarmNearest then setExclusiveMode("FarmNearest") end end)

local MatPopup = Instance.new("ScrollingFrame")
MatPopup.Size = UDim2.new(0, 260, 0, 190)
MatPopup.Position = UDim2.new(0.5, -130, 0.5, -95)
MatPopup.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
MatPopup.BorderSizePixel = 0
MatPopup.ScrollBarThickness = 3
MatPopup.Visible = false
MatPopup.ZIndex = 20
MatPopup.Parent = HubPages.Farm
Instance.new("UICorner", MatPopup).CornerRadius = UDim.new(0, 8)

local BossPopup = Instance.new("ScrollingFrame")
BossPopup.Size = UDim2.new(0, 270, 0, 190)
BossPopup.Position = UDim2.new(0.5, -135, 0.5, -95)
BossPopup.BackgroundColor3 = Color3.fromRGB(24, 27, 36)
BossPopup.BorderSizePixel = 0
BossPopup.ScrollBarThickness = 3
BossPopup.Visible = false
BossPopup.ZIndex = 20
BossPopup.Parent = HubPages.Farm
Instance.new("UICorner", BossPopup).CornerRadius = UDim.new(0, 8)

local MatRow = Instance.new("Frame")
MatRow.LayoutOrder = 2
MatRow.Size = UDim2.new(1, -4, 0, 34)
MatRow.BackgroundTransparency = 1
MatRow.Parent = Scroll

local MatDropdownBtn = Instance.new("TextButton")
MatDropdownBtn.Size = UDim2.new(0.58, -3, 1, 0)
MatDropdownBtn.BackgroundColor3 = Color3.fromRGB(50, 56, 70)
MatDropdownBtn.TextColor3 = Color3.fromRGB(255, 225, 110)
MatDropdownBtn.Font = Enum.Font.GothamBold
MatDropdownBtn.TextSize = 10.5
MatDropdownBtn.TextTruncate = Enum.TextTruncate.AtEnd
MatDropdownBtn.Parent = MatRow
Instance.new("UICorner", MatDropdownBtn).CornerRadius = UDim.new(0, 6)
makeSwitch(MatRow, "FarmMaterial", "NL", 0.42, 0.58, function() if Config.FarmMaterial then setExclusiveMode("FarmMaterial"); MatPopup.Visible = false end end)

rebuildMaterialPopup = function()
    for _, c in ipairs(MatPopup:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end
    local layout = MatPopup:FindFirstChildOfClass("UIListLayout") or Instance.new("UIListLayout", MatPopup)
    layout.Padding = UDim.new(0, 3)
    local mats = getMaterialsForSea(CurrentSea)
    MatPopup.CanvasSize = UDim2.new(0, 0, 0, #mats * 30 + 6)
    local cur = getMaterialEntry(Config.SelectedMaterial)
    MatDropdownBtn.Text = "NL: " .. (cur and cur.Label or "None") .. " ▼"
    for _, matInfo in ipairs(mats) do
        local opt = Instance.new("TextButton")
        opt.Size = UDim2.new(1, -6, 0, 26)
        opt.BackgroundColor3 = Color3.fromRGB(40, 46, 60)
        opt.Text = matInfo.Label
        opt.TextColor3 = Color3.fromRGB(255, 255, 255)
        opt.Font = Enum.Font.GothamSemibold
        opt.TextSize = 10.5
        opt.ZIndex = 21
        opt.Parent = MatPopup
        Instance.new("UICorner", opt).CornerRadius = UDim.new(0, 5)
        opt.MouseButton1Click:Connect(function()
            Config.SelectedMaterial = matInfo.Name
            MatDropdownBtn.Text = "NL: " .. matInfo.Label .. " ▼"
            MatPopup.Visible = false
        end)
    end
end

local BossRow = Instance.new("Frame")
BossRow.LayoutOrder = 3
BossRow.Size = UDim2.new(1, -4, 0, 34)
BossRow.BackgroundTransparency = 1
BossRow.Parent = Scroll

local BossDropdownBtn = Instance.new("TextButton")
BossDropdownBtn.Size = UDim2.new(0.58, -3, 1, 0)
BossDropdownBtn.BackgroundColor3 = Color3.fromRGB(50, 56, 70)
BossDropdownBtn.TextColor3 = Color3.fromRGB(255, 160, 120)
BossDropdownBtn.Font = Enum.Font.GothamBold
BossDropdownBtn.TextSize = 10.5
BossDropdownBtn.TextTruncate = Enum.TextTruncate.AtEnd
BossDropdownBtn.Parent = BossRow
Instance.new("UICorner", BossDropdownBtn).CornerRadius = UDim.new(0, 6)
makeSwitch(BossRow, "FarmBoss", "Boss", 0.42, 0.58, function() if Config.FarmBoss then setExclusiveMode("FarmBoss"); BossPopup.Visible = false end end)

rebuildBossPopup = function()
    for _, c in ipairs(BossPopup:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end
    local layout = BossPopup:FindFirstChildOfClass("UIListLayout") or Instance.new("UIListLayout", BossPopup)
    layout.Padding = UDim.new(0, 3)
    local alive = getServerBossesForSea(CurrentSea)
    BossPopup.CanvasSize = UDim2.new(0, 0, 0, math.max(1, #alive) * 30 + 6)
    if #alive == 0 then
        Config.SelectedBoss = nil
        BossDropdownBtn.Text = "Boss: Không có ▼"
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -6, 0, 30)
        lbl.BackgroundColor3 = Color3.fromRGB(36, 40, 52)
        lbl.Text = "Chưa có Boss trên server"
        lbl.TextColor3 = Color3.fromRGB(240, 150, 120)
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextSize = 10.5
        lbl.ZIndex = 21
        lbl.Parent = BossPopup
        Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 5)
    else
        Config.SelectedBoss = alive[1].Name
        BossDropdownBtn.Text = "Boss: " .. alive[1].Name .. " ▼"
        for _, bossInfo in ipairs(alive) do
            local opt = Instance.new("TextButton")
            opt.Size = UDim2.new(1, -6, 0, 26)
            opt.BackgroundColor3 = Color3.fromRGB(40, 46, 60)
            opt.Text = bossInfo.Name .. " (" .. bossInfo.Island .. ")"
            opt.TextColor3 = Color3.fromRGB(145, 255, 180)
            opt.Font = Enum.Font.GothamSemibold
            opt.TextSize = 10.5
            opt.ZIndex = 21
            opt.Parent = BossPopup
            Instance.new("UICorner", opt).CornerRadius = UDim.new(0, 5)
            opt.MouseButton1Click:Connect(function()
                Config.SelectedBoss = bossInfo.Name
                BossDropdownBtn.Text = "Boss: " .. bossInfo.Name .. " ▼"
                BossPopup.Visible = false
            end)
        end
    end
end

applySeaSelection(CurrentSea)
MatDropdownBtn.MouseButton1Click:Connect(function() BossPopup.Visible = false; rebuildMaterialPopup(); MatPopup.Visible = not MatPopup.Visible end)
BossDropdownBtn.MouseButton1Click:Connect(function() MatPopup.Visible = false; rebuildBossPopup(); BossPopup.Visible = not BossPopup.Visible end)
task.spawn(function()
    while ScreenGui and ScreenGui.Parent do
        if Config.FarmBoss and BossPopup.Visible then rebuildBossPopup() end
        task.wait(4)
    end
end)

local WeapRow = Instance.new("Frame")
WeapRow.LayoutOrder = 4
WeapRow.Size = UDim2.new(1, -4, 0, 34)
WeapRow.BackgroundColor3 = Color3.fromRGB(34, 39, 50)
WeapRow.Parent = Scroll
Instance.new("UICorner", WeapRow).CornerRadius = UDim.new(0, 6)

local weapList = {{Key="Melee",Label="Cận chiến"},{Key="Sword",Label="Kiếm"},{Key="Fruit",Label="Trái"},{Key="Gun",Label="Súng"}}
local weapButtons = {}
local function updateWeaponColors()
    for k, b in pairs(weapButtons) do
        local sel = (Config.WeaponType == k)
        b.BackgroundColor3 = sel and Color3.fromRGB(255, 165, 25) or Color3.fromRGB(50, 56, 70)
        b.TextColor3 = sel and Color3.fromRGB(15, 15, 15) or Color3.fromRGB(245, 245, 245)
    end
end
for i, info in ipairs(weapList) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.25, -4, 1, -6)
    b.Position = UDim2.new((i - 1) * 0.25, 2, 0, 3)
    b.Text = info.Label
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10.5
    b.Parent = WeapRow
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    weapButtons[info.Key] = b
    b.MouseButton1Click:Connect(function() Config.WeaponType = info.Key; updateWeaponColors() end)
end
updateWeaponColors()

local SpeedBox = Instance.new("Frame")
SpeedBox.LayoutOrder = 5
SpeedBox.Size = UDim2.new(1, -4, 0, 44)
SpeedBox.BackgroundColor3 = Color3.fromRGB(34, 39, 50)
SpeedBox.Parent = Scroll
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 6)

local SpeedText = Instance.new("TextLabel")
SpeedText.Size = UDim2.new(1, -12, 0, 18)
SpeedText.Position = UDim2.new(0, 8, 0, 2)
SpeedText.BackgroundTransparency = 1
SpeedText.Text = "Tốc độ bay: " .. Config.FlySpeed .. " (150 - 300)"
SpeedText.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedText.Font = Enum.Font.GothamSemibold
SpeedText.TextSize = 10.5
SpeedText.TextXAlignment = Enum.TextXAlignment.Left
SpeedText.Parent = SpeedBox

local Track = Instance.new("Frame")
Track.Size = UDim2.new(1, -16, 0, 7)
Track.Position = UDim2.new(0, 8, 0, 26)
Track.BackgroundColor3 = Color3.fromRGB(20, 23, 30)
Track.Parent = SpeedBox
Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new((Config.FlySpeed - 150) / 150, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(65, 155, 255)
Fill.Parent = Track
Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

local dragging = false
Track.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = true end end)
UserInputService.InputEnded:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
RunService.RenderStepped:Connect(function()
    if dragging and ScreenGui.Parent then
        local mx = UserInputService:GetMouseLocation().X
        local r = math.clamp((mx - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        local v = math.floor(150 + r * 150)
        Config.FlySpeed = v
        Fill.Size = UDim2.new(r, 0, 1, 0)
        SpeedText.Text = "Tốc độ bay: " .. v .. " (150 - 300)"
    end
end)

local RowOpts = Instance.new("Frame")
RowOpts.LayoutOrder = 6
RowOpts.Size = UDim2.new(1, -4, 0, 34)
RowOpts.BackgroundTransparency = 1
RowOpts.Parent = Scroll
makeSwitch(RowOpts, "AutoClick", "Auto Click", 0.5, 0)
makeSwitch(RowOpts, "FreezeMobs", "Giữ quái", 0.5, 0.5)

-- [[ HAKI J ]] --
local function isBusoActive()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HasBuso") ~= nil
end
local function pressBusoKey()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.J, false, game)
        task.wait(0.04)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.J, false, game)
    end)
end
task.spawn(function()
    task.wait(0.6)
    if Config.AutoHaki and not isBusoActive() then pressBusoKey() end
    while ScreenGui.Parent do
        if Config.AutoHaki and not isBusoActive() then pressBusoKey() end
        task.wait(2.5)
    end
end)

-- [[ BAY NGANG ỔN ĐỊNH + KHÓA QUÁI GẦN HITBOX ]] --
local function getChar() return LocalPlayer.Character end
local function holdAirborne(root, enable)
    if not root then return end
    local bv = root:FindFirstChild("BF_HoverHold")
    if enable then
        if not bv then
            bv = Instance.new("BodyVelocity"); bv.Name = "BF_HoverHold"
            bv.MaxForce = Vector3.new(1e6, 1e6, 1e6); bv.Velocity = Vector3.zero; bv.Parent = root
        end
        bv.Velocity = Vector3.zero
    elseif bv then bv:Destroy() end
end
local function setNoclip(active)
    local char = getChar()
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = not active end end
end
local function equipWeapon()
    local char = getChar()
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not char or not hum or not backpack then return end
    local function isMatch(tool)
        if not tool:IsA("Tool") then return false end
        local tip = string.lower(tool.ToolTip or "")
        if Config.WeaponType == "Melee" then return string.find(tip, "melee") ~= nil or tool:FindFirstChild("Combat") ~= nil
        elseif Config.WeaponType == "Sword" then return string.find(tip, "sword") ~= nil
        elseif Config.WeaponType == "Fruit" then return string.find(tip, "fruit") ~= nil or tool:FindFirstChild("Fruit") ~= nil
        elseif Config.WeaponType == "Gun" then return string.find(tip, "gun") ~= nil end
        return false
    end
    local cur = char:FindFirstChildOfClass("Tool")
    if cur and isMatch(cur) then return end
    for _, it in ipairs(backpack:GetChildren()) do if isMatch(it) then hum:EquipTool(it); break end end
end

local function flyHorizontalTo(targetPos, dt)
    local char = getChar()
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health <= 0 then return false end

    setNoclip(true)
    holdAirborne(root, true)

    local horizDelta = Vector3.new(targetPos.X - root.Position.X, 0, targetPos.Z - root.Position.Z)
    local waypoint = horizDelta.Magnitude > 22
        and Vector3.new(targetPos.X, math.max(root.Position.Y, targetPos.Y - 4), targetPos.Z)
        or targetPos

    local delta = waypoint - root.Position
    local dist = delta.Magnitude
    if dist <= 3.5 then
        root.AssemblyLinearVelocity = Vector3.zero
        root.CFrame = CFrame.lookAt(targetPos, Vector3.new(targetPos.X, targetPos.Y - 2, targetPos.Z))
        return true
    end

    local step = math.min(dist, Config.FlySpeed * math.min(dt, 0.05))
    local nextPos = root.Position + delta.Unit * step
    root.AssemblyLinearVelocity = Vector3.zero
    root.CFrame = CFrame.lookAt(nextPos, waypoint)
    return false
end

local mobAnchors = {}
local function lockMobsAtAnchor(centerMob, filterNames)
    if not Config.FreezeMobs or not centerMob then return end
    local cRoot = centerMob:FindFirstChild("HumanoidRootPart")
    if not cRoot then return end
    if not mobAnchors[centerMob] then mobAnchors[centerMob] = cRoot.Position end
    local anchorPos = mobAnchors[centerMob]
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return end
    for _, mob in ipairs(enemies:GetChildren()) do
        local hum = mob:FindFirstChildOfClass("Humanoid")
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        if hum and mRoot and hum.Health > 0 then
            local match = (filterNames == nil)
            if not match and type(filterNames) == "string" then match = string.find(string.lower(mob.Name), string.lower(filterNames), 1, true) ~= nil
            elseif not match and type(filterNames) == "table" then
                for _, n in ipairs(filterNames) do if string.find(string.lower(mob.Name), string.lower(n), 1, true) then match = true break end end
            end
            if match and (mRoot.Position - anchorPos).Magnitude <= 85 then
                mRoot.Anchored = true; mRoot.CanCollide = false; mRoot.AssemblyLinearVelocity = Vector3.zero
                mRoot.CFrame = CFrame.new(anchorPos)
                hum.WalkSpeed = 0; hum.JumpPower = 0
            end
        end
    end
end

local function getPlayerLevel()
    local lv = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Level")
    return (lv and lv.Value) or 1
end
local function getQuestForCurrentSea(lv)
    local list = SeaQuests[CurrentSea] or SeaQuests[1]
    for _, q in ipairs(list) do if lv >= q.MinLv and lv <= q.MaxLv then return q end end
    return list[#list]
end
local lastQuestInvoke = 0
local function requestStartQuest(q)
    if tick() - lastQuestInvoke < 1.3 then return end
    lastQuestInvoke = tick()
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q.NPC, q.ID) end)
end
local function findBestMob(filterNames)
    local root = getChar() and getChar():FindFirstChild("HumanoidRootPart")
    local enemies = Workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end
    local best, bestDist = nil, math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        local hum = mob:FindFirstChildOfClass("Humanoid")
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        if hum and mRoot and hum.Health > 0 then
            local ok = (filterNames == nil)
            if not ok and type(filterNames) == "string" then ok = string.find(string.lower(mob.Name), string.lower(filterNames), 1, true) ~= nil
            elseif not ok and type(filterNames) == "table" then
                for _, n in ipairs(filterNames) do if string.find(string.lower(mob.Name), string.lower(n), 1, true) then ok = true break end end
            end
            if ok then
                local d = (mRoot.Position - root.Position).Magnitude
                if d < bestDist then bestDist = d; best = mob end
            end
        end
    end
    return best
end
local function isPointerOverMenu()
    if not HubFrame.Visible or not HubPages.Farm.Visible or not MainFrame.Visible then return false end
    local pos = UserInputService:GetMouseLocation()
    local function inside(g)
        if not g or not g.Visible then return false end
        local tl, sz = g.AbsolutePosition, g.AbsoluteSize
        return pos.X >= tl.X and pos.X <= tl.X + sz.X and pos.Y >= tl.Y and pos.Y <= tl.Y + sz.Y
    end
    return inside(MainFrame) or inside(MatPopup) or inside(BossPopup)
end

task.spawn(function()
    while ScreenGui.Parent do
        if Config.AutoClick and not isPointerOverMenu() then
            local tool = getChar() and getChar():FindFirstChildOfClass("Tool")
            if tool then pcall(function() tool:Activate() end) end
            pcall(function()
                local pos = UserInputService:GetMouseLocation()
                VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
                task.wait(0.015)
                VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
            end)
        end
        task.wait(Config.ClickInterval)
    end
end)

local mainConn
mainConn = RunService.Heartbeat:Connect(function(dt)
    if not ScreenGui.Parent then if mainConn then mainConn:Disconnect() end return end
    local anyFarm = Config.FarmLevel or Config.FarmNearest or Config.FarmMaterial or Config.FarmBoss
    local char = getChar()
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not anyFarm then holdAirborne(root, false); setNoclip(false); return end
    if Config.LowHpRetreat and hum and root and hum.MaxHealth > 0 and (hum.Health / hum.MaxHealth) < 0.35 then
        flyHorizontalTo(root.Position + Vector3.new(0, 45, 0), dt)
        return
    end
    setNoclip(true); holdAirborne(root, true); equipWeapon()
    local targetMob, activeFilter = nil, nil
    if Config.FarmLevel then
        local q = getQuestForCurrentSea(getPlayerLevel())
        activeFilter = q.Mob
        local questGui = PlayerGui:FindFirstChild("Main") and PlayerGui.Main:FindFirstChild("Quest")
        if not (questGui and questGui.Visible) and flyHorizontalTo(q.Pos + Vector3.new(0, 4, 0), dt) then requestStartQuest(q) end
        targetMob = findBestMob(q.Mob)
        if not targetMob then flyHorizontalTo(q.Pos + Vector3.new(0, 12, 0), dt); return end
    elseif Config.FarmMaterial then
        local matInfo = getMaterialEntry(Config.SelectedMaterial)
        activeFilter = matInfo.Mobs
        targetMob = findBestMob(matInfo.Mobs)
        if not targetMob then flyHorizontalTo(matInfo.Spot, dt); return end
    elseif Config.FarmBoss then
        local bossInfo = getBossEntry(Config.SelectedBoss)
        activeFilter = bossInfo and bossInfo.Name
        targetMob = bossInfo and findBestMob(bossInfo.Name) or nil
        if not targetMob and bossInfo then flyHorizontalTo(bossInfo.Pos + Vector3.new(0, 8, 0), dt); return end
    elseif Config.FarmNearest then
        targetMob = findBestMob(nil)
    end
    if targetMob and root then
        lockMobsAtAnchor(targetMob, activeFilter)
        local anchor = mobAnchors[targetMob] or (targetMob:FindFirstChild("HumanoidRootPart") and targetMob.HumanoidRootPart.Position)
        if anchor then
            local meleeOffset = (Config.WeaponType == "Melee") and 2.4 or 4.0
            flyHorizontalTo(Vector3.new(anchor.X, anchor.Y + math.max(1.8, Config.HoverHeight), anchor.Z + meleeOffset), dt)
        end
    end
end)


DeleteBtn.MouseButton1Click:Connect(function()
    Config.FarmLevel = false; Config.FarmNearest = false; Config.FarmMaterial = false; Config.FarmBoss = false; Config.AutoClick = false
    holdAirborne(getChar() and getChar():FindFirstChild("HumanoidRootPart"), false)
    setNoclip(false)
    if mainConn then mainConn:Disconnect() end
    ScreenGui:Destroy()
end)



end -- FARM MODULE

--====================================================
-- 5. MISC MODULE
--====================================================
do


-- Blox Fruits Misc Menu (Ultra Low Graphics, No Fix Shake, Fix Crash, Hide Players/Accessories + Auto 12/12, <5, 1h; No Hop Server / No Auto Rejoin)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local GUI_NAME = "BF_Misc_Clean_UI"
local FPS_HUD_NAME = "BF_Misc_TopFPS_HUD"

local function cleanupOld(parent)
	if not parent then return end
	for _, name in ipairs({ GUI_NAME, FPS_HUD_NAME }) do
		local found = parent:FindFirstChild(name)
		if found then found:Destroy() end
	end
end

cleanupOld(CoreGui)
cleanupOld(LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui"))

local function getUIParent()
	local ok, res = pcall(function()
		if gethui then return gethui() end
		return CoreGui
	end)
	if ok and res then return res end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local UIParent = getUIParent()

local State = {
	Destroyed = false,
	AntiLag = false,
	RemoveTextures = false,
	FpsUnlocker = false,
	TargetFps = 120,
	DisableEffect = false,
	FixCrash = false,
	HidePlayersAcc = false,
	StartTime = os.clock(),
	Auto1hTriggered = false,
	Connections = {},
	SavedLighting = nil,
	SavedTerrain = nil,
	SavedQuality = nil,
	SavedPlayerStates = {},
	SavedAccessories = {},
}

local function trackConn(conn)
	table.insert(State.Connections, conn)
	return conn
end

local function corner(inst, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = inst
	return c
end

local function stroke(inst, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = col or Color3.fromRGB(48, 56, 76)
	s.Thickness = thick or 1
	s.Transparency = trans or 0.25
	s.Parent = inst
	return s
end

-- ==========================================
-- 1. FPS Ở GIỮA MÉP TRÊN MÀN HÌNH
-- ==========================================
local FpsHudGui = Instance.new("ScreenGui")
FpsHudGui.Name = FPS_HUD_NAME
FpsHudGui.ResetOnSpawn = false
FpsHudGui.IgnoreGuiInset = true
FpsHudGui.DisplayOrder = 999
FpsHudGui.Parent = UIParent

local FpsPill = Instance.new("Frame")
FpsPill.AnchorPoint = Vector2.new(0.5, 0)
FpsPill.Position = UDim2.new(0.5, 0, 0, 8)
FpsPill.Size = UDim2.new(0, 116, 0, 28)
FpsPill.BackgroundColor3 = Color3.fromRGB(16, 19, 28)
FpsPill.BackgroundTransparency = 0.15
FpsPill.Parent = FpsHudGui
corner(FpsPill, 14)
stroke(FpsPill, Color3.fromRGB(80, 150, 255), 1.2, 0.2)

local FpsLabel = Instance.new("TextLabel")
FpsLabel.Size = UDim2.new(1, 0, 1, 0)
FpsLabel.BackgroundTransparency = 1
FpsLabel.Font = Enum.Font.GothamBold
FpsLabel.TextSize = 13
FpsLabel.Text = "FPS: --"
FpsLabel.TextColor3 = Color3.fromRGB(110, 250, 160)
FpsLabel.Parent = FpsPill

local frames = 0
local accum = 0
trackConn(RunService.RenderStepped:Connect(function(dt)
	if State.Destroyed then return end
	frames += 1
	accum += dt
	if accum >= 0.35 then
		local fps = math.clamp(math.floor((frames / accum) + 0.5), 1, 999)
		frames = 0
		accum = 0
		FpsLabel.Text = "FPS: " .. tostring(fps)
		if fps >= 60 then
			FpsLabel.TextColor3 = Color3.fromRGB(110, 250, 160)
		elseif fps >= 35 then
			FpsLabel.TextColor3 = Color3.fromRGB(255, 210, 85)
		else
			FpsLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
		end
	end
end))

-- ==========================================
-- 2. HIDE PLAYERS / REMOVE ACCESSORIES (CÓ KHÔI PHỤC)
-- ==========================================
local function setCharacterHidden(char, hide)
	if not char then return end
	for _, obj in ipairs(char:GetDescendants()) do
		if obj:IsA("BasePart") then
			if hide then
				if State.SavedPlayerStates[obj] == nil then
					State.SavedPlayerStates[obj] = {
						Transparency = obj.LocalTransparencyModifier,
						CastShadow = obj.CastShadow,
					}
				end
				pcall(function()
					obj.LocalTransparencyModifier = 1
					obj.CastShadow = false
				end)
			else
				local saved = State.SavedPlayerStates[obj]
				if saved then
					pcall(function()
						obj.LocalTransparencyModifier = saved.Transparency or 0
						obj.CastShadow = saved.CastShadow
					end)
				end
			end
		elseif obj:IsA("BillboardGui") or obj:IsA("ParticleEmitter") or obj:IsA("Trail")
			or obj:IsA("Beam") or obj:IsA("Highlight") then
			if hide then
				if State.SavedPlayerStates[obj] == nil then
					State.SavedPlayerStates[obj] = { Enabled = obj.Enabled }
				end
				pcall(function() obj.Enabled = false end)
			else
				local saved = State.SavedPlayerStates[obj]
				if saved and saved.Enabled ~= nil then
					pcall(function() obj.Enabled = saved.Enabled end)
				end
			end
		end
	end
end

local function setAccessoriesHidden(char, hide)
	if not char then return end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Accessory") then
			if hide then
				if State.SavedAccessories[child] == nil then
					State.SavedAccessories[child] = child.Parent
				end
				pcall(function()
					child.Parent = nil
					for _, p in ipairs(child:GetDescendants()) do
						if p:IsA("BasePart") then
							p.LocalTransparencyModifier = 1
						end
					end
				end)
			else
				local origParent = State.SavedAccessories[child]
				if origParent and child.Parent == nil then
					pcall(function()
						child.Parent = origParent
						for _, p in ipairs(child:GetDescendants()) do
							if p:IsA("BasePart") then
								p.LocalTransparencyModifier = 0
							end
						end
					end)
				end
			end
		end
	end
end

local function applyHidePlayersAndAccessories(enable)
	State.HidePlayersAcc = enable
	if enable then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer then
				setAccessoriesHidden(plr.Character, true)
				setCharacterHidden(plr.Character, true)
			elseif LocalPlayer and LocalPlayer.Character then
				setAccessoriesHidden(LocalPlayer.Character, true)
			end
		end
	else
		for acc, origParent in pairs(State.SavedAccessories) do
			if acc and origParent and origParent.Parent then
				pcall(function()
					acc.Parent = origParent
					for _, p in ipairs(acc:GetDescendants()) do
						if p:IsA("BasePart") then
							p.LocalTransparencyModifier = 0
						end
					end
				end)
			end
		end
		State.SavedAccessories = {}

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character then
				setCharacterHidden(plr.Character, false)
			end
		end
		State.SavedPlayerStates = {}
	end
end

trackConn(Players.PlayerAdded:Connect(function(plr)
	if State.Destroyed or plr == LocalPlayer then return end
	trackConn(plr.CharacterAdded:Connect(function(char)
		task.wait(0.25)
		if not State.Destroyed and State.HidePlayersAcc then
			setAccessoriesHidden(char, true)
			setCharacterHidden(char, true)
		end
	end))
end))

for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= LocalPlayer then
		trackConn(plr.CharacterAdded:Connect(function(char)
			task.wait(0.25)
			if not State.Destroyed and State.HidePlayersAcc then
				setAccessoriesHidden(char, true)
				setCharacterHidden(char, true)
			end
		end))
	end
end

-- ==========================================
-- 3. FIX CRASH & GIẢM ĐỒ HỌA MỨC TỐI ĐA (GIỮ NPC & THUYỀN)
-- ==========================================
local function isAnyCharDesc(obj)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character and obj:IsDescendantOf(plr.Character) then
			return true
		end
	end
	return false
end

local function isProtectedNpcOrBoat(inst)
	if not inst then return false end
	local model = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
	if model and model:FindFirstChildOfClass("Humanoid") then
		return true
	end
	local cur = inst
	while cur and cur ~= workspace do
		local n = string.lower(cur.Name or "")
		if string.find(n, "boat", 1, true) or string.find(n, "ship", 1, true)
			or string.find(n, "npc", 1, true) or string.find(n, "dealer", 1, true)
			or string.find(n, "dock", 1, true) or string.find(n, "seat", 1, true)
			or string.find(n, "vehicle", 1, true) then
			return true
		end
		cur = cur.Parent
	end
	return false
end

local function isOnlyFoliage(inst)
	if not inst or isProtectedNpcOrBoat(inst) then return false end
	local n = string.lower(inst.Name or "")
	local foliageKeys = { "tree", "leaf", "leaves", "foliage", "bush", "grass", "palm", "branch", "vine", "weed" }
	for _, kw in ipairs(foliageKeys) do
		if string.find(n, kw, 1, true) then
			return true
		end
	end
	if inst.Parent and inst.Parent ~= workspace and not isProtectedNpcOrBoat(inst.Parent) then
		local pn = string.lower(inst.Parent.Name or "")
		for _, kw in ipairs(foliageKeys) do
			if string.find(pn, kw, 1, true) then
				return true
			end
		end
	end
	return false
end

local function applyPotatoLightingAndTerrain(enable)
	local terrain = workspace:FindFirstChildOfClass("Terrain")
	if enable then
		if not State.SavedLighting then
			State.SavedLighting = {
				GlobalShadows = Lighting.GlobalShadows,
				EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
				EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
				FogEnd = Lighting.FogEnd,
				Post = {},
				AtmosphereDensity = {},
			}
			for _, eff in ipairs(Lighting:GetChildren()) do
				if eff:IsA("PostEffect") then
					State.SavedLighting.Post[eff] = eff.Enabled
				elseif eff:IsA("Atmosphere") then
					State.SavedLighting.AtmosphereDensity[eff] = eff.Density
				end
			end
		end

		pcall(function()
			Lighting.GlobalShadows = false
			Lighting.EnvironmentSpecularScale = 0
			Lighting.EnvironmentDiffuseScale = 0
			Lighting.FogEnd = 1e9
            Lighting.Brightness = 1
		end)
        pcall(function()
            local render = settings().Rendering
            render.QualityLevel = Enum.QualityLevel.Level01
        end)
		for _, eff in ipairs(Lighting:GetChildren()) do
			if eff:IsA("PostEffect") then
				pcall(function() eff.Enabled = false end)
			elseif eff:IsA("Atmosphere") then
				pcall(function() eff.Density = 0 end)
			end
		end

		if terrain and not State.SavedTerrain then
			State.SavedTerrain = {
				Decoration = terrain.Decoration,
				WaterWaveSize = terrain.WaterWaveSize,
				WaterWaveSpeed = terrain.WaterWaveSpeed,
				WaterReflectance = terrain.WaterReflectance,
				WaterTransparency = terrain.WaterTransparency,
			}
			pcall(function()
				terrain.Decoration = false
				terrain.WaterWaveSize = 0
				terrain.WaterWaveSpeed = 0
				terrain.WaterReflectance = 0
				terrain.WaterTransparency = 0.9
			end)
		end
	else
		if State.SavedLighting then
			pcall(function()
				Lighting.GlobalShadows = State.SavedLighting.GlobalShadows
				Lighting.EnvironmentSpecularScale = State.SavedLighting.EnvironmentSpecularScale
				Lighting.EnvironmentDiffuseScale = State.SavedLighting.EnvironmentDiffuseScale
				Lighting.FogEnd = State.SavedLighting.FogEnd
				for eff, wasOn in pairs(State.SavedLighting.Post) do
					if eff and eff.Parent then eff.Enabled = wasOn end
				end
				for atm, dens in pairs(State.SavedLighting.AtmosphereDensity) do
					if atm and atm.Parent then atm.Density = dens end
				end
			end)
		end
		if terrain and State.SavedTerrain then
			pcall(function()
				terrain.Decoration = State.SavedTerrain.Decoration
				terrain.WaterWaveSize = State.SavedTerrain.WaterWaveSize
				terrain.WaterWaveSpeed = State.SavedTerrain.WaterWaveSpeed
				terrain.WaterReflectance = State.SavedTerrain.WaterReflectance
				terrain.WaterTransparency = State.SavedTerrain.WaterTransparency
			end)
		end
	end
end

local function cleanEffectObject(obj)
	if not obj or State.Destroyed or isProtectedNpcOrBoat(obj) then return end
	if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
		or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
		pcall(function()
			obj.Enabled = false
			if obj:IsA("ParticleEmitter") then
				obj.Rate = 0
				obj.Lifetime = NumberRange.new(0)
			end
		end)
	elseif obj:IsA("Explosion") then
		pcall(function()
			obj.Visible = false
			obj.BlastRadius = 0
		end)
	elseif obj:IsA("PointLight") or obj:IsA("SurfaceLight") or obj:IsA("SpotLight") or obj:IsA("Highlight") then
		pcall(function() obj.Enabled = false end)
	end
end

local function cleanWorldDetails(obj)
	if not obj or State.Destroyed or isAnyCharDesc(obj) or isProtectedNpcOrBoat(obj) then return end
	if obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("SurfaceAppearance") then
		pcall(function() obj:Destroy() end)
	elseif obj:IsA("SpecialMesh") and not isAnyCharDesc(obj) then
		pcall(function() obj.TextureId = "" end)
	elseif isOnlyFoliage(obj) then
		if obj:IsA("BasePart") then
			pcall(function()
				obj.Transparency = 1
				obj.CanCollide = false
				obj.CastShadow = false
			end)
		elseif obj:IsA("Model") then
			for _, p in ipairs(obj:GetDescendants()) do
				if p:IsA("BasePart") and not isProtectedNpcOrBoat(p) then
					pcall(function()
						p.Transparency = 1
						p.CanCollide = false
						p.CastShadow = false
					end)
				end
			end
		end
	elseif obj:IsA("BasePart") then
		pcall(function()
			obj.CastShadow = false
			obj.Material = Enum.Material.SmoothPlastic
			obj.MaterialVariant = ""
			obj.Reflectance = 0
		end)
	end
end

local function runCrashGuardPass()
	if State.Destroyed or not State.FixCrash then return end
	for _, eff in ipairs(Lighting:GetChildren()) do
		if eff:IsA("PostEffect") then
			pcall(function() eff.Enabled = false end)
		end
	end

	local desc = workspace:GetDescendants()
	local budget = 0
	for i = 1, #desc do
		if State.Destroyed or not State.FixCrash then break end
		local obj = desc[i]
		if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
			pcall(function()
				obj.Enabled = false
				if obj:IsA("ParticleEmitter") then obj.Rate = 0 end
			end)
			budget += 1
		elseif obj:IsA("Sound") and not isAnyCharDesc(obj) then
			pcall(function()
				if obj.Playing and obj.TimeLength > 8 then
					obj.Volume = 0
				end
			end)
		end
		if budget >= 250 then
			budget = 0
			task.wait()
		end
	end
end

trackConn(workspace.DescendantAdded:Connect(function(obj)
	if State.Destroyed then return end
	if State.DisableEffect or State.AntiLag or State.FixCrash then
		cleanEffectObject(obj)
	end
	if State.RemoveTextures or State.AntiLag then
		cleanWorldDetails(obj)
	end
	if State.HidePlayersAcc then
		local char = obj:FindFirstAncestorOfClass("Model")
		if char and Players:GetPlayerFromCharacter(char) then
			task.defer(function()
				if State.HidePlayersAcc then
					setAccessoriesHidden(char, true)
					if Players:GetPlayerFromCharacter(char) ~= LocalPlayer then
						setCharacterHidden(char, true)
					end
				end
			end)
		end
	end
end))

trackConn(Lighting.DescendantAdded:Connect(function(obj)
	if State.Destroyed then return end
	if State.DisableEffect or State.AntiLag or State.FixCrash then
		if obj:IsA("PostEffect") then
			pcall(function() obj.Enabled = false end)
		elseif obj:IsA("Atmosphere") then
			pcall(function() obj.Density = 0 end)
		end
	end
end))

local function setQualityLevel1()
	local okGs, gs = pcall(function() return UserSettings():GetService("UserGameSettings") end)
	gs = okGs and gs or nil
	if gs then
		if not State.SavedQuality then
			pcall(function() State.SavedQuality = gs.SavedQualityLevel end)
		end
		pcall(function() gs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1 end)
	end
	if typeof(setfflag) == "function" then
		pcall(setfflag, "DFIntDebugFRMOptionalMSAATriangleCount", "0")
	end
end

local function applyAntiLag(enable)
	State.AntiLag = enable
	local okGs, gs = pcall(function() return UserSettings():GetService("UserGameSettings") end)
	gs = okGs and gs or nil

	if enable then
		setQualityLevel1()
		applyPotatoLightingAndTerrain(true)
		task.spawn(function()
			local desc = workspace:GetDescendants()
			for i = 1, #desc do
				if State.Destroyed or not State.AntiLag then break end
				local obj = desc[i]
				cleanEffectObject(obj)
				cleanWorldDetails(obj)
                if obj:IsA("BasePart") then
                    pcall(function() obj.CastShadow = false; obj.Reflectance = 0 end)
                elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                    pcall(function() obj.Enabled = false end)
                end
				if i % 180 == 0 then task.wait() end
			end
		end)
	else
		if gs and State.SavedQuality then
			pcall(function() gs.SavedQualityLevel = State.SavedQuality end)
		end
		if not State.RemoveTextures then
			applyPotatoLightingAndTerrain(false)
		end
	end
end

local function applyRemoveTextures(enable)
	State.RemoveTextures = enable
	if not enable then
		if not State.AntiLag then
			applyPotatoLightingAndTerrain(false)
		end
		return
	end
	setQualityLevel1()
	applyPotatoLightingAndTerrain(true)
	task.spawn(function()
		local desc = workspace:GetDescendants()
		for i = 1, #desc do
			if State.Destroyed or not State.RemoveTextures then break end
			cleanWorldDetails(desc[i])
			if i % 350 == 0 then
				task.wait()
			end
		end
	end)
end

local function applyDisableEffect(enable)
	State.DisableEffect = enable
	if not enable then return end
	for _, eff in ipairs(Lighting:GetChildren()) do
		if eff:IsA("PostEffect") then
			pcall(function() eff.Enabled = false end)
		end
	end
	task.spawn(function()
		local desc = workspace:GetDescendants()
		for i = 1, #desc do
			if State.Destroyed or not State.DisableEffect then break end
			cleanEffectObject(desc[i])
			if i % 400 == 0 then
				task.wait()
			end
		end
	end)
end

-- ==========================================
-- 4. FPS UNLOCKER
-- ==========================================
local function setFpsCapSafe(val)
	local cap = math.clamp(tonumber(val) or 120, 15, 360)
	State.TargetFps = cap
	local fn = setfpscap or set_fps_cap or (syn and syn.set_fps_cap)
	if typeof(fn) == "function" then
		pcall(fn, cap)
	end
end

trackConn(RunService.Heartbeat:Connect(function()
	if State.Destroyed or not State.FpsUnlocker then return end
	setFpsCapSafe(State.TargetFps)
end))

-- ==========================================
-- 5. MENU GỌN ĐẸP
-- ==========================================
local MainGui = Instance.new("ScreenGui")
MainGui.Name = GUI_NAME
MainGui.ResetOnSpawn = false
MainGui.IgnoreGuiInset = true
MainGui.DisplayOrder = 100
MainGui.Parent = UIParent

local MENU_W = 316
local MENU_H = 336

local MainFrame = Instance.new("Frame")
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.53, 0)
MainFrame.Size = UDim2.new(0, MENU_W, 0, MENU_H)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 18, 26)
MainFrame.BackgroundTransparency = 0.05
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = HubPages.Misc
MainFrame.AnchorPoint = Vector2.new(0, 0)
MainFrame.Position = UDim2.new(0, 0, 0, 0)
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.Active = false
MainFrame.Draggable = false
MainFrame.BackgroundColor3 = Color3.fromRGB(39, 21, 38)
MainFrame.BackgroundTransparency = 0.18
corner(MainFrame, 10)
stroke(MainFrame, Color3.fromRGB(65, 125, 225), 1.2, 0.25)
setPageFrame(MainFrame)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 38)
Header.BackgroundColor3 = Color3.fromRGB(22, 27, 39)
Header.Parent = MainFrame
corner(Header, 10)

local Title = Instance.new("TextLabel")
Title.Position = UDim2.new(0, 12, 0, 0)
Title.Size = UDim2.new(1, -76, 1, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Text = "BLOX FRUITS • MISC ULTRA"
Title.TextColor3 = Color3.fromRGB(145, 200, 255)
Title.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Position = UDim2.new(1, -56, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(36, 44, 62)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 15
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(235, 240, 250)
MinBtn.Parent = Header
corner(MinBtn, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -28, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(48, 30, 36)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 130, 140)
CloseBtn.Parent = Header
corner(CloseBtn, 6)
MinBtn.Visible = false
CloseBtn.Visible = false

local Scroll = Instance.new("ScrollingFrame")
Scroll.Position = UDim2.new(0, 8, 0, 44)
Scroll.Size = UDim2.new(1, -16, 1, -50)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = Color3.fromRGB(80, 130, 215)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 356)
Scroll.Parent = MainFrame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 7)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Scroll

local function makeSwitchRow(order, nameText, descText, defaultOn, onToggle)
	local row = Instance.new("Frame")
	row.LayoutOrder = order
	row.Size = UDim2.new(1, -4, 0, 46)
	row.BackgroundColor3 = Color3.fromRGB(22, 27, 38)
	row.Parent = Scroll
	corner(row, 8)
	local rStroke = stroke(row, Color3.fromRGB(42, 50, 68), 1, 0.35)

	local lblName = Instance.new("TextLabel")
	lblName.Position = UDim2.new(0, 10, 0, 5)
	lblName.Size = UDim2.new(1, -66, 0, 17)
	lblName.BackgroundTransparency = 1
	lblName.Font = Enum.Font.GothamBold
	lblName.TextSize = 12
	lblName.TextXAlignment = Enum.TextXAlignment.Left
	lblName.Text = nameText
	lblName.TextColor3 = Color3.fromRGB(240, 245, 255)
	lblName.Parent = row

	local lblDesc = Instance.new("TextLabel")
	lblDesc.Position = UDim2.new(0, 10, 0, 23)
	lblDesc.Size = UDim2.new(1, -66, 0, 18)
	lblDesc.BackgroundTransparency = 1
	lblDesc.Font = Enum.Font.Gotham
	lblDesc.TextSize = 10
	lblDesc.TextXAlignment = Enum.TextXAlignment.Left
	lblDesc.TextTruncate = Enum.TextTruncate.AtEnd
	lblDesc.Text = descText
	lblDesc.TextColor3 = Color3.fromRGB(155, 170, 195)
	lblDesc.Parent = row

	local pill = Instance.new("TextButton")
	pill.Size = UDim2.new(0, 44, 0, 22)
	pill.Position = UDim2.new(1, -54, 0.5, -11)
	pill.BackgroundColor3 = defaultOn and Color3.fromRGB(42, 155, 98) or Color3.fromRGB(46, 54, 72)
	pill.Text = ""
	pill.AutoButtonColor = false
	pill.Parent = row
	corner(pill, 11)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 16, 0, 16)
	knob.Position = defaultOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
	knob.BackgroundColor3 = defaultOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(205, 215, 230)
	knob.Parent = pill
	corner(knob, 8)

	local isOn = defaultOn and true or false

	local function setVisual(stateVal, fireCb)
		isOn = stateVal and true or false
		TweenService:Create(pill, TweenInfo.new(0.15), {
			BackgroundColor3 = isOn and Color3.fromRGB(42, 155, 98) or Color3.fromRGB(46, 54, 72)
		}):Play()
		TweenService:Create(knob, TweenInfo.new(0.15), {
			Position = isOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = isOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(205, 215, 230)
		}):Play()
		rStroke.Color = isOn and Color3.fromRGB(65, 200, 130) or Color3.fromRGB(42, 50, 68)
		if fireCb and onToggle then
			onToggle(isOn)
		end
	end

	if isOn then
		setVisual(true, true)
	end

	pill.MouseButton1Click:Connect(function()
		setVisual(not isOn, true)
	end)

	return {
		Set = setVisual,
		Get = function() return isOn end,
	}
end

makeSwitchRow(1, "Anti Lag / Ultra Boost", "Potato graphics, phẳng nước, tắt bóng & lá cây", false, applyAntiLag)
makeSwitchRow(2, "Remove Textures / Max Low", "Xoá texture/mesh map, giữ NPC & thuyền", false, applyRemoveTextures)

local boostAllBtn = Instance.new("TextButton")
boostAllBtn.Name = "BoostAllButton"
boostAllBtn.LayoutOrder = 3
boostAllBtn.Size = UDim2.new(1, -4, 0, 36)
boostAllBtn.BackgroundColor3 = Color3.fromRGB(42, 155, 98)
boostAllBtn.Text = "⚡ BẬT NHANH TẤT CẢ BOOST"
boostAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
boostAllBtn.Font = Enum.Font.GothamBold
boostAllBtn.TextSize = 12
boostAllBtn.Parent = Scroll
corner(boostAllBtn, 8)
boostAllBtn.MouseButton1Click:Connect(function()
    applyAntiLag(true)
    applyRemoveTextures(true)
    applyDisableEffect(true)
    State.FixCrash = true
    runCrashGuardPass()
    setFpsCapSafe(60)
    State.FpsUnlocker = false -- avoid repeatedly forcing an unstable high cap
    boostAllBtn.Text = "✓ BOOST ĐÃ BẬT • FPS cap 60"
end)

local fpsRow = Instance.new("Frame")
fpsRow.LayoutOrder = 4
fpsRow.Size = UDim2.new(1, -4, 0, 52)
fpsRow.BackgroundColor3 = Color3.fromRGB(22, 27, 38)
fpsRow.Parent = Scroll
corner(fpsRow, 8)
local fpsStroke = stroke(fpsRow, Color3.fromRGB(42, 50, 68), 1, 0.35)

local fpsLbl = Instance.new("TextLabel")
fpsLbl.Position = UDim2.new(0, 10, 0, 5)
fpsLbl.Size = UDim2.new(1, -66, 0, 17)
fpsLbl.BackgroundTransparency = 1
fpsLbl.Font = Enum.Font.GothamBold
fpsLbl.TextSize = 12
fpsLbl.TextXAlignment = Enum.TextXAlignment.Left
fpsLbl.Text = "FPS Unlocker (Mức ổn định)"
fpsLbl.TextColor3 = Color3.fromRGB(240, 245, 255)
fpsLbl.Parent = fpsRow

local capSub = Instance.new("TextLabel")
capSub.Position = UDim2.new(0, 10, 0, 26)
capSub.Size = UDim2.new(0, 82, 0, 20)
capSub.BackgroundTransparency = 1
capSub.Font = Enum.Font.Gotham
capSub.TextSize = 11
capSub.TextXAlignment = Enum.TextXAlignment.Left
capSub.Text = "Giới hạn FPS:"
capSub.TextColor3 = Color3.fromRGB(155, 170, 195)
capSub.Parent = fpsRow

local capInput = Instance.new("TextBox")
capInput.Size = UDim2.new(0, 56, 0, 20)
capInput.Position = UDim2.new(0, 94, 0, 26)
capInput.BackgroundColor3 = Color3.fromRGB(14, 18, 26)
capInput.Font = Enum.Font.GothamBold
capInput.TextSize = 11
capInput.Text = tostring(State.TargetFps)
capInput.TextColor3 = Color3.fromRGB(130, 215, 255)
capInput.Parent = fpsRow
corner(capInput, 5)
stroke(capInput, Color3.fromRGB(65, 105, 165), 1, 0.25)

capInput.FocusLost:Connect(function()
	local n = math.clamp(math.floor(tonumber(capInput.Text) or 120), 15, 360)
	capInput.Text = tostring(n)
	setFpsCapSafe(n)
end)

local fpsPill = Instance.new("TextButton")
fpsPill.Size = UDim2.new(0, 44, 0, 22)
fpsPill.Position = UDim2.new(1, -54, 0.5, -11)
fpsPill.BackgroundColor3 = Color3.fromRGB(46, 54, 72)
fpsPill.Text = ""
fpsPill.AutoButtonColor = false
fpsPill.Parent = fpsRow
corner(fpsPill, 11)

local fpsKnob = Instance.new("Frame")
fpsKnob.Size = UDim2.new(0, 16, 0, 16)
fpsKnob.Position = UDim2.new(0, 3, 0.5, -8)
fpsKnob.BackgroundColor3 = Color3.fromRGB(205, 215, 230)
fpsKnob.Parent = fpsPill
corner(fpsKnob, 8)

local fpsOn = false
fpsPill.MouseButton1Click:Connect(function()
	fpsOn = not fpsOn
	State.FpsUnlocker = fpsOn
	TweenService:Create(fpsPill, TweenInfo.new(0.15), {
		BackgroundColor3 = fpsOn and Color3.fromRGB(42, 155, 98) or Color3.fromRGB(46, 54, 72)
	}):Play()
	TweenService:Create(fpsKnob, TweenInfo.new(0.15), {
		Position = fpsOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
		BackgroundColor3 = fpsOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(205, 215, 230)
	}):Play()
	fpsStroke.Color = fpsOn and Color3.fromRGB(65, 200, 130) or Color3.fromRGB(42, 50, 68)
	if fpsOn then
		setFpsCapSafe(tonumber(capInput.Text) or 120)
	end
end)

makeSwitchRow(4, "Disable Effect", "Tắt toàn bộ hiệu ứng chiêu, hạt & ánh sáng phụ", false, applyDisableEffect)

makeSwitchRow(5, "Fix Crash", "Dọn hiệu ứng/âm thanh nặng theo lô khi treo lâu", false, function(v)
	State.FixCrash = v
	if v then
		task.spawn(runCrashGuardPass)
	end
end)

local hideAccSwitch = makeSwitchRow(
	6,
	"Hide Players / Remove Acc",
	"Ẩn người/phụ kiện • Auto bật 12/12 hoặc 1h, tắt <5",
	false,
	function(v)
		applyHidePlayersAndAccessories(v)
	end
)

-- Vòng lặp kiểm tra tự động cho Hide Players / Remove Accessories (12/12, < 5 người, sau 1h) & Fix Crash
task.spawn(function()
	while not State.Destroyed do
		task.wait(2)
		if State.Destroyed then break end

		local plrCount = #Players:GetPlayers()
		local elapsed = os.clock() - State.StartTime

		if elapsed >= 3600 and not State.Auto1hTriggered then
			State.Auto1hTriggered = true
			if not State.HidePlayersAcc then
				hideAccSwitch.Set(true, true)
			end
		end

		if plrCount >= 12 and not State.HidePlayersAcc then
			hideAccSwitch.Set(true, true)
		elseif plrCount < 5 and State.HidePlayersAcc then
			hideAccSwitch.Set(false, true)
		end

		if State.FixCrash then
			runCrashGuardPass()
		end
	end
end)

local isMin = false
MinBtn.MouseButton1Click:Connect(function()
	isMin = not isMin
	MinBtn.Text = isMin and "+" or "-"
	Scroll.Visible = not isMin
	TweenService:Create(MainFrame, TweenInfo.new(0.16), {
		Size = isMin and UDim2.new(0, MENU_W, 0, 38) or UDim2.new(0, MENU_W, 0, MENU_H)
	}):Play()
end)

CloseBtn.MouseButton1Click:Connect(function()
	if State.Destroyed then return end
	State.Destroyed = true
	State.FpsUnlocker = false
	State.FixCrash = false
	if State.HidePlayersAcc then
		applyHidePlayersAndAccessories(false)
	end
	for _, c in ipairs(State.Connections) do
		pcall(function() c:Disconnect() end)
	end
	State.Connections = {}
	if MainGui then pcall(function() MainGui:Destroy() end) end
	if FpsHudGui then pcall(function() FpsHudGui:Destroy() end) end
end)



end -- MISC MODULE

-- Chọn trang mặc định PvP sau khi cả 5 trang đã được dựng xong.
selectHubPage("PVP")
