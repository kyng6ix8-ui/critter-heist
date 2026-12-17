local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Config"))
local Store = DataStoreService:GetDataStore(Config.DataStoreName)

local remotes = Instance.new("Folder")
remotes.Name = "CritterRemotes"
remotes.Parent = ReplicatedStorage

local function remote(className, name)
    local item = Instance.new(className)
    item.Name = name
    item.Parent = remotes
    return item
end

local GetState = remote("RemoteFunction", "GetState")
local HatchRequest = remote("RemoteFunction", "HatchRequest")
local WorldHatchRequest = remote("RemoteEvent", "WorldHatchRequest")
local EquipRequest = remote("RemoteFunction", "EquipRequest")
local SellRequest = remote("RemoteFunction", "SellRequest")
local StateUpdate = remote("RemoteEvent", "StateUpdate")

local sessions = {}
local loadedOk = {}
local lastAction = {}

local function cleanData(raw)
    local data = type(raw) == "table" and raw or {}
    return {
        Coins = math.max(0, math.floor(tonumber(data.Coins) or Config.StartingCoins)),
        Pets = type(data.Pets) == "table" and data.Pets or {},
        Equipped = type(data.Equipped) == "table" and data.Equipped or {},
    }
end

local function publicState(data)
    return { Coins = data.Coins, Pets = data.Pets, Equipped = data.Equipped }
end

local function sendState(player)
    local data = sessions[player]
    if data then StateUpdate:FireClient(player, publicState(data)) end
end

local function save(player)
    local data = sessions[player]
    if not data or not loadedOk[player] then return end
    local ok, err = pcall(function()
        Store:SetAsync("u_" .. player.UserId, data)
    end)
    if not ok then warn("CritterHeist save failed for " .. player.UserId .. ": " .. tostring(err)) end
end

local function allowed(player, key, cooldown)
    local now = os.clock()
    lastAction[player] = lastAction[player] or {}
    if now - (lastAction[player][key] or 0) < cooldown then return false end
    lastAction[player][key] = now
    return true
end

Players.PlayerAdded:Connect(function(player)
    local ok, raw = pcall(function() return Store:GetAsync("u_" .. player.UserId) end)
    if not ok then
        warn("CritterHeist load failed for " .. player.UserId .. "; gameplay locked to protect saved data")
        loadedOk[player] = false
        return
    end
    sessions[player] = cleanData(raw)
    loadedOk[player] = true
    sendState(player)
end)

GetState.OnServerInvoke = function(player)
    local data = sessions[player]
    if not data or not loadedOk[player] then return nil end
    return publicState(data)
end

local function performHatch(player, eggName)
    if not allowed(player, "hatch", 1) then return false, "Please wait before hatching again." end
    local data = sessions[player]
    if not data or not loadedOk[player] then return false, "Your data is still loading. Please rejoin if this continues." end
    if type(eggName) ~= "string" or not Config.HatchCost[eggName] then return false, "Unknown egg." end
    local cost = Config.HatchCost[eggName]
    if data.Coins < cost then return false, "Not enough coins." end
    local pool = Config.Eggs[eggName]
    local total = 0
    local lucky = player:GetAttribute("Pass_LuckyHatcher") == true
    for _, pet in ipairs(pool) do
        local weight = pet.Weight
        if lucky and (pet.Rarity == "Rare" or pet.Rarity == "Legendary") then weight *= 2 end
        total += weight
    end
    local roll = math.random(1, total)
    local chosen
    for _, pet in ipairs(pool) do
        local weight = pet.Weight
        if lucky and (pet.Rarity == "Rare" or pet.Rarity == "Legendary") then weight *= 2 end
        roll -= weight
        if roll <= 0 then chosen = pet break end
    end
    if not chosen then return false, "Hatching failed. Try again." end
    data.Coins -= cost
    table.insert(data.Pets, { Uid = HttpService:GenerateGUID(false), Id = chosen.Id, Rarity = chosen.Rarity, Power = chosen.Power })
    sendState(player)
    return true, chosen.Id, chosen.Rarity
end
HatchRequest.OnServerInvoke = performHatch
WorldHatchRequest.OnServerEvent:Connect(function(player, eggName)
    local ok, result = performHatch(player, eggName)
    if not ok then warn("World hatch denied for " .. player.UserId .. ": " .. tostring(result)) end
end)

EquipRequest.OnServerInvoke = function(player, uid)
    if not allowed(player, "equip", 0.25) then return false, "Slow down." end
    local data = sessions[player]
    if not data or not loadedOk[player] or type(uid) ~= "string" then return false, "Your data is unavailable. Please rejoin." end
    local found = false
    for _, pet in ipairs(data.Pets) do if pet.Uid == uid then found = true break end end
    if not found then return false, "Creature not found." end

    for i, equippedUid in ipairs(data.Equipped) do
        if equippedUid == uid then table.remove(data.Equipped, i); sendState(player); return true, "Unequipped." end
    end
    local equipLimit = Config.MaxEquipped + (player:GetAttribute("Pass_ExtraSlots") and 2 or 0)
    if #data.Equipped >= equipLimit then return false, "Your team is full." end
    table.insert(data.Equipped, uid)
    sendState(player)
    return true, "Equipped."
end

SellRequest.OnServerInvoke = function(player, uid)
    if not allowed(player, "sell", 0.5) then return false, "Slow down." end
    local data = sessions[player]
    if not data or not loadedOk[player] or type(uid) ~= "string" then return false, "Your data is unavailable. Please rejoin." end
    for i, pet in ipairs(data.Pets) do
        if pet.Uid == uid then
            for j, equippedUid in ipairs(data.Equipped) do
                if equippedUid == uid then table.remove(data.Equipped, j) break end
            end
            local multiplier = player:GetAttribute("Pass_VIP") and 2 or 1
            local value = math.max(10, math.floor((tonumber(pet.Power) or 1) * 20 * multiplier))
            table.remove(data.Pets, i)
            data.Coins += value
            sendState(player)
            return true, value
        end
    end
    return false, "Creature not found."
end

Players.PlayerRemoving:Connect(function(player)
    save(player)
    sessions[player] = nil
    loadedOk[player] = nil
    lastAction[player] = nil
end)

game:BindToClose(function()
    for player in pairs(sessions) do save(player) end
end)

task.spawn(function()
    while true do
        task.wait(60)
        for player in pairs(sessions) do save(player) end
    end
end)
