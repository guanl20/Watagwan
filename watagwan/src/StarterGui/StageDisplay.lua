-- StageDisplay.lua (LocalScript)
-- Shows the player's current stage number on screen

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local leaderstats = player:WaitForChild("leaderstats")
local stage = leaderstats:WaitForChild("Stage")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StageGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 200, 0, 50)
label.Position = UDim2.new(0.5, -100, 0, 20)
label.BackgroundTransparency = 0.5
label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextScaled = true
label.Font = Enum.Font.GothamBold
label.Text = "Stage: " .. stage.Value
label.Parent = screenGui

stage.Changed:Connect(function(newValue)
	label.Text = "Stage: " .. newValue
end)
