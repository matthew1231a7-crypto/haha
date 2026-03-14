--[[
    Troll Script - Fake Ban Screen
    Key: hehebytox
    For: trolling your friend lol
--]]

local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local CoreGui        = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Lighting       = game:GetService("Lighting")

local lp = Players.LocalPlayer

pcall(function()
    local old = CoreGui:FindFirstChild("TrollKey_UI")
    if old then old:Destroy() end
end)

-------------------------------------------------------------------------
-- KEY SCREEN
-------------------------------------------------------------------------
local VALID_KEY = "hehebytox"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name           = "TrollKey_UI"
KeyGui.ResetOnSpawn   = false
KeyGui.IgnoreGuiInset = true
KeyGui.Parent         = CoreGui

local Blur = Instance.new("BlurEffect")
Blur.Size = 20; Blur.Parent = Lighting

local Overlay = Instance.new("Frame", KeyGui)
Overlay.Size                   = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3       = Color3.fromRGB(4,6,10)
Overlay.BackgroundTransparency = 0.25
Overlay.BorderSizePixel        = 0

local Card = Instance.new("Frame", KeyGui)
Card.Size             = UDim2.new(0,340,0,240)
Card.Position         = UDim2.new(0.5,-170,0.5,-120)
Card.BackgroundColor3 = Color3.fromRGB(10,13,20)
Card.BorderSizePixel  = 0
Instance.new("UICorner", Card).CornerRadius = UDim.new(0,16)
local cs = Instance.new("UIStroke", Card)
cs.Color = Color3.fromRGB(35,125,255); cs.Thickness = 2

local GlowBar = Instance.new("Frame", Card)
GlowBar.Size             = UDim2.new(1,0,0,4)
GlowBar.BackgroundColor3 = Color3.fromRGB(35,125,255)
GlowBar.BorderSizePixel  = 0
Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0,16)

local Logo = Instance.new("TextLabel", Card)
Logo.Size = UDim2.new(1,0,0,40); Logo.Position = UDim2.new(0,0,0,14)
Logo.BackgroundTransparency = 1; Logo.Text = "⚡  Hub"
Logo.TextColor3 = Color3.fromRGB(35,125,255)
Logo.Font = Enum.Font.GothamBold; Logo.TextSize = 22

local NoteLbl = Instance.new("TextLabel", Card)
NoteLbl.Size = UDim2.new(0.85,0,0,22); NoteLbl.Position = UDim2.new(0.075,0,0,60)
NoteLbl.BackgroundTransparency = 1
NoteLbl.Text = "🔑  Enter your key to continue"
NoteLbl.TextColor3 = Color3.fromRGB(140,160,200)
NoteLbl.Font = Enum.Font.Gotham; NoteLbl.TextSize = 12

local KeyBox = Instance.new("TextBox", Card)
KeyBox.Size = UDim2.new(0.85,0,0,40); KeyBox.Position = UDim2.new(0.075,0,0,90)
KeyBox.BackgroundColor3 = Color3.fromRGB(16,20,28)
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.PlaceholderText = "Enter key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(65,80,110)
KeyBox.Text = ""; KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false; KeyBox.BorderSizePixel = 0
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0,8)
local kbs = Instance.new("UIStroke", KeyBox)
kbs.Color = Color3.fromRGB(35,125,255); kbs.Thickness = 1; kbs.Transparency = 0.5

local StatusLbl = Instance.new("TextLabel", Card)
StatusLbl.Size = UDim2.new(0.85,0,0,18); StatusLbl.Position = UDim2.new(0.075,0,0,138)
StatusLbl.BackgroundTransparency = 1; StatusLbl.Text = ""
StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
StatusLbl.Font = Enum.Font.Gotham; StatusLbl.TextSize = 11

local SubmitBtn = Instance.new("TextButton", Card)
SubmitBtn.Size = UDim2.new(0.85,0,0,40); SubmitBtn.Position = UDim2.new(0.075,0,0,160)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35,125,255)
SubmitBtn.TextColor3 = Color3.new(1,1,1)
SubmitBtn.Text = "Submit"; SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.TextSize = 14; SubmitBtn.BorderSizePixel = 0
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,8)

