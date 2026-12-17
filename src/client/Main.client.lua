local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("CritterRemotes")
local GetState = remotes:WaitForChild("GetState")
local HatchRequest = remotes:WaitForChild("HatchRequest")
local EquipRequest = remotes:WaitForChild("EquipRequest")
local SellRequest = remotes:WaitForChild("SellRequest")
local StateUpdate = remotes:WaitForChild("StateUpdate")
local PromptPass = remotes:WaitForChild("PromptPass")
local GetPasses = remotes:WaitForChild("GetPasses")

local state = { Coins = 0, Pets = {}, Equipped = {} }
local gui = Instance.new("ScreenGui")
gui.Name = "CritterHeistUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(330, 390)
panel.Position = UDim2.new(0, 18, 0.5, -195)
panel.BackgroundColor3 = Color3.fromRGB(24, 31, 43)
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 14)

local function label(text, y, height, parent)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -24, 0, height)
    item.Position = UDim2.fromOffset(12, y)
    item.BackgroundTransparency = 1
    item.TextColor3 = Color3.fromRGB(245, 247, 250)
    item.Font = Enum.Font.GothamBold
    item.TextSize = 16
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Text = text
    item.Parent = parent or panel
    return item
end

local function button(text, x, y, width, callback)
    local item = Instance.new("TextButton")
    item.Size = UDim2.fromOffset(width, 38)
    item.Position = UDim2.fromOffset(x, y)
    item.BackgroundColor3 = Color3.fromRGB(63, 121, 190)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.Font = Enum.Font.GothamBold
    item.TextSize = 14
    item.Text = text
    item.Parent = panel
    Instance.new("UICorner", item).CornerRadius = UDim.new(0, 8)
    item.Activated:Connect(callback)
    return item
end

label("CRITTER HEIST", 14, 28).TextSize = 22
local coinsLabel = label("Coins: loading...", 48, 24)
label("HATCH AN EGG", 82, 22)
local message = label("Choose an egg to hatch.", 166, 34)
message.TextWrapped = true
button("Basic · 100", 12, 112, 96, function()
    local ok, name, rarity = HatchRequest:InvokeServer("Basic")
    message.Text = ok and ("Hatched " .. name .. " · " .. rarity) or tostring(name)
end)
button("Forest · 350", 116, 112, 96, function()
    local ok, name, rarity = HatchRequest:InvokeServer("Forest")
    message.Text = ok and ("Hatched " .. name .. " · " .. rarity) or tostring(name)
end)
button("Mystic · 1000", 220, 112, 98, function()
    local ok, name, rarity = HatchRequest:InvokeServer("Mystic")
    message.Text = ok and ("Hatched " .. name .. " · " .. rarity) or tostring(name)
end)

local shopButton = button("GAMEPASS SHOP", 12, 202, 306, function()
    local ok, passes = pcall(function() return GetPasses:InvokeServer() end)
    if not ok or type(passes) ~= "table" or #passes == 0 then
        message.Text = "Pass shop is being configured. Check back soon!"
        return
    end
    local first = passes[1]
    PromptPass:FireServer(first.Key)
    message.Text = "Opening " .. first.Name .. "..."
end)

label("YOUR CREATURES", 246, 24)
local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -24, 0, 90)
list.Position = UDim2.fromOffset(12, 276)
list.BackgroundColor3 = Color3.fromRGB(34, 43, 57)
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.CanvasSize = UDim2.new()
list.Parent = panel
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = list

local function render()
    coinsLabel.Text = "Coins: " .. tostring(state.Coins)
    for _, child in ipairs(list:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    for _, pet in ipairs(state.Pets) do
        local equipped = table.find(state.Equipped, pet.Uid) ~= nil
        local item = Instance.new("TextButton")
        item.Size = UDim2.new(1, -8, 0, 32)
        item.BackgroundColor3 = equipped and Color3.fromRGB(57, 130, 91) or Color3.fromRGB(55, 67, 86)
        item.TextColor3 = Color3.new(1, 1, 1)
        item.Font = Enum.Font.Gotham
        item.TextSize = 13
        item.Text = (equipped and "✓ " or "") .. pet.Id .. " · " .. pet.Rarity .. "  |  Tap: equip, long press not required: use sell button below"
        item.Parent = list
        item.Activated:Connect(function()
            local ok, result = EquipRequest:InvokeServer(pet.Uid)
            message.Text = tostring(result)
        end)
    end
    task.defer(function() list.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 6) end)
end

StateUpdate.OnClientEvent:Connect(function(newState)
    if type(newState) == "table" then state = newState; render() end
end)

-- Fetch a snapshot after subscribing so the first server update cannot be missed.
task.spawn(function()
    local ok, snapshot = pcall(function() return GetState:InvokeServer() end)
    if ok and type(snapshot) == "table" then state = snapshot; render() end
end)
