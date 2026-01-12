-- ===========================================
-- Z7F SCRIPT V5.0.0
-- DEVELOPER: Z7F
-- ===========================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- ===========================================
-- 🔒 قائمة المحميين
-- ===========================================

local ProtectedUsers = {
    local ProtectedUsers = {
	["1il5f"] = true,
	["1il5i"] = true,
	["eyad51533"] = true,
	["noor105320"] = true,
	["JP_EB15"] = true
	
}

-- ===========================================
-- 🚫 قائمة المحظورين
-- ===========================================

local BannedUsers = {
["TM_704"] = true,
    ["704_TM"] = true,
    ["704_TMMA1"] = true,
    ["nan_dihanix"] = true,
    ["Si07Ac"] = true,
    ["33yahya"] = true,
    ["m_avig"] = true,
    ["7_rgh1"] = true,
    ["Jdvdhvsbx"] = true
}

-- ===========================================
-- 🔔 دالة إظهار رسالة الحماية
-- ===========================================

local function ShowProtectedMessage(username)
    local gui = Instance.new("ScreenGui", CoreGui)
    gui.ResetOnSpawn = false

    local baseWidth = 200
    local extraWidth = math.clamp(#username * 8, 0, 200)
    local frameWidth = baseWidth + extraWidth

    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, frameWidth, 0, 70)
    frame.Position = UDim2.new(1, frameWidth, 1, -120)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.BackgroundTransparency = 0.4
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

    local icon = Instance.new("ImageLabel", frame)
    icon.Size = UDim2.new(0, 55, 0, 55)
    icon.Position = UDim2.new(0, 8, 0.5, -27)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://13722469288"

    local txt = Instance.new("TextLabel", frame)
    txt.Size = UDim2.new(1, -70, 1, 0)
    txt.Position = UDim2.new(0, 68, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 18
    txt.TextColor3 = Color3.fromRGB(255, 255, 255)
    txt.TextWrapped = true
    txt.Text = "الاعب (" .. username .. ") محمي من مطور السكربت"

    local gradient = Instance.new("UIGradient", txt)
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 180, 180)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 180, 180))
    })
    gradient.Offset = Vector2.new(-1, 0)

    local tweenGlow = TweenService:Create(
        gradient,
        TweenInfo.new(1.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true),
        {Offset = Vector2.new(1, 0)}
    )
    tweenGlow:Play()

    TweenService:Create(
        frame,
        TweenInfo.new(0.35, Enum.EasingStyle.Quad),
        {Position = UDim2.new(1, -frameWidth, 1, -120)}
    ):Play()

    task.delay(7, function()
        local out = TweenService:Create(
            frame,
            TweenInfo.new(0.35, Enum.EasingStyle.Quad),
            {Position = UDim2.new(1, frameWidth, 1, -120)}
        )
        out:Play()
        out.Completed:Connect(function()
            gui:Destroy()
        end)
    end)
end

-- ===========================================
-- 🔒 فحص إذا اللاعب محمي
-- ===========================================

if ProtectedUsers[LocalPlayer.Name] then
    ShowProtectedMessage(LocalPlayer.Name)
end

-- ===========================================
-- 🚫 فحص إذا اللاعب محظور
-- ===========================================

if BannedUsers[LocalPlayer.Name] then
    local gui = Instance.new("ScreenGui")
    gui.Parent = CoreGui
    gui.ResetOnSpawn = false

    local bg = Instance.new("ImageLabel", gui)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundTransparency = 1
    bg.Image = "rbxassetid://8991722426"

    local txt = Instance.new("TextLabel", bg)
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 32
    txt.TextColor3 = Color3.fromRGB(255, 0, 0)
    txt.TextWrapped = true
    txt.Text = "بنعالي يازبال محروم من سكربتي واحلم انك تشغله ياكلب بنعالي يلا ختفو"

    while true do
        task.wait(1e9)
    end
    return
end

-- ===========================================
-- 🔧 نظام منع الموت والتجميد
-- ===========================================

local Fixing = false
local Connections = {}

local function DisconnectAll()
    for _, c in pairs(Connections) do
        if c.Connected then
            c:Disconnect()
        end
    end
    table.clear(Connections)
end

local function fixMovement()
    if Fixing then
        return
    end
    Fixing = true

    DisconnectAll()

    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then
        Fixing = false
        return
    end

    hum.AutoRotate = true
    hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)

    local function antiForcedSit()
        if hum and hum.Parent then
            if hum:GetState() ~= Enum.HumanoidStateType.Jumping and hum:GetState() ~= Enum.HumanoidStateType.Freefall and hum:GetState() ~= Enum.HumanoidStateType.Swimming then
                hum.Sit = true
            end
        end
    end

    Connections["HB"] = RunService.Heartbeat:Connect(antiForcedSit)
    Connections["Sit"] = hum:GetPropertyChangedSignal("Sit"):Connect(antiForcedSit)

    task.spawn(function()
        while hum and hum.Parent do
            antiForcedSit()
            task.wait(0.05)
        end
    end)

    Fixing = false
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.3)
    fixMovement()
end)

if LocalPlayer.Character then
    task.wait(0.3)
    fixMovement()
end

-- ===========================================
-- 🎬 شاشة البداية
-- ===========================================

task.spawn(function()
    local screenGui = Instance.new("ScreenGui")
    screenGui.ResetOnSpawn = false
    screenGui.Parent = CoreGui

    local bg = Instance.new("Frame", screenGui)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 1

    local img = Instance.new("ImageLabel", bg)
    img.Size = UDim2.new(1, 0, 1, 0)
    img.BackgroundTransparency = 1
    img.Image = "rbxassetid://16264019547"
    img.ImageTransparency = 1

    local label = Instance.new("TextLabel", bg)
    label.Size = UDim2.new(0.8, 0, 0.2, 0)
    label.Position = UDim2.new(0.1, 0, 0.4, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 48
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = "Z7F ON TOP"
    label.TextTransparency = 1
    label.TextStrokeTransparency = 0.7
    label.TextScaled = true

    local gradient = Instance.new("UIGradient", label)
    gradient.Rotation = 0
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 200, 200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    })
    gradient.Offset = Vector2.new(-1, 0)

    local tweenGlow = TweenService:Create(
        gradient,
        TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true),
        {Offset = Vector2.new(1, 0)}
    )
    tweenGlow:Play()

    local fadeInTween = TweenService:Create(bg, TweenInfo.new(1.5), {BackgroundTransparency = 0})
    local imgTween = TweenService:Create(img, TweenInfo.new(1.5), {ImageTransparency = 0})
    local labelTween = TweenService:Create(label, TweenInfo.new(1.5), {TextTransparency = 0})

    fadeInTween:Play()
    imgTween:Play()
    labelTween:Play()

    task.delay(5, function()
        local fadeOutTween = TweenService:Create(bg, TweenInfo.new(1.5), {BackgroundTransparency = 1})
        local imgOutTween = TweenService:Create(img, TweenInfo.new(1.5), {ImageTransparency = 1})
        local labelOutTween = TweenService:Create(label, TweenInfo.new(1.5), {TextTransparency = 1})

        fadeOutTween:Play()
        imgOutTween:Play()
        labelOutTween:Play()

        task.delay(1.5, function()
            screenGui:Destroy()
        end)
    end)
