-- KillBrick.lua
-- Handles all kill bricks in the KillBricks folder in Workspace

local Players = game:GetService("Players")
local killBricksFolder = workspace:WaitForChild("KillBricks")

local function onTouched(part)
	local character = part.Parent
	local player = Players:GetPlayerFromCharacter(character)
	if not player then return end

	local humanoid = character:FindFirstChild("Humanoid")
	if humanoid then
		humanoid:TakeDamage(100)
	end
end

for _, killBrick in ipairs(killBricksFolder:GetChildren()) do
	killBrick.Touched:Connect(function(part)
		onTouched(part)
	end)
end
