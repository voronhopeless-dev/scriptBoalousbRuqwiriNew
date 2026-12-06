local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local PARRY_KEY = Enum.KeyCode.E
local MIN_CPS = 50
local MAX_CPS = 500
local RAMP_TIME = 2.0

local isSpamming = false
local holdMode = false
local isHolding = false
local spamThread = nil
local currentCPS = MIN_CPS

local function NativePress()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, PARRY_KEY, false, game)
        task.wait(0.01)
        VirtualInputManager:SendKeyEvent(false, PARRY_KEY, false, game)
    end)
end

local function StartSpam()
    if isSpamming then return end
    isSpamming = true
    currentCPS = MIN_CPS
    
    spamThread = task.spawn(function()
        local startTime = tick()
        while isSpamming do
            if holdMode and not isHolding then
                task.wait(0.1)
                startTime = tick()
                currentCPS = MIN_CPS
                continue
            end
            
            local elapsed = tick() - startTime
            if elapsed < RAMP_TIME then
                currentCPS = MIN_CPS + (MAX_CPS - MIN_CPS) * (elapsed / RAMP_TIME)
            else
                currentCPS = MAX_CPS
            end
            
            local delay = 1 / currentCPS
            task.wait(delay)
            NativePress()
        end
    end)
end

local function StopSpam()
    isSpamming = false
    if spamThread then
        task.cancel(spamThread)
        spamThread = nil
    end
end

local gui = Instance.new("ScreenGui", game:GetService("CoreGui"))
gui.Name = "AP_Macro"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 180, 0, 170)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BackgroundTransparency = 0.15
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 25)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "AP MACRO"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 12

local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(1, -20, 0, 35)
btn.Position = UDim2.new(0, 10, 0, 35)
btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
btn.Text = "AUTO SPAM: OFF"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 12
btn.BorderSizePixel = 0
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

local holdBtn = Instance.new("TextButton", frame)
holdBtn.Size = UDim2.new(1, -20, 0, 30)
holdBtn.Position = UDim2.new(0, 10, 0, 75)
holdBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
holdBtn.Text = "HOLD E MODE: OFF"
holdBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
holdBtn.Font = Enum.Font.GothamBold
holdBtn.TextSize = 11
holdBtn.BorderSizePixel = 0
Instance.new("UICorner", holdBtn).CornerRadius = UDim.new(0, 5)

local keyBtn = Instance.new("TextButton", frame)
keyBtn.Size = UDim2.new(1, -20, 0, 30)
keyBtn.Position = UDim2.new(0, 10, 0, 110)
keyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
keyBtn.Text = "Key: E | Max: 500"
keyBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
keyBtn.Font = Enum.Font.Gotham
keyBtn.TextSize = 11
keyBtn.BorderSizePixel = 0
Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 5)

local cpsLabel = Instance.new("TextLabel", frame)
cpsLabel.Size = UDim2.new(1, 0, 0, 20)
cpsLabel.Position = UDim2.new(0, 0, 0, 145)
cpsLabel.BackgroundTransparency = 1
cpsLabel.Text = "CPS: 0"
cpsLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
cpsLabel.Font = Enum.Font.Gotham
cpsLabel.TextSize = 10

task.spawn(function()
    while gui.Parent do
        task.wait(0.1)
        if isSpamming then
            cpsLabel.Text = "CPS: " .. math.floor(currentCPS)
            cpsLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        else
            cpsLabel.Text = "CPS: 0"
            cpsLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
    end
end)

btn.MouseButton1Click:Connect(function()
    if isSpamming then
        StopSpam()
        btn.Text = "AUTO SPAM: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    else
        StartSpam()
        btn.Text = "AUTO SPAM: ON"
        btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    end
end)

holdBtn.MouseButton1Click:Connect(function()
    holdMode = not holdMode
    if holdMode then
        holdBtn.Text = "HOLD E MODE: ON"
        holdBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    else
        holdBtn.Text = "HOLD E MODE: OFF"
        holdBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end
end)

keyBtn.MouseButton1Click:Connect(function()
    if PARRY_KEY == Enum.KeyCode.E then
        PARRY_KEY = Enum.KeyCode.F
        keyBtn.Text = "Key: F | Max: 500"
    else
        PARRY_KEY = Enum.KeyCode.E
        keyBtn.Text = "Key: E | Max: 500"
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.E then
        isHolding = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.E then
        isHolding = false
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        if isSpamming then
            StopSpam()
            btn.Text = "AUTO SPAM: OFF"
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        else
            StartSpam()
            btn.Text = "AUTO SPAM: ON"
            btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        end
    end
end)
