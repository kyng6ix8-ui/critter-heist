local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config"))
local remotes = ReplicatedStorage:WaitForChild("CritterRemotes")
local PromptPass = Instance.new("RemoteEvent")
PromptPass.Name = "PromptPass"
PromptPass.Parent = remotes
local GetPasses = Instance.new("RemoteFunction")
GetPasses.Name = "GetPasses"
GetPasses.Parent = remotes

local function configuredPasses()
    local result = {}
    for key, pass in pairs(Config.Gamepasses) do
        if type(pass.Id) == "number" and pass.Id > 0 then
            table.insert(result, { Key = key, Id = pass.Id, Name = pass.DisplayName, Description = pass.Description })
        end
    end
    return result
end

local function refreshPassAttributes(player)
    for key, pass in pairs(Config.Gamepasses) do
        local owned = false
        if type(pass.Id) == "number" and pass.Id > 0 then
            local ok, result = pcall(function()
                return MarketplaceService:UserOwnsGamePassAsync(player.UserId, pass.Id)
            end)
            owned = ok and result == true
            if not ok then warn("Critter Heist pass check failed: " .. key) end
        end
        player:SetAttribute("Pass_" .. key, owned)
    end
end

Players.PlayerAdded:Connect(refreshPassAttributes)
for _, player in ipairs(Players:GetPlayers()) do task.spawn(refreshPassAttributes, player) end

GetPasses.OnServerInvoke = function()
    return configuredPasses()
end

PromptPass.OnServerEvent:Connect(function(player, key)
    if type(key) ~= "string" then return end
    local pass = Config.Gamepasses[key]
    if not pass or type(pass.Id) ~= "number" or pass.Id <= 0 then return end
    local ok, owns = pcall(function()
        return MarketplaceService:UserOwnsGamePassAsync(player.UserId, pass.Id)
    end)
    if not ok or owns then return end
    MarketplaceService:PromptGamePassPurchase(player, pass.Id)
end)

MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, purchased)
    if not purchased then return end
    for key, pass in pairs(Config.Gamepasses) do
        if pass.Id == passId then
            refreshPassAttributes(player)
            break
        end
    end
end)