end)

-- ===========================================
-- 🔔 رسائل الترحيب
-- ===========================================

task.spawn(function()
    task.wait(3)
    local args = {"Z7F ON TOP"}
    pcall(function()
        ReplicatedStorage:WaitForChild("Events"):WaitForChild("SendMessage"):FireServer(unpack(args))
    end)
end)

task.delay(15, function()
    local args = {"Z7F~THE~BEST~SCRIPT"}
    pcall(function()
        ReplicatedStorage:WaitForChild("Events"):WaitForChild("SendMessage"):FireServer(unpack(args))
    end)
end)

-- ===========================================
-- 🎮 الواجهة الرئيسية
-- ===========================================

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.ResetOnSpawn = false
ScreenGui.Name = "Z7F_GUI_" .. math.random(1, 999999)

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 400, 0, 500)
Frame.Position = UDim2.new(0.5, -200, 0.5, -250)
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Frame.BackgroundTransparency = 0.3
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner", Frame)
FrameCorner.CornerRadius = UDim.new(0, 12)

local FrameStroke = Instance.new("UIStroke", Frame)
FrameStroke.Thickness = 1.5
FrameStroke.Color = Color3.fromRGB(40, 40, 40)

local Shadow = Instance.new("ImageLabel")
Shadow.Parent = Frame
Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
Shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
Shadow.Size = UDim2.new(1, 50, 1, 50)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://1316045217"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.6
Shadow.ZIndex = 0

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 35)
Title.Position = UDim2.new(0, 0, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "Z7F - SCRIPT"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.TextColor3 = Color3.fromRGB(255, 255, 255)

local glowGradientTitle = Instance.new("UIGradient", Title)
glowGradientTitle.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 180, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
})
glowGradientTitle.Rotation = 45
local glowTweenTitle = TweenService:Create(
    glowGradientTitle,
    TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true),
    {Offset = Vector2.new(1, 0)}
)
glowGradientTitle.Offset = Vector2.new(-1, 0)
glowTweenTitle:Play()

local PageToggle = Instance.new("TextButton", Frame)
PageToggle.Size = UDim2.new(0, 85, 0, 28)
PageToggle.Position = UDim2.new(1, -90, 0, 10)
PageToggle.Text = "حقوق"
PageToggle.Font = Enum.Font.GothamBold
PageToggle.TextSize = 14
PageToggle.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PageToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
PageToggle.AutoButtonColor = false
Instance.new("UICorner", PageToggle).CornerRadius = UDim.new(0, 8)

local ScrollFrame = Instance.new("ScrollingFrame", Frame)
ScrollFrame.Size = UDim2.new(1, 0, 1, -45)
ScrollFrame.Position = UDim2.new(0, 0, 0, 45)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1400)
ScrollFrame.ScrollBarThickness = 6
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.Active = true
ScrollFrame.Selectable = true
ScrollFrame.Visible = true

local RightsScrollFrame = Instance.new("ScrollingFrame", Frame)
RightsScrollFrame.Size = UDim2.new(1, 0, 1, -45)
RightsScrollFrame.Position = UDim2.new(0, 0, 0, 45)
RightsScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 400)
RightsScrollFrame.ScrollBarThickness = 6
RightsScrollFrame.BackgroundTransparency = 1
RightsScrollFrame.Active = true
RightsScrollFrame.Selectable = true
RightsScrollFrame.Visible = false

-- ===========================================
-- 🎯 قسم اختيار اللاعب
-- ===========================================

local PlayerSelector = Instance.new("Frame", ScrollFrame)
PlayerSelector.Size = UDim2.new(0.9, 0, 0, 160)
PlayerSelector.Position = UDim2.new(0.05, 0, 0, 0)
PlayerSelector.BackgroundTransparency = 1

local MidImage = Instance.new("ImageLabel", PlayerSelector)
MidImage.Size = UDim2.new(0, 70, 0, 70)
MidImage.Position = UDim2.new(0.5, -35, 0, 0)
MidImage.BackgroundTransparency = 1
MidImage.Image = "rbxassetid://7992557358"
Instance.new("UICorner", MidImage).CornerRadius = UDim.new(1, 0)

local PlayerInfo = Instance.new("Frame", PlayerSelector)
PlayerInfo.Size = UDim2.new(1, 0, 0, 75)
PlayerInfo.Position = UDim2.new(0, 0, 0, 75)
PlayerInfo.BackgroundTransparency = 1

local UserLabel = Instance.new("TextLabel", PlayerInfo)
UserLabel.Size = UDim2.new(1, 0, 0.4, 0)
UserLabel.Position = UDim2.new(0, 0, 0, 0)
UserLabel.BackgroundTransparency = 1
UserLabel.Text = "User"
UserLabel.Font = Enum.Font.GothamBold
UserLabel.TextSize = 20
UserLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
UserLabel.TextXAlignment = Enum.TextXAlignment.Center

local NickLabel = Instance.new("TextLabel", PlayerInfo)
NickLabel.Size = UDim2.new(1, 0, 0.3, 0)
NickLabel.Position = UDim2.new(0, 0, 0.4, 0)
NickLabel.BackgroundTransparency = 1
NickLabel.Text = "NickName"
NickLabel.Font = Enum.Font.Gotham
NickLabel.TextSize = 16
NickLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
NickLabel.TextXAlignment = Enum.TextXAlignment.Center

local NickTextBox = Instance.new("TextBox", PlayerInfo)
NickTextBox.Size = UDim2.new(0.8, 0, 0.4, 0)
NickTextBox.Position = UDim2.new(0.1, 0, 0.7, 0)
NickTextBox.Text = ""
NickTextBox.PlaceholderText = "اكتب اسم أو لقب اللاعب..."
NickTextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
NickTextBox.ClearTextOnFocus = true
NickTextBox.Font = Enum.Font.Gotham
NickTextBox.TextSize = 16
NickTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
NickTextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
NickTextBox.BorderSizePixel = 0
NickTextBox.TextXAlignment = Enum.TextXAlignment.Center
NickTextBox.TextYAlignment = Enum.TextYAlignment.Center
Instance.new("UICorner", NickTextBox).CornerRadius = UDim.new(0, 8)

-- ===========================================
-- 🎮 الأزرار الرئيسية
-- ===========================================

