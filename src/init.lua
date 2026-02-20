-- Custom HUD with Speed Boost Toggle Button

local speedBoostEnabled = false

-- Function to toggle speed boost
local function toggleSpeedBoost()
    speedBoostEnabled = not speedBoostEnabled
    if speedBoostEnabled then
        print("Speed boost enabled.")
    else
        print("Speed boost disabled.")
    end
end

-- Create button for HUD
local function createToggleButton()
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 100, 0, 50)
    button.Position = UDim2.new(0.5, -50, 0.5, -25)
    button.Text = "Toggle Speed Boost"

    button.MouseButton1Click:Connect(toggleSpeedBoost)

    button.Parent = game.Players.LocalPlayer.PlayerGui
end

-- Initialize the HUD
createToggleButton()