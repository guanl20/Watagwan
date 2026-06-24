-- CheckpointHandler.lua
-- Tracks which stage each player has reached and respawns them at their last checkpoint

local Players = game:GetService("Players")

-- Create leaderstats (shows on leaderboard)
Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local stage = Instance.new("IntValue")
	stage.Name = "Stage"
	stage.Value = 1
	stage.Parent = leaderstats
end)

-- Each checkpoint part in Studio should be named: Stage_1, Stage_2, Stage_3 etc.
local checkpoints = workspace:WaitForChild("Checkpoints")

for _, checkpoint in ipairs(checkpoints:GetChildren()) do
	checkpoint.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = Players:GetPlayerFromCharacter(character)

		if not player then return end

		local stageNumber = tonumber(checkpoint.Name:match("%d+"))
		if not stageNumber then return end

		local currentStage = player.leaderstats.Stage

		if stageNumber > currentStage.Value then
			currentStage.Value = stageNumber
			print(player.Name .. " reached Stage " .. stageNumber)
		end
	end)
end