local buttonWidth = 0.42
local buttonHeight = 34
local buttonSpacing = 40
local startY = 170

local function createStyledButton(name, position, isWide)
    local width = isWide and 0.9 or buttonWidth
    local btn = Instance.new("TextButton", ScrollFrame)
    btn.Size = UDim2.new(width, 0, 0, buttonHeight)
    btn.Position = position
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.BackgroundTransparency = 0.5
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.AutoButtonColor = false

    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    return btn
end

-- ===========================================
-- 📋 أنظمة الاستهداف والمشاهدة
-- ===========================================

local SelectToolButton = createStyledButton("أداة الاختيار: ❌", UDim2.new(0.05, 0, 0, startY), true)
local WatchButton = createStyledButton("مـشـاهـده", UDim2.new(0.05, 0, 0, startY + buttonSpacing), false)
local TeleportButton = createStyledButton("انـتـقـال", UDim2.new(0.52, 0, 0, startY + buttonSpacing), false)

-- ===========================================
-- 👥 أنظمة البانق
-- ===========================================

local BangButton = createStyledButton("بـانـق خـلـفـي", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 2), false)
local FaceBangButton = createStyledButton("بـانـق وجـه", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 2), false)
local HeadSitButton = createStyledButton("جـلـوس فـوق راسـه", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 3), false)
local BackpackButton = createStyledButton("حـقـيـبـة ظـهـر", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 3), false)

-- ===========================================
-- 💦 أنظمة المص والاغتصاب
-- ===========================================

local SuckButton = createStyledButton("مـص قـضـيـبـه", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 4), false)
local BenxButton = createStyledButton("يـغـتـصـبـك", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 4), false)

-- ===========================================
-- 📝 نظام النسخ الكامل
-- ===========================================

local CopyStrongButton = createStyledButton("نـسـخ قـوي", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 7), false)
local CopyFunnyButton = createStyledButton("نـسخ طقطقه", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 7), false)
local CopyBeautifulButton = createStyledButton("نـسـخ حـلـو", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 8), false)
local CopyExtendButton = createStyledButton("نـسـخ تـطـويـل", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 8), false)
local CopyFatButton = createStyledButton("نـسـخ تـسـمـيـن", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 9), false)
local CopyThinButton = createStyledButton("نـسـخ تـنـحـيـف", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 9), false)
local CopyAntiHackButton = createStyledButton("نـسـخ رهـيـب", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 10), false)
local DoubleReButton = createStyledButton("دبـل ري", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 10), false)
local DoubleAuraButton = createStyledButton("دبل اورا", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 11), false)

-- ===========================================
-- 🛠️ أنظمة الأدوات
-- ===========================================

local HandcuffButton = createStyledButton("امـسـاك بـكـلـبـش", UDim2.new(0.05, 0, 0, startY + buttonSpacing * 12), false)
local FreezeButton = createStyledButton("تـجـميـد بـكـلـبـش", UDim2.new(0.52, 0, 0, startY + buttonSpacing * 12), false)

-- ===========================================
-- 🎨 العناصر الإضافية
-- ===========================================

local TopImage = Instance.new("ImageLabel", ScreenGui)
TopImage.Size = UDim2.new(0, 75, 0, 75)
TopImage.BackgroundTransparency = 1
TopImage.ZIndex = 4
TopImage.Image = "rbxassetid://11835491319"
Instance.new("UICorner", TopImage).CornerRadius = UDim.new(1, 0)

local topImageOffset = Vector2.new(130, -70)
local function updateTopImagePosition()
    TopImage.Position = UDim2.new(
        0.5,
        topImageOffset.X + (Frame.Position.X.Offset + Frame.Size.X.Offset / 2 - 200),
        0.5,
        topImageOffset.Y + (Frame.Position.Y.Offset + Frame.Size.Y.Offset / 2 - 250)
    )
end
updateTopImagePosition()

local ToggleWindowButton = Instance.new("ImageButton", ScreenGui)
ToggleWindowButton.Size = UDim2.new(0, 50, 0, 50)
ToggleWindowButton.Position = UDim2.new(1, -60, 0.5, -25)
ToggleWindowButton.AnchorPoint = Vector2.new(0, 0)
ToggleWindowButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ToggleWindowButton.BackgroundTransparency = 0.6
ToggleWindowButton.BorderSizePixel = 2
ToggleWindowButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
ToggleWindowButton.Image = "rbxassetid://11835491319"
ToggleWindowButton.AutoButtonColor = false
Instance.new("UICorner", ToggleWindowButton).CornerRadius = UDim.new(1, 0)

-- ===========================================
-- 🎭 نظام التوهج للأزرار
-- ===========================================

