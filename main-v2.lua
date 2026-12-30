```lua
-- solara_executor.lua
-- Gakuran UI with reroll and selection logic for Solara Executor

-- Global table of available items
local itemsPool = {
    "Sword of Dawn",
    "Shield of Light",
    "Potion of Healing",
    "Staff of Wisdom",
    "Bow of Accuracy",
    "Helmet of Courage",
    "Armor of Protection",
    "Ring of Strength",
    "Amulet of Power",
    "Boots of Speed"
}

-- UI elements
local gui = Instance.new("ScreenGui")
gui.Name = "GakuranGui"
gui.Parent = game.StarterGui

local frame = Instance.new("Frame")
frame.Name = "GakuranFrame"
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.Parent = gui

-- Buttons for item choices
local choiceButtons = {}
for i = 1, 3 do
    local btn = Instance.new("TextButton")
    btn.Name = "ChoiceButton"..i
    btn.Size = UDim2.new(0, 80, 0, 50)
    btn.Position = UDim2.new(0.5, -120 + (i-1)*90, 0, 0)
    btn.Text = "Item "..i
    btn.Parent = frame
    table.insert(choiceButtons, btn)
end

-- Reroll button
local rerollBtn = Instance.new("TextButton")
rerollBtn.Name = "RerollButton"
rerollBtn.Size = UDim2.new(0, 100, 0, 50)
rerollBtn.Position = UDim2.new(0.5, -50, 0, 150)
rerollBtn.Text = "Reroll"
rerollBtn.Parent = frame

-- Label to show selected item
local selectedLabel = Instance.new("TextLabel")
selectedLabel.Name = "SelectedLabel"
selectedLabel.Size = UDim2.new(0, 200, 0, 30)
selectedLabel.Position = UDim2.new(0.5, -100, 0, 180)
selectedLabel.Text = "No selection yet"
selectedLabel.Parent = frame

-- Current selected item
local selectedItem = nil

-- Function to randomize items
local function randomizeItems()
    local selected = {}
    for i = 1, 3 do
        selected[i] = itemsPool[math.random(#itemsPool)]
    end
    for i = 1, 3 do
        choiceButtons[i].Text = selected[i]
    end
end

-- Connect events
rerollBtn.MouseButton1Click:Connect(function()
    randomizeItems()
end)

for i = 1, 3 do
    choiceButtons[i].MouseButton1Click:Connect(function()
        selectedItem = choiceButtons[i].Text
        selectedLabel.Text = "Selected: "..selectedItem
    end)
end

-- Example: auto-reroll on start
randomizeItems()
print("Gakuran UI loaded.")
```
