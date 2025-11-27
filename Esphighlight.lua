local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- UI Elements
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BackgroundTransparency = 0.5
mainFrame.Parent = screenGui

-- Color Picker Buttons
local colors = {
    Color3.fromRGB(255, 0, 0),   -- Red
    Color3.fromRGB(0, 255, 0),   -- Green
    Color3.fromRGB(0, 0, 255),   -- Blue
    Color3.fromRGB(255, 255, 0), -- Yellow
    Color3.fromRGB(255, 165, 0), -- Orange
    Color3.fromRGB(238, 130, 238) -- Violet
}

local colorButtons = {}
for i, color in ipairs(colors) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 50, 0, 50)
    button.Position = UDim2.new(0, (i-1) * 55, 0, 10)
    button.BackgroundColor3 = color
    button.Text = ""
    button.Parent = mainFrame
    colorButtons[i] = button
end

-- Checkbox for Show Through Walls
local checkboxLabel = Instance.new("TextLabel")
checkboxLabel.Text = "Show Through Walls"
checkboxLabel.Size = UDim2.new(0, 200, 0, 30)
checkboxLabel.Position = UDim2.new(0, 10, 0, 80)
checkboxLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
checkboxLabel.BackgroundTransparency = 1
checkboxLabel.Parent = mainFrame

local checkbox = Instance.new("TextButton")
checkbox.Size = UDim2.new(0, 30, 0, 30)
checkbox.Position = UDim2.new(0, 220, 0, 80)
checkbox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)  -- Initially unchecked (red)
checkbox.Text = ""
checkbox.Parent = mainFrame

-- State Variables
local selectedColor = colors[1]  -- Default color: Red
local showThroughWalls = false    -- Default state: No

-- Color Button Logic
for i, button in ipairs(colorButtons) do
    button.MouseButton1Click:Connect(function()
        selectedColor = colors[i]
        -- Change the checkbox color to indicate the selected color
        checkbox.BackgroundColor3 = selectedColor
    end)
end

-- Checkbox Logic
checkbox.MouseButton1Click:Connect(function()
    showThroughWalls = not showThroughWalls
    if showThroughWalls then
        checkbox.BackgroundColor3 = Color3.fromRGB(0, 255, 0)  -- Green for checked
    else
        checkbox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)  -- Red for unchecked
    end
end)

-- Function to Create Highlight
local function createHighlight(player)
    local character = player.Character
    if not character then return end

    -- Create BillboardGui for highlighting
    local billboard = Instance.new("BillboardGui")
    billboard.Parent = character
    billboard.Adornee = character:WaitForChild("Head")
    billboard.Size = UDim2.new(3, 0, 3, 0)  -- Size of the highlight (adjustable)
    billboard.AlwaysOnTop = true

    -- Create a frame that will change colors
    local highlightFrame = Instance.new("Frame")
    highlightFrame.Parent = billboard
    highlightFrame.Size = UDim2.new(1, 0, 1, 0)  -- Fill the whole BillboardGui
    highlightFrame.BackgroundTransparency = 0.5  -- Slight transparency for effect
    highlightFrame.BackgroundColor3 = selectedColor

    -- Add the highlight to the debris (remove after 10 seconds)
    game.Debris:AddItem(billboard, 10)
    
    -- Logic to make the highlight go through walls
    if showThroughWalls then
        billboard.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    else
        billboard.ZIndexBehavior = Enum.ZIndexBehavior.Background
    end
end

-- Function to handle player character spawning
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        createHighlight(player)
    end)
end)

-- For existing players when the game loads
for _, player in ipairs(Players:GetPlayers()) do
    if player.Character then
        createHighlight(player)
    end
end