-- دالة إنشاء توهج للزر
local function createGlow(button)
    local gradient = Instance.new("UIGradient", button)
    gradient.Rotation = 0
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 200, 200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    })
    gradient.Offset = Vector2.new(-1, 0)
    local tween = TweenService:Create(gradient, TweenInfo.new(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {Offset = Vector2.new(1, 0)})
    tween:Play()
    return gradient, tween
end

-- دالة إزالة التوهج
local function removeGlow(button)
    local gradient = button:FindFirstChildOfClass("UIGradient")
    if gradient then
        gradient:Destroy()
    end
end

-- دالة تحديث حالة الزر
local function updateButtonState(button, active, textOn, textOff)
    if active then
        button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        button.TextColor3 = Color3.fromRGB(0, 0, 0)
        button.Text = textOn
        createGlow(button)
    else
        button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Text = textOff
        removeGlow(button)
    end
end

-- ===========================================
-- 🎯 نظام استهداف اللاعب
-- ===========================================

local targetPlayer = nil
local watchingEnabled = false
local bangActive = false
local faceBangActive = false
local headSitActive = false
local backpackActive = false
local suckActive = false
local benxActive = false
local selectToolActive = false

-- دالة الحصول على جذر الشخصية
local function GetRoot(plr)
    if plr and plr.Character then
        return plr.Character:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

-- دالة تحديد اللاعب من النص
local function setTargetFromText()
    local search = NickTextBox.Text:lower()
    if #search < 2 then
        targetPlayer = nil
        UserLabel.Text = "User"
        NickLabel.Text = "NickName"
        MidImage.Image = "rbxassetid://7992557358"
        return
    end

    for _, plr in pairs(Players:GetPlayers()) do
        local name = plr.Name:lower()
        local nick = plr.DisplayName:lower()
        if string.find(name, search, 1, true) or string.find(nick, search, 1, true) then
            -- 🔒 فحص إذا اللاعب محمي
            if ProtectedUsers[plr.Name] then
                ShowProtectedMessage(plr.Name)
                return
            end
            
            targetPlayer = plr
            UserLabel.Text = plr.Name
            NickLabel.Text = plr.DisplayName
            MidImage.Image = Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
            break
        end
    end
end

NickTextBox:GetPropertyChangedSignal("Text"):Connect(setTargetFromText)

-- ===========================================
-- 🎮 نظام المشاهدة
-- ===========================================

WatchButton.MouseButton1Click:Connect(function()
    local plr = Players:FindFirstChild(UserLabel.Text)
    if not plr then
        return
    end

    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[plr.Name] then
        ShowProtectedMessage(plr.Name)
        return
    end

    if watchingEnabled then
        watchingEnabled = false
        updateButtonState(WatchButton, false, "", "مـشـاهـده")
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            workspace.CurrentCamera.CameraSubject = LocalPlayer.Character:FindFirstChild("Humanoid")
        end
        return
    end

    watchingEnabled = true
    updateButtonState(WatchButton, true, "مـشـاهـده ✅", "")

    if plr.Character then
        local humanoid = plr.Character:FindFirstChild("Humanoid")
        if humanoid then
            workspace.CurrentCamera.CameraSubject = humanoid
        end
    end

    plr.CharacterAdded:Connect(function(char)
        if watchingEnabled then
            repeat
                task.wait()
            until char:FindFirstChild("Humanoid")
            workspace.CurrentCamera.CameraSubject = char:FindFirstChild("Humanoid")
        end
    end)
end)

-- ===========================================
-- ⚡ نظام الانتقال
-- ===========================================

TeleportButton.MouseButton1Click:Connect(function()
    local plr = Players:FindFirstChild(UserLabel.Text)
    if not plr or not GetRoot(plr) then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[plr.Name] then
        ShowProtectedMessage(plr.Name)
        return
    end

    local targetPos = GetRoot(plr).Position
    local playerRoot = GetRoot(LocalPlayer)

    if playerRoot then
        playerRoot.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
    end
end)

-- ===========================================
-- 👥 نظام البانق الخلفي
-- ===========================================

local bangHeartbeat = nil
local bangAnimationId = "10714068222" -- أنميشن البانق الخلفي

local function playBangAnimation()
    local character = LocalPlayer.Character
    if not character then
        return
    end

    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
            track:Stop()
        end

        local animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://" .. bangAnimationId
        local animTrack = humanoid:LoadAnimation(animation)
        animTrack.Looped = true
        animTrack:Play()
        animTrack:AdjustSpeed(1000)
    end
end

local function startBang()
    if not targetPlayer or not targetPlayer.Character then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    local character = LocalPlayer.Character
    if not character then
        return
    end

    playBangAnimation()

    if bangHeartbeat then
        bangHeartbeat:Disconnect()
    end

    bangHeartbeat = RunService.Heartbeat:Connect(function()
        if targetPlayer.Character and LocalPlayer.Character then
            local targetTorso = targetPlayer.Character:FindFirstChild("UpperTorso") or targetPlayer.Character:FindFirstChild("Torso")
            local playerHRP = GetRoot(LocalPlayer)
            if targetTorso and playerHRP then
                playerHRP.CFrame = targetTorso.CFrame * CFrame.new(0, 0, 0.70)
            end
        end
    end)
end

local function stopBang()
    if bangHeartbeat then
        bangHeartbeat:Disconnect()
        bangHeartbeat = nil
    end

    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
                track:Stop()
            end
        end
    end
end

BangButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    bangActive = not bangActive
    updateButtonState(BangButton, bangActive, "بـانـق خـلـفـي ✅", "بـانـق خـلـفـي")

    if bangActive then
        startBang()
    else
        stopBang()
    end
end)

-- ===========================================
-- 😁 نظام البانق الوجهي
-- ===========================================

local faceBangHeartbeat = nil
local suckAnimTrack = nil
local currentDistance = 1.5
local movingIn = true
local movementSpeed = 0.5
local minDistance = 0.5
local maxDistance = 2.5

local function updateFaceBang()
    while faceBangActive do
        local localChar = LocalPlayer.Character
        if not localChar then
            RunService.Heartbeat:Wait()
            continue
        end

        local humanoid = localChar:FindFirstChildOfClass("Humanoid")
        if humanoid and faceBangActive then
            humanoid.Sit = true
            if not suckAnimTrack then
                local animation = Instance.new("Animation")
                animation.AnimationId = "rbxassetid://2506281703" -- أنميشن المص للوجه
                suckAnimTrack = humanoid:LoadAnimation(animation)
                suckAnimTrack:Play()
                suckAnimTrack:AdjustSpeed(1.5)
            end
        end

        if targetPlayer and targetPlayer.Character then
            -- 🔒 فحص إذا اللاعب محمي
            if ProtectedUsers[targetPlayer.Name] then
                ShowProtectedMessage(targetPlayer.Name)
                faceBangActive = false
                break
            end
            
            local humanoidRootPart = GetRoot(LocalPlayer)
            local targetHead = targetPlayer.Character:FindFirstChild("Head")
            if humanoidRootPart and targetHead then
                if movingIn then
                    currentDistance = currentDistance - movementSpeed
                    if currentDistance <= minDistance then
                        movingIn = false
                    end
                else
                    currentDistance = currentDistance + movementSpeed
                    if currentDistance >= maxDistance then
                        movingIn = true
                    end
                end
                local faceDirection = targetHead.CFrame.LookVector
                local targetPosition = targetHead.Position + (faceDirection * currentDistance)
                targetPosition = Vector3.new(targetPosition.X, targetHead.Position.Y, targetPosition.Z)
                humanoidRootPart.CFrame = CFrame.new(targetPosition, targetHead.Position)
                humanoidRootPart.Velocity = Vector3.new(0, 2, 0)
            end
        end
        RunService.Heartbeat:Wait()
    end

    local localChar = LocalPlayer.Character
    if localChar then
        local humanoid = localChar:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Sit = false
        end
    end
    if suckAnimTrack then
        suckAnimTrack:Stop()
        suckAnimTrack = nil
    end
end

FaceBangButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    faceBangActive = not faceBangActive
    updateButtonState(FaceBangButton, faceBangActive, "بـانـق وجـه ✅", "بـانـق وجـه")

    if faceBangActive then
        task.spawn(updateFaceBang)
    else
        faceBangActive = false
    end
end)

-- ===========================================
-- 🧑‍🦽 نظام الجلوس فوق الرأس
-- ===========================================

local headSitHeartbeat = nil

local function startHeadSit()
    if not targetPlayer or not targetPlayer.Character then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end
    
    if headSitHeartbeat then
        headSitHeartbeat:Disconnect()
    end

    headSitHeartbeat = RunService.Heartbeat:Connect(function()
        pcall(function()
            local plrRoot = GetRoot(LocalPlayer)
            if not plrRoot then
                return
            end
            local targetHead = targetPlayer.Character:FindFirstChild("Head")
            if not targetHead then
                return
            end

            if not plrRoot:FindFirstChild("BreakVelocity") then
                local TempV = Instance.new("BodyVelocity")
                TempV.Velocity = Vector3.new(0, 0, 0)
                TempV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                TempV.Name = "BreakVelocity"
                TempV.Parent = plrRoot
            end

            LocalPlayer.Character.Humanoid.Sit = true
            plrRoot.CFrame = targetHead.CFrame * CFrame.new(0, 2, 0)
            plrRoot.Velocity = Vector3.new(0, 0, 0)
        end)
    end)
