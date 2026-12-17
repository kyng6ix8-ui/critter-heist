local Config = {}

Config.DataStoreName = "CritterHeist_PlayerData_v1"
Config.StartingCoins = 250
Config.MaxEquipped = 3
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
