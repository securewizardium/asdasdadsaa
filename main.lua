local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local player = game.Players.LocalPlayer
local msg

local args = {
	2
}

local spam = false
local notificationSent = false

UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.Eight then
		if not notificationSent then
			StarterGui:SetCore("SendNotification", {
				Title = "Nigger2",
				Text = "Nigger2",
				Duration = 2
			})
			notificationSent = true
		end
		spam = true
		while spam do
			ReplicatedStorage:WaitForChild("CombatEvents"):WaitForChild("DealDamage"):FireServer(unpack(args))
			msg = "You have been banned for exploiting! Zenith detected. DM @loyaltyaboveall for more information."
			task.wait()
			player:Kick(msg)
		end
	end
end)



UserInputService.InputEnded:Connect(function(input, processed)
	if input.KeyCode == Enum.KeyCode.Eight then
		spam = false
		notificationSent = false
		StarterGui:SetCore("SendNotification", {
			Title = "No more nigger2",
			Text = "Nigger2",
			Duration = 1.5
		})
	end
end)



