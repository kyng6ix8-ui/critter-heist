-- Procedural placeholder world. Replace art props with reviewed CC0 pack models later.
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WorldHatchRequest = ReplicatedStorage:WaitForChild("CritterRemotes"):WaitForChild("WorldHatchRequest")
local Lighting = game:GetService("Lighting")

if Workspace:FindFirstChild("CritterHeistWorld") then
    Workspace.CritterHeistWorld:Destroy()
end

local world = Instance.new("Folder")
world.Name = "CritterHeistWorld"
world.Parent = Workspace

Lighting.ClockTime = 14
Lighting.Brightness = 2
Lighting.EnvironmentDiffuseScale = 0.35
Lighting.EnvironmentSpecularScale = 0.4
Lighting.Ambient = Color3.fromRGB(130, 150, 170)
Lighting.OutdoorAmbient = Color3.fromRGB(160, 180, 190)

local function part(name, size, position, color, material, parent, shape)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Material = material or Enum.Material.Grass
    p.Color = color
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if shape then p.Shape = shape end
    p.Parent = parent or world
    return p
end

local function island(name, center, radius, topColor)
    local model = Instance.new("Model")
    model.Name = name
    model.Parent = world
    part("Grass Plateau", Vector3.new(radius * 2, 8, radius * 2), center, topColor, Enum.Material.Grass, model)
    part("Rock Underside", Vector3.new(radius * 1.65, 13, radius * 1.65), center - Vector3.new(0, 9, 0), Color3.fromRGB(88, 91, 96), Enum.Material.Slate, model)
    return model
end

local home = island("Starter Island", Vector3.new(0, 0, 0), 110, Color3.fromRGB(91, 165, 93))
local forest = island("Whispering Woods", Vector3.new(245, 4, 0), 82, Color3.fromRGB(70, 137, 86))
local mystic = island("Starfall Isle", Vector3.new(465, 10, 0), 72, Color3.fromRGB(111, 103, 175))

-- Spawn plaza and sign.
part("Spawn Plaza", Vector3.new(42, 1, 42), Vector3.new(0, 5, 0), Color3.fromRGB(205, 190, 145), Enum.Material.Sand, home)
local spawn = Instance.new("SpawnLocation")
spawn.Name = "Critter Heist Spawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 6, 0)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Parent = home

-- Sloped bridges meet each island at its actual grass-surface height.
local function bridge(name, x1, y1, x2, y2, width, color, material)
    local dx, dy = x2 - x1, y2 - y1
    local length = math.sqrt(dx * dx + dy * dy) + 10
    local angle = math.atan2(dy, dx)
    local plank = part(name, Vector3.new(length, 2, width), Vector3.new((x1 + x2) / 2, (y1 + y2) / 2 - 1, 0), color, material, world)
    plank.CFrame = CFrame.new(plank.Position) * CFrame.Angles(0, 0, angle)
    return plank
end
bridge("Wooden Bridge to Forest", 106, 4, 167, 8, 18, Color3.fromRGB(119, 83, 54), Enum.Material.WoodPlanks)
bridge("Crystal Bridge to Starfall", 323, 8, 399, 14, 16, Color3.fromRGB(104, 194, 220), Enum.Material.Glass)

local function tree(parent, x, z, scale, leafColor)
    local baseY = parent == home and 5 or (parent == forest and 9 or 15)
    part("Tree Trunk", Vector3.new(3, 12 * scale, 3), Vector3.new(x, baseY + 6 * scale, z), Color3.fromRGB(105, 75, 48), Enum.Material.Wood, parent)
    part("Tree Crown", Vector3.new(13 * scale, 13 * scale, 13 * scale), Vector3.new(x, baseY + 15 * scale, z), leafColor, Enum.Material.Grass, parent, Enum.PartType.Ball)
end

for i = 1, 12 do
    local angle = (math.pi * 2 * i) / 12
    tree(home, math.cos(angle) * 75, math.sin(angle) * 75, 0.8, Color3.fromRGB(73, 145, 80))
end
for i = 1, 16 do
    local angle = (math.pi * 2 * i) / 16
    tree(forest, 245 + math.cos(angle) * 55, math.sin(angle) * 55, 1.1, Color3.fromRGB(45, 119, 76))
end
for i = 1, 10 do
    local angle = (math.pi * 2 * i) / 10
    tree(mystic, 465 + math.cos(angle) * 48, math.sin(angle) * 48, 0.9, Color3.fromRGB(126, 105, 190))
end

local function eggPedestal(parent, name, position, color, tier, cost)
    local stand = part(name .. " Pedestal", Vector3.new(12, 3, 12), position, Color3.fromRGB(76, 79, 91), Enum.Material.Slate, parent)
    local egg = part(name .. " Egg", Vector3.new(5, 7, 5), position + Vector3.new(0, 5, 0), color, Enum.Material.Neon, parent, Enum.PartType.Ball)
    egg.CanCollide = false
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Open " .. tier .. " Egg"
    prompt.ObjectText = name .. " · " .. tostring(cost) .. " coins"
    prompt.HoldDuration = 0.35
    prompt.MaxActivationDistance = 14
    prompt.Parent = egg
    prompt.Triggered:Connect(function(player)
        WorldHatchRequest:FireClient(player, tier)
    end)
    return stand
end

eggPedestal(home, "Moss Egg", Vector3.new(-42, 7, 0), Color3.fromRGB(112, 191, 111), "Basic", 100)
eggPedestal(forest, "Fern Egg", Vector3.new(245, 11, -25), Color3.fromRGB(73, 180, 119), "Forest", 350)
eggPedestal(mystic, "Astral Egg", Vector3.new(465, 17, -20), Color3.fromRGB(164, 115, 235), "Mystic", 1000)

part("Forest Gate Marker", Vector3.new(5, 24, 28), Vector3.new(245, 19, 70), Color3.fromRGB(65, 130, 91), Enum.Material.Neon, forest)
part("Starfall Gate Marker", Vector3.new(5, 28, 28), Vector3.new(465, 25, 60), Color3.fromRGB(128, 107, 220), Enum.Material.Neon, mystic)

print("Critter Heist procedural island map generated.")
