local Config = {}

Config.DataStoreName = "CritterHeist_PlayerData_v1"
Config.StartingCoins = 250
Config.MaxEquipped = 3

-- Create these passes under this experience, then replace each 0 with its real Pass ID.
-- Zero disables a pass safely until the owner configures it.
Config.Gamepasses = {
    VIP = { Id = 2129448397, DisplayName = "VIP", Description = "VIP name tag and 2x coin rewards." },
    ExtraSlots = { Id = 2132036354, DisplayName = "Extra Team Slots", Description = "Equip up to 5 creatures instead of 3." },
    LuckyHatcher = { Id = 2132342297, DisplayName = "Lucky Hatcher", Description = "Improved odds for Rare and Legendary creatures." },
}
Config.HatchCost = { Basic = 100, Forest = 350, Mystic = 1000 }

Config.Eggs = {
    Basic = {
        { Id = "Mossling", Weight = 55, Rarity = "Common", Power = 1 },
        { Id = "PebblePup", Weight = 30, Rarity = "Uncommon", Power = 2 },
        { Id = "CloudCub", Weight = 12, Rarity = "Rare", Power = 4 },
        { Id = "SunFox", Weight = 3, Rarity = "Legendary", Power = 8 },
    },
    Forest = {
        { Id = "FernFawn", Weight = 55, Rarity = "Common", Power = 3 },
        { Id = "BrambleBat", Weight = 30, Rarity = "Uncommon", Power = 5 },
        { Id = "GlowToad", Weight = 12, Rarity = "Rare", Power = 9 },
        { Id = "AncientStag", Weight = 3, Rarity = "Legendary", Power = 16 },
    },
    Mystic = {
        { Id = "StarMoth", Weight = 55, Rarity = "Common", Power = 8 },
        { Id = "RuneHare", Weight = 30, Rarity = "Uncommon", Power = 12 },
        { Id = "MoonDrake", Weight = 12, Rarity = "Rare", Power = 20 },
        { Id = "VoidPhoenix", Weight = 3, Rarity = "Legendary", Power = 35 },
    },
}

return Config