local keyPassed = false

local function shakeCard()
    local orig = Card.Position
    for i = 1,6 do
        Card.Position = orig + UDim2.new(0,(i%2==0 and 5 or -5),0,0)
        task.wait(0.04)
    end
    Card.Position = orig
end

local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        StatusLbl.TextColor3 = Color3.fromRGB(50,200,100)
        StatusLbl.Text = "✅ Key accepted! Loading..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50,200,100)
        SubmitBtn.Text = "✅ Verified"
        task.wait(1.2)
        KeyGui:Destroy()
    else
        shakeCard()
        StatusLbl.TextColor3 = Color3.fromRGB(220,70,70)
        StatusLbl.Text = "❌ Wrong key!"
    end
end

SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- FAKE BAN SCREEN
-------------------------------------------------------------------------
Blur:Destroy()
local BanBlur = Instance.new("BlurEffect")
BanBlur.Size = 0; BanBlur.Parent = Lighting

-- Blur in smoothly
TweenService:Create(BanBlur, TweenInfo.new(0.6), {Size = 24}):Play()

local BanGui = Instance.new("ScreenGui")
BanGui.Name           = "FakeBan_UI"
BanGui.ResetOnSpawn   = false
BanGui.IgnoreGuiInset = true
BanGui.DisplayOrder   = 999
BanGui.Parent         = CoreGui

-- Full red-dark overlay
local BanOverlay = Instance.new("Frame", BanGui)
BanOverlay.Size                   = UDim2.new(1,0,1,0)
BanOverlay.BackgroundColor3       = Color3.fromRGB(8,0,0)
BanOverlay.BackgroundTransparency = 0.15
BanOverlay.BorderSizePixel        = 0

-- Block ALL input so they can't close
UserInputService.InputBegan:Connect(function(input, gpe)
    -- silently consume everything
end)

-- Main ban card
local BanCard = Instance.new("Frame", BanGui)
BanCard.Size             = UDim2.new(0,520,0,420)
BanCard.Position         = UDim2.new(0.5,-260,0.5,-210)
BanCard.BackgroundColor3 = Color3.fromRGB(12,6,6)
BanCard.BorderSizePixel  = 0
BanCard.BackgroundTransparency = 0.05
Instance.new("UICorner", BanCard).CornerRadius = UDim.new(0,12)
local banStroke = Instance.new("UIStroke", BanCard)
banStroke.Color = Color3.fromRGB(200,30,30); banStroke.Thickness = 2

-- Red top bar
local RedBar = Instance.new("Frame", BanCard)
RedBar.Size             = UDim2.new(1,0,0,6)
RedBar.BackgroundColor3 = Color3.fromRGB(200,30,30)
RedBar.BorderSizePixel  = 0
Instance.new("UICorner", RedBar).CornerRadius = UDim.new(0,12)

-- Roblox logo text
local RobloxLogo = Instance.new("TextLabel", BanCard)
RobloxLogo.Size                   = UDim2.new(1,0,0,50)
RobloxLogo.Position               = UDim2.new(0,0,0,16)
RobloxLogo.BackgroundTransparency = 1
RobloxLogo.Text                   = "ROBLOX"
RobloxLogo.TextColor3             = Color3.fromRGB(220,30,30)
RobloxLogo.Font                   = Enum.Font.GothamBold
RobloxLogo.TextSize               = 32

-- Terminated icon
local TermIcon = Instance.new("TextLabel", BanCard)
TermIcon.Size                   = UDim2.new(1,0,0,60)
TermIcon.Position               = UDim2.new(0,0,0,65)
TermIcon.BackgroundTransparency = 1
TermIcon.Text                   = "⛔"
TermIcon.Font                   = Enum.Font.GothamBold
TermIcon.TextSize               = 48

-- Main title
local BanTitle = Instance.new("TextLabel", BanCard)
BanTitle.Size                   = UDim2.new(0.9,0,0,36)
BanTitle.Position               = UDim2.new(0.05,0,0,128)
BanTitle.BackgroundTransparency = 1
BanTitle.Text                   = "Your Account Has Been Terminated"
BanTitle.TextColor3             = Color3.fromRGB(220,30,30)
BanTitle.Font                   = Enum.Font.GothamBold
BanTitle.TextSize               = 20
BanTitle.TextWrapped            = true

