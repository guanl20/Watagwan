-- RespawnHandler.lua
-- When a player dies, respawn them at their last checkpoint

local Players = game:GetService("Players")
local checkpoints = workspace:WaitForChild("Checkpoints")

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local hrp = character:WaitForChild("HumanoidRootPart")

		task.wait(0.1)

		local stage = player.leaderstats and player.leaderstats:FindFirstChild("Stage")
		if not stage then return end

		local targetCheckpoint = checkpoints:FindFirstChild("Stage_" .. stage.Value)
		if targetCheckpoint then
			hrp.CFrame = targetCheckpoint.CFrame + Vector3.new(0, 5, 0)
		end
	end)
end)