end

local function stopHeadSit()
    if headSitHeartbeat then
        headSitHeartbeat:Disconnect()
        headSitHeartbeat = nil
    end
    local plrRoot = GetRoot(LocalPlayer)
    if plrRoot and plrRoot:FindFirstChild("BreakVelocity") then
        plrRoot.BreakVelocity:Destroy()
    end
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Sit = false
    end
end

HeadSitButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    headSitActive = not headSitActive
    updateButtonState(HeadSitButton, headSitActive, "جـلـوس فـوق راسـه ✅", "جـلـوس فـوق راسـه")

    if headSitActive then
        startHeadSit()
    else
        stopHeadSit()
    end
end)

-- ===========================================
-- 🎒 نظام الحقيبة الظهر
-- ===========================================

local backpackHeartbeat = nil

local function startBackpack()
    if not targetPlayer or not targetPlayer.Character then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end
    
    if backpackHeartbeat then
        backpackHeartbeat:Disconnect()
    end

    backpackHeartbeat = RunService.Heartbeat:Connect(function()
        pcall(function()
            local root = GetRoot(LocalPlayer)
            if not root then
                return
            end
            local target = targetPlayer.Character
            if not target then
                return
            end

            if not root:FindFirstChild("BreakVelocity") then
                local TempV = Instance.new("BodyVelocity")
                TempV.Velocity = Vector3.new(0, 0, 0)
                TempV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                TempV.Name = "BreakVelocity"
                TempV.Parent = root
            end

            local targetTorso = target:FindFirstChild("Torso") or target:FindFirstChild("UpperTorso")
            if targetTorso then
                LocalPlayer.Character.Humanoid.Sit = true
                root.CFrame = targetTorso.CFrame * CFrame.new(0, 0.5, 1.2) * CFrame.Angles(0, math.rad(180), 0)
                root.Velocity = Vector3.new(0, 0, 0)
            end
        end)
    end)
end

local function stopBackpack()
    if backpackHeartbeat then
        backpackHeartbeat:Disconnect()
        backpackHeartbeat = nil
    end
    local root = GetRoot(LocalPlayer)
    if root and root:FindFirstChild("BreakVelocity") then
        root.BreakVelocity:Destroy()
    end
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Sit = false
    end
end

BackpackButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    backpackActive = not backpackActive
    updateButtonState(BackpackButton, backpackActive, "حـقـيـبـة ظـهـر ✅", "حـقـيـبـة ظـهـر")

    if backpackActive then
        startBackpack()
    else
        stopBackpack()
    end
end)

-- ===========================================
-- 💦 نظام المص
-- ===========================================

local suckAnimTrack2 = nil
local currentDistance2 = 1.5
local movingIn2 = true

local function updateSuck()
    while suckActive do
        local localChar = LocalPlayer.Character
        if not localChar then
            RunService.Heartbeat:Wait()
            continue
        end

        local humanoid = localChar:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Sit = true
            if not suckAnimTrack2 then
                local animation = Instance.new("Animation")
                animation.AnimationId = "rbxassetid://2506281703" -- أنميشن المص
                suckAnimTrack2 = humanoid:LoadAnimation(animation)
                suckAnimTrack2:Play()
                suckAnimTrack2:AdjustSpeed(1.5)
            end
        end

        if targetPlayer and targetPlayer.Character then
            -- 🔒 فحص إذا اللاعب محمي
            if ProtectedUsers[targetPlayer.Name] then
                ShowProtectedMessage(targetPlayer.Name)
                suckActive = false
                break
            end
            
            local humanoidRootPart = GetRoot(LocalPlayer)
            local targetHRP = GetRoot(targetPlayer)
            if humanoidRootPart and targetHRP then
                if movingIn2 then
                    currentDistance2 = currentDistance2 - movementSpeed
                    if currentDistance2 <= minDistance then
                        movingIn2 = false
                    end
                else
                    currentDistance2 = currentDistance2 + movementSpeed
                    if currentDistance2 >= maxDistance then
                        movingIn2 = true
                    end
                end

                local targetPosition = targetHRP.Position - Vector3.new(0, 2, 0) + (targetHRP.CFrame.LookVector * currentDistance2)
                humanoidRootPart.CFrame = CFrame.new(targetPosition, targetHRP.Position - Vector3.new(0, 2, 0))
                humanoidRootPart.Velocity = Vector3.new(0, 2, 0)
            end
        end
        RunService.Heartbeat:Wait()
    end

    local localChar = LocalPlayer.Character
    if localChar then
        local humanoid = localChar:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Sit = false
        end
    end
    if suckAnimTrack2 then
        suckAnimTrack2:Stop()
        suckAnimTrack2 = nil
    end
end

SuckButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    suckActive = not suckActive
    updateButtonState(SuckButton, suckActive, "مـص قـضـيـبـه ✅", "مـص قـضـيـبـه")

    if suckActive then
        task.spawn(updateSuck)
    else
        suckActive = false
    end
end)

-- ===========================================
-- 🔥 نظام الاغتصاب
-- ===========================================

getgenv().Benx = false

local function startBenx()
    if not targetPlayer or not targetPlayer.Character then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    getgenv().Benx = true

    task.spawn(function()
        repeat
            task.wait()
            pcall(function()
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = GetRoot(LocalPlayer)
                local hum = char:FindFirstChildOfClass("Humanoid")

                if hrp and hum and targetPlayer.Character and targetPlayer.Character:FindFirstChild("LowerTorso") then
                    local patterns = {
                        {offset = Vector3.new(0, 0, -1.3), angle = -1.5},
                        {offset = Vector3.new(0, 0, -1.8), angle = -1.5},
                        {offset = Vector3.new(0, 0, -2.3), angle = -1.5},
                        {offset = Vector3.new(0, 0, -2.8), angle = -1.5},
                        {offset = Vector3.new(0, 0, -2.3), angle = -1.5},
                        {offset = Vector3.new(0, 0, -1.8), angle = -1.5}
                    }

                    for _, pattern in ipairs(patterns) do
                        if not getgenv().Benx then
                            break
                        end
                        hrp.CFrame = targetPlayer.Character.LowerTorso.CFrame * CFrame.new(pattern.offset) * CFrame.Angles(pattern.angle, math.rad(0), 0)
                        hum.Sit = true
                        hrp.Velocity = Vector3.new(0, 0, 0)
                        task.wait(0.1)
                    end
                end
            end)
        until not getgenv().Benx or not benxActive

        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Sit = false
                LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end)
