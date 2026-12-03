
-- BGSI CABIN HUB
-- Standalone GUI prototype. No game automation.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "CabinHub"
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(280, 250)
main.Position = UDim2.new(0.5, -140, 0.5, -125)
main.BackgroundColor3 = Color3.fromRGB(22, 25, 36)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 40)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "BGSI CABIN HUB"
title.TextColor3 = Color3.fromRGB(100, 190, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 50)
status.BackgroundTransparency = 1
status.Text = "Status: STOPPED"
status.TextColor3 = Color3.fromRGB(255, 100, 100)
status.TextSize = 14
status.Font = Enum.Font.Gotham
status.Parent = main

local delayLabel = Instance.new("TextLabel")
delayLabel.Size = UDim2.new(1, -20, 0, 25)
delayLabel.Position = UDim2.fromOffset(10, 85)
delayLabel.BackgroundTransparency = 1
delayLabel.Text = "Delay: 2 seconds"
delayLabel.TextColor3 = Color3.new(1, 1, 1)
delayLabel.TextSize = 14
delayLabel.Parent = main

local delay = 2

local minus = Instance.new("TextButton")
minus.Size = UDim2.fromOffset(45, 30)
minus.Position = UDim2.fromOffset(65, 115)
minus.Text = "-"
minus.Parent = main

local plus = Instance.new("TextButton")
plus.Size = UDim2.fromOffset(45, 30)
plus.Position = UDim2.fromOffset(170, 115)
plus.Text = "+"
plus.Parent = main

minus.MouseButton1Click:Connect(function()
    delay = math.max(0.5, delay - 0.5)
    delayLabel.Text = "Delay: " .. delay .. " seconds"
end)

plus.MouseButton1Click:Connect(function()
    delay = math.min(10, delay + 0.5)
    delayLabel.Text = "Delay: " .. delay .. " seconds"
end)

local start = Instance.new("TextButton")
start.Size = UDim2.new(1, -30, 0, 35)
start.Position = UDim2.fromOffset(15, 160)
start.BackgroundColor3 = Color3.fromRGB(35, 160, 90)
start.Text = "START"
start.TextColor3 = Color3.new(1, 1, 1)
start.Parent = main

local stop = Instance.new("TextButton")
stop.Size = UDim2.new(1, -30, 0, 35)
stop.Position = UDim2.fromOffset(15, 202)
stop.BackgroundColor3 = Color3.fromRGB(190, 55, 65)
stop.Text = "STOP"
stop.TextColor3 = Color3.new(1, 1, 1)
stop.Parent = main

start.MouseButton1Click:Connect(function()
    status.Text = "Status: GUI STARTED"
    status.TextColor3 = Color3.fromRGB(80, 230, 140)
end)

stop.MouseButton1Click:Connect(function()
    status.Text = "Status: STOPPED"
    status.TextColor3 = Color3.fromRGB(255, 100, 100)
end)

gui.Parent = player:WaitForChild("PlayerGui")