-- Divider
local Div = Instance.new("Frame", BanCard)
Div.Size             = UDim2.new(0.88,0,0,1)
Div.Position         = UDim2.new(0.06,0,0,170)
Div.BackgroundColor3 = Color3.fromRGB(100,20,20)
Div.BorderSizePixel  = 0

-- Message
local BanMsg = Instance.new("TextLabel", BanCard)
BanMsg.Size                   = UDim2.new(0.88,0,0,100)
BanMsg.Position               = UDim2.new(0.06,0,0,180)
BanMsg.BackgroundTransparency = 1
BanMsg.Text                   = "After a thorough review of your account activity, our moderation team has determined that your account has violated Roblox's Terms of Service.\n\nAs a result, your account has been permanently terminated and all associated data has been removed."
BanMsg.TextColor3             = Color3.fromRGB(200,170,170)
BanMsg.Font                   = Enum.Font.Gotham
BanMsg.TextSize               = 12
BanMsg.TextWrapped            = true
BanMsg.TextXAlignment         = Enum.TextXAlignment.Left

-- Warning box
local WarnBox = Instance.new("Frame", BanCard)
WarnBox.Size             = UDim2.new(0.88,0,0,52)
WarnBox.Position         = UDim2.new(0.06,0,0,288)
WarnBox.BackgroundColor3 = Color3.fromRGB(80,10,10)
WarnBox.BorderSizePixel  = 0
Instance.new("UICorner", WarnBox).CornerRadius = UDim.new(0,6)
Instance.new("UIStroke", WarnBox).Color = Color3.fromRGB(160,20,20)

local WarnText = Instance.new("TextLabel", WarnBox)
WarnText.Size                   = UDim2.new(1,-16,1,0)
WarnText.Position               = UDim2.new(0,8,0,0)
WarnText.BackgroundTransparency = 1
WarnText.Text                   = "⚠️  DO NOT close this window. Please wait 5 minutes before closing.\n— Roblox Support, David"
WarnText.TextColor3             = Color3.fromRGB(255,180,180)
WarnText.Font                   = Enum.Font.GothamBold
WarnText.TextSize               = 11
WarnText.TextWrapped            = true
WarnText.TextXAlignment         = Enum.TextXAlignment.Left

-- Countdown timer
local TimerLabel = Instance.new("TextLabel", BanCard)
TimerLabel.Size                   = UDim2.new(0.88,0,0,28)
TimerLabel.Position               = UDim2.new(0.06,0,0,348)
TimerLabel.BackgroundTransparency = 1
TimerLabel.Text                   = "⏳  Please wait: 5:00"
TimerLabel.TextColor3             = Color3.fromRGB(160,130,130)
TimerLabel.Font                   = Enum.Font.GothamBold
TimerLabel.TextSize               = 13

-- Animate card entrance
BanCard.Position = UDim2.new(0.5,-260,1.5,0)
TweenService:Create(BanCard, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5,-260,0.5,-210)
}):Play()

-- Countdown 5 minutes
local totalSeconds = 300
task.spawn(function()
    for i = totalSeconds, 0, -1 do
        local mins = math.floor(i/60)
        local secs = i % 60
        TimerLabel.Text = string.format("⏳  Please wait: %d:%02d", mins, secs)
        task.wait(1)
    end
    TimerLabel.Text = "✅  You may now close this window."
    TimerLabel.TextColor3 = Color3.fromRGB(80,200,80)
end)

-- Flicker the red bar occasionally for realism
task.spawn(function()
    while BanGui.Parent do
        task.wait(math.random(4,12))
        TweenService:Create(banStroke, TweenInfo.new(0.1), {Color=Color3.fromRGB(255,60,60)}):Play()
        task.wait(0.1)
        TweenService:Create(banStroke, TweenInfo.new(0.1), {Color=Color3.fromRGB(200,30,30)}):Play()
    end
end)