end

local function stopBenx()
    getgenv().Benx = false
end

BenxButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    benxActive = not benxActive
    updateButtonState(BenxButton, benxActive, "يـغـتـصـبـك ✅", "يـغـتـصـبـك")

    if benxActive then
        startBenx()
    else
        stopBenx()
    end
end)

-- ===========================================
-- 📝 نظام النسخ الكامل
-- ===========================================

local copyStrongActive = false
local copyFunnyActive = false
local copyBeautifulActive = false
local copyExtendActive = false
local copyFatActive = false
local copyThinActive = false
local copyAntiHackActive = false
local doubleReActive = false
local doubleAuraActive = false

local function getPlayerPrefix()
    if not targetPlayer then
        return ""
    end
    local name = targetPlayer.Name
    if #name >= 3 then
        return string.sub(name, 1, 3)
    else
        return name
    end
end

-- نسخ قوي
CopyStrongButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyStrongActive = not copyStrongActive
    updateButtonState(CopyStrongButton, copyStrongActive, "نـسـخ قـوي ✅", "نـسـخ قـوي")

    if copyStrongActive then
        local prefix = getPlayerPrefix()
        local args = {
            ". .neon " .. prefix .. " .paint " .. prefix .. " pk .size " .. prefix .. " 3 .height " .. prefix .. " 0.1 .aura " .. prefix .. " .title " .. prefix .. " \217\133\216\175\217\139\216\185\217\137\217\136\216\179\217\139"
        }

        task.spawn(function()
            while copyStrongActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ طقطقه
CopyFunnyButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyFunnyActive = not copyFunnyActive
    updateButtonState(CopyFunnyButton, copyFunnyActive, "نـسخ طقطقه ✅", "نـسخ طقطقه")

    if copyFunnyActive then
        local prefix = getPlayerPrefix()
        local args = {".dog " .. prefix .. " .jp " .. prefix .. " 0 .titlepk " .. prefix .. " \218\175\217\132\216\168 \217\133\216\183\217\139\217\138\216\185\217\139"}

        task.spawn(function()
            while copyFunnyActive do
                pcall(function()
                    game:GetService("ReplicatedStorage"):WaitForChild("HDAdminHDClient"):WaitForChild("Signals"):WaitForChild("RequestCommandSilent"):InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ حلو
CopyBeautifulButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyBeautifulActive = not copyBeautifulActive
    updateButtonState(CopyBeautifulButton, copyBeautifulActive, "نـسـخ حـلـو ✅", "نـسـخ حـلـو")

    if copyBeautifulActive then
        local prefix = getPlayerPrefix()
        local args = {
            ". .size " .. prefix .. " 3 .height " .. prefix .. " 0.1 .neon " .. prefix .. " .paint " .. prefix .. " pk .sit " .. prefix .. " .jp " .. prefix .. " 0 .aura " .. prefix .. " .fat " .. prefix .. " .titlepk " .. prefix .. " Z7F \217\129\216\173\217\139\217\137\217\132\217\139\217\138\217\139\217\139\217\139"
        }

        task.spawn(function()
            while copyBeautifulActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ تطويل
CopyExtendButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyExtendActive = not copyExtendActive
    updateButtonState(CopyExtendButton, copyExtendActive, "نـسـخ تـطـويـل ✅", "نـسـخ تـطـويـل")

    if copyExtendActive then
        local prefix = getPlayerPrefix()
        local args = {". .char " .. prefix .. " .neon " .. prefix .. " .size " .. prefix .. " 3 .sit " .. prefix .. " .jp " .. prefix .. " 0 .height " .. prefix .. " 3 .fast " .. prefix}

        task.spawn(function()
            while copyExtendActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ تسمين
CopyFatButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyFatActive = not copyFatActive
    updateButtonState(CopyFatButton, copyFatActive, "نـسـخ تـسـمـيـن ✅", "نـسـخ تـسـمـيـن")

    if copyFatActive then
        local prefix = getPlayerPrefix()
        local args = {". .char " .. prefix .. " ardaomeroglucooj .neon " .. prefix .. " .paint " .. prefix .. " pk .sit " .. prefix .. " .jp " .. prefix .. " 0 .fat " .. prefix .. " .thin " .. prefix}

        task.spawn(function()
            while copyFatActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ تنحيف
CopyThinButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyThinActive = not copyThinActive
    updateButtonState(CopyThinButton, copyThinActive, "نـسـخ تـنـحـيـف ✅", "نـسـخ تـنـحـيـف")

    if copyThinActive then
        local prefix = getPlayerPrefix()
        local args = {".neon " .. prefix .. " .fast " .. prefix .. " .size " .. prefix .. " 2 .paint " .. prefix .. " pk .sit " .. prefix .. " .thin " .. prefix .. " .shine " .. prefix}

        task.spawn(function()
            while copyThinActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- نسخ رهيب
CopyAntiHackButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    copyAntiHackActive = not copyAntiHackActive
    updateButtonState(CopyAntiHackButton, copyAntiHackActive, "نـسـخ رهـيـب ✅", "نـسـخ رهـيـب")

    if copyAntiHackActive then
        local prefix = getPlayerPrefix()
        local args = {".size " .. prefix .. " 3 .height " .. prefix .. " 1 .fat " .. prefix .. " .thin " .. prefix .. " .sit " .. prefix .. " .neon " .. prefix .. " .paint " .. prefix .. " pk"}

        task.spawn(function()
            while copyAntiHackActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(7)
            end
        end)
    end
end)

-- دبل ري
DoubleReButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    doubleReActive = not doubleReActive
    updateButtonState(DoubleReButton, doubleReActive, "دبـل ري ✅", "دبـل ري")

    if doubleReActive then
        local prefix = getPlayerPrefix()
        local args = {".re " .. prefix .. " .re " .. prefix}

        task.spawn(function()
            while doubleReActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(3)
            end
        end)
    end
end)

-- دبل اورا
DoubleAuraButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    doubleAuraActive = not doubleAuraActive
    updateButtonState(DoubleAuraButton, doubleAuraActive, "دبل اورا ✅", "دبل اورا")

    if doubleAuraActive then
        local prefix = getPlayerPrefix()
        local args = {".aura " .. prefix .. " .aura " .. prefix}

        task.spawn(function()
            while doubleAuraActive do
                pcall(function()
                    game:GetService("ReplicatedStorage")
                        :WaitForChild("HDAdminHDClient")
                        :WaitForChild("Signals")
                        :WaitForChild("RequestCommandSilent")
                        :InvokeServer(unpack(args))
                end)
                task.wait(3)
            end
        end)
    end
end)

-- ===========================================
-- 🛠️ نظام الأدوات
-- ===========================================

-- تأثير اللمعة عند الضغط
local function flashGlow(button, duration)
    local gradient = Instance.new("UIGradient", button)
    gradient.Rotation = 0
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 200, 200)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    })
    gradient.Offset = Vector2.new(-1, 0)
    local tween = TweenService:Create(gradient, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Offset = Vector2.new(1, 0)})
    tween:Play()
    tween.Completed:Connect(function()
        gradient:Destroy()
    end)
