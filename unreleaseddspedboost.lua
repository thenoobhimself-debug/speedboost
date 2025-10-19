-- Roblox Speed Boost Script
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local speedEnabled = false
local normalSpeed = 16
local boostedSpeed = 100

local function toggleSpeed()
    if not speedEnabled then
        humanoid.WalkSpeed = boostedSpeed
        speedEnabled = true
        print("Speed boost enabled! Speed: " .. boostedSpeed)
    else
        humanoid.WalkSpeed = normalSpeed
        speedEnabled = false
        print("Speed boost disabled! Speed: " .. normalSpeed)
    end
end

-- Toggle speed with Q key
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.L then
        toggleSpeed()
    end
end)

-- Handle character respawn
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = character:WaitForChild("Humanoid")
    speedEnabled = false
    print("Character respawned. Speed reset to normal.")
end)

-- Maintain speed if game tries to reset it
humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
    if speedEnabled and humanoid.WalkSpeed ~= boostedSpeed then
        humanoid.WalkSpeed = boostedSpeed
    end
end)

print("Speed boost script loaded!")
print("Press Q to toggle speed boost")
print("Current speed settings:")
print("- Normal: " .. normalSpeed)

print("- Boosted: " .. boostedSpeed)