end

-- أداة الإمساك بالكلبش
HandcuffButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    flashGlow(HandcuffButton, 1)

    local char = LocalPlayer.Character
    if not char then
        return
    end

    local toolNames = {
        "كلبشه",
        "كلبشة",
        "كلبش عيد الرعب",
        "كلبشة الملاك",
        "كلبش",
        "كلبشة سبونج بوب",
        "كلبشة ذهبيه",
        "كلبشه ذهبيبه",
        "كلبشة ملاك"
    }

    local function isWantedTool(tool)
        local name = tool.Name:lower()
        for _, n in ipairs(toolNames) do
            if string.find(name, n) then
                return true
            end
        end
        if string.find(name, "handcuff") or string.find(name, "cuff") then
            return true
        end
        return false
    end

    local tool
    for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if isWantedTool(item) then
            tool = item
            break
        end
    end
    if not tool then
        for _, item in ipairs(char:GetChildren()) do
            if item:IsA("Tool") and isWantedTool(item) then
                tool = item
                break
            end
        end
    end
    if not tool then
        return
    end

    tool.Parent = char

    local remoteName = "\217\131\217\132\216\168\216\180\217\135"
    local remoteFolder = char:FindFirstChild(remoteName)
    if remoteFolder and remoteFolder:FindFirstChild("RemoteEvent") then
        local targetHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if targetHRP then
            remoteFolder.RemoteEvent:FireServer(targetHRP)
        end
    end
end)

-- أداة التجميد بالكلبش
FreezeButton.MouseButton1Click:Connect(function()
    if not targetPlayer then
        return
    end
    
    -- 🔒 فحص إذا اللاعب محمي
    if ProtectedUsers[targetPlayer.Name] then
        ShowProtectedMessage(targetPlayer.Name)
        return
    end

    flashGlow(FreezeButton, 1)

    local char = LocalPlayer.Character
    if not char then
        return
    end

    local toolNames = {
        "كلبشه",
        "كلبشة",
        "كلبش عيد الرعب",
        "كلبشة الملاك",
        "كلبش",
        "كلبشة سبونج بوب",
        "كلبشة ذهبيه",
        "كلبشه ذهبيبه",
        "كلبشة ملاك"
    }

    local function isWantedTool(tool)
        local name = tool.Name:lower()
        for _, n in ipairs(toolNames) do
            if string.find(name, n) then
                return true
            end
        end
        if string.find(name, "handcuff") or string.find(name, "cuff") then
            return true
        end
        return false
    end

    local tool
    for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if isWantedTool(item) then
            tool = item
            break
        end
    end
    if not tool then
        for _, item in ipairs(char:GetChildren()) do
            if item:IsA("Tool") and isWantedTool(item) then
                tool = item
                break
            end
        end
    end
    if not tool then
        return
    end

    tool.Parent = char

    local remoteName = "\217\131\217\132\216\168\216\180\217\135"
    local remoteFolder = char:FindFirstChild(remoteName)
    if remoteFolder and remoteFolder:FindFirstChild("RemoteEvent") then
        local targetHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if targetHRP then
            remoteFolder.RemoteEvent:FireServer(targetHRP)
        end
    end

    task.wait(0.5)
    ReplicatedStorage.Events.SendMessage:FireServer(".char")
    task.wait(0.3)
    ReplicatedStorage.Events.SendMessage:FireServer(".unchar")
end)

-- ===========================================
-- 🖱️ نظام أداة الاختيار بالماوس
-- ===========================================

SelectToolButton.MouseButton1Click:Connect(function()
    selectToolActive = not selectToolActive

    if selectToolActive then
        updateButtonState(SelectToolButton, true, "أداة الاختيار: ✅", "")

        local backpack = LocalPlayer:WaitForChild("Backpack")
        local oldTool = backpack:FindFirstChild("SELECT")
        if oldTool then
            oldTool:Destroy()
        end

        local selectTool = Instance.new("Tool")
        selectTool.Name = "SELECT"
        selectTool.Parent = backpack
        selectTool.CanBeDropped = false
        selectTool.ToolTip = "اختر لاعب بالنقر عليه"

        local handle = Instance.new("Part")
        handle.Name = "Handle"
        handle.Parent = selectTool
        handle.Size = Vector3.new(0.7, 0.7, 0.7)
        handle.BrickColor = BrickColor.new("Bright blue")
        handle.Material = Enum.Material.Neon

        local mesh = Instance.new("SpecialMesh")
        mesh.Parent = handle
        mesh.MeshType = Enum.MeshType.Sphere

        selectTool.Activated:Connect(function()
            local mouse = LocalPlayer:GetMouse()
            local target = mouse.Target

            if not target then
                return
            end

            local character = target.Parent
            local foundPlayer = Players:GetPlayerFromCharacter(character)

            if not foundPlayer then
                local model = character
                while model do
                    foundPlayer = Players:GetPlayerFromCharacter(model)
                    if foundPlayer then
                        break
                    end

                    for _, child in pairs(model:GetChildren()) do
                        if child:IsA("BasePart") then
                            local ancestor = child:FindFirstAncestorWhichIsA("Model")
                            if ancestor then
                                foundPlayer = Players:GetPlayerFromCharacter(ancestor)
                                if foundPlayer then
                                    break
                                end
                            end
                        end
                    end

                    if foundPlayer then
                        break
                    end
                    model = model.Parent
                end
            end

            if foundPlayer and foundPlayer ~= LocalPlayer then
                -- 🔒 فحص إذا اللاعب محمي
                if ProtectedUsers[foundPlayer.Name] then
                    ShowProtectedMessage(foundPlayer.Name)
                    return
                end
                
                targetPlayer = foundPlayer
                UserLabel.Text = foundPlayer.Name
                NickLabel.Text = foundPlayer.DisplayName
                NickTextBox.Text = foundPlayer.Name
                MidImage.Image = Players:GetUserThumbnailAsync(foundPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
            end
        end)
    else
        updateButtonState(SelectToolButton, false, "", "أداة الاختيار: ❌")
        local backpack = LocalPlayer:WaitForChild("Backpack")
        local oldTool = backpack:FindFirstChild("SELECT")
        if oldTool then
            oldTool:Destroy()
        end
    end
end)

-- ===========================================
-- 🔄 نظام إعادة التنشيط
-- ===========================================

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if bangActive then
        startBang()
    end
    if faceBangActive then
        task.spawn(updateFaceBang)
    end
    if headSitActive then
        startHeadSit()
    end
    if backpackActive then
        startBackpack()
    end
    if suckActive then
        task.spawn(updateSuck)
    end
    if benxActive then
        startBenx()
    end
end)

-- ===========================================
-- 🚫 نظام مراقبة خروج اللاعب
-- ===========================================

Players.PlayerRemoving:Connect(function(leavingPlayer)
    if targetPlayer and leavingPlayer == targetPlayer then
        bangActive = false
        faceBangActive = false
        headSitActive = false
        backpackActive = false
        suckActive = false
        benxActive = false

        local buttons = {
            {btn = BangButton, text = "بـانـق خـلـفـي"},
            {btn = FaceBangButton, text = "بـانـق وجـه"},
            {btn = HeadSitButton, text = "جـلـوس فـوق راسـه"},
            {btn = BackpackButton, text = "حـقـيـبـة ظـهـر"},
            {btn = SuckButton, text = "مـص قـضـيـبـه"},
            {btn = BenxButton, text = "يـغـتـصـبـك"}
        }

        for _, buttonInfo in ipairs(buttons) do
            buttonInfo.btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            buttonInfo.btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            buttonInfo.btn.Text = buttonInfo.text
            removeGlow(buttonInfo.btn)
        end

        stopBang()
        stopHeadSit()
        stopBackpack()
        stopBenx()

        targetPlayer = nil
        UserLabel.Text = "User"
        NickLabel.Text = "NickName"
        MidImage.Image = "rbxassetid://7992557358"
        NickTextBox.Text = ""
    end
end)

-- ===========================================
-- 📄 صفحة الحقوق
-- ===========================================

local function createRightsPage()
    local RightsTitle = Instance.new("TextLabel", RightsScrollFrame)
    RightsTitle.Size = UDim2.new(1, 0, 0, 35)
    RightsTitle.Position = UDim2.new(0, 0, 0, 0)
    RightsTitle.BackgroundTransparency = 1
    RightsTitle.Text = "حقوق المطور"
    RightsTitle.Font = Enum.Font.GothamBold
    RightsTitle.TextSize = 22
    RightsTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    RightsTitle.TextXAlignment = Enum.TextXAlignment.Center

    local DeveloperInfo = Instance.new("TextLabel", RightsScrollFrame)
    DeveloperInfo.Size = UDim2.new(0.9, 0, 0, 80)
    DeveloperInfo.Position = UDim2.new(0.05, 0, 0, 45)
    DeveloperInfo.BackgroundTransparency = 1
    DeveloperInfo.Text = "Z7F  ✨ شكراً لاستخدامك السكريبت\n© جميع الحقوق محفوظة 2026"
    DeveloperInfo.Font = Enum.Font.Gotham
    DeveloperInfo.TextSize = 16
    DeveloperInfo.TextColor3 = Color3.fromRGB(200, 200, 200)
    DeveloperInfo.TextXAlignment = Enum.TextXAlignment.Center
    DeveloperInfo.TextYAlignment = Enum.TextYAlignment.Center
    DeveloperInfo.TextWrapped = true

    local FeaturesLabel = Instance.new("TextLabel", RightsScrollFrame)
    FeaturesLabel.Size = UDim2.new(0.9, 0, 0, 30)
    FeaturesLabel.Position = UDim2.new(0.05, 0, 0, 180)
    FeaturesLabel.BackgroundTransparency = 1
    FeaturesLabel.Text = "المطورين"
    FeaturesLabel.Font = Enum.Font.GothamBold
    FeaturesLabel.TextSize = 18
    FeaturesLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    FeaturesLabel.TextXAlignment = Enum.TextXAlignment.Center

    local features = {"المطور Z7F", "المطور علاوي"}

    for i, feature in ipairs(features) do
        local FeatureLabel = Instance.new("TextLabel", RightsScrollFrame)
        FeatureLabel.Size = UDim2.new(0.8, 0, 0, 25)
        FeatureLabel.Position = UDim2.new(0.1, 0, 0, 220 + (i - 1) * 28)
        FeatureLabel.BackgroundTransparency = 1
        FeatureLabel.Text = "• " .. feature
        FeatureLabel.Font = Enum.Font.Gotham
        FeatureLabel.TextSize = 14
        FeatureLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
        FeatureLabel.TextXAlignment = Enum.TextXAlignment.Left
    end
end
createRightsPage()

-- ===========================================
-- 🔄 نظام تبديل الصفحات
-- ===========================================

local isRightsPage = false
PageToggle.MouseButton1Click:Connect(function()
    isRightsPage = not isRightsPage
    if isRightsPage then
        PageToggle.Text = "الرئيسية"
        PageToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        ScrollFrame.Visible = false
        RightsScrollFrame.Visible = true
    else
        PageToggle.Text = "حقوق"
        PageToggle.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        ScrollFrame.Visible = true
        RightsScrollFrame.Visible = false
    end
end)

-- ===========================================
-- 🎪 نظام السحب والتحريك
-- ===========================================

local dragging = false
local dragStart, startPos
local function update(input)
    local delta = input.Position - dragStart
    local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    Frame.Position = newPos
    updateTopImagePosition()
end

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        update(input)
    end
end)

-- زر إخفاء/إظهار النافذة
ToggleWindowButton.MouseButton1Click:Connect(function()
    local newState = not Frame.Visible
    Frame.Visible = newState
    TopImage.Visible = newState
end)

-- ===========================================
-- 🚀 تأثير دخول النافذة
-- ===========================================

Frame.Position = UDim2.new(0.5, -200, 1.2, 0)
TweenService:Create(Frame, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -200, 0.5, -250)}):Play()

-- ===========================================
-- 🧹 دالة التنظيف
-- ===========================================

local function cleanup()
    stopBang()
    stopHeadSit()
    stopBackpack()
    stopBenx()

    if bangHeartbeat then
        bangHeartbeat:Disconnect()
        bangHeartbeat = nil
    end
    if headSitHeartbeat then
        headSitHeartbeat:Disconnect()
        headSitHeartbeat = nil
    end
    if backpackHeartbeat then
        backpackHeartbeat:Disconnect()
        backpackHeartbeat = nil
    end

    getgenv().Benx = false
    targetPlayer = nil
end

game:GetService("CoreGui").ChildRemoved:Connect(function(child)
    if child == ScreenGui then
        cleanup()
    end
end)

game:BindToClose(function()
    cleanup()
end)

-- ===========================================
-- ✅ إشعار البدء
-- ===========================================

task.wait(1.5)
print("=====================================")
print("Z7F Script Loaded Successfully!")
print("Version: 5.0.0")
print("Developer: Z7F")
print("=====================================")