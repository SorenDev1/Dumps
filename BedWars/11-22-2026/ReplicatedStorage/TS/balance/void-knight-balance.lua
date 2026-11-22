-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ARMOR_SCALE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").ARMOR_SCALE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ProgressPerIron = 1,
    IronPerConsume = 10,
    ProgressPerEmerald = 1,
    EmeraldPerConsume = 1,
    ProgressPerMeleeDamage = 0.005,
    ProgressPerProjectileDamage = 0.002,
    ProgressPerKill = 1,
    ResourceProgressBarColor = Color3.fromRGB(167, 102, 208),
    KillProgressBarColor = Color3.fromRGB(220, 100, 100),
    GoldenChosenColor = Color3.fromRGB(218, 133, 65),
    AscendedDamageBoost = 1.2,
    AscendedHealthBoost = 1.3,
    AscendedDuration = 15
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.BASE = 0
t2[0] = "BASE"
self.ENHANCED = 1
t2[1] = "ENHANCED"
self.EMPOWERED = 2
t2[2] = "EMPOWERED"
self.CORRUPTED = 3
t2[3] = "CORRUPTED"
self.CHOSEN = 4
t2[4] = "CHOSEN"
t1.ProgressTiers = self
t1.SwordItems = {
    ItemType.NOCTIUM_BLADE,
    ItemType.NOCTIUM_BLADE_2,
    ItemType.NOCTIUM_BLADE_3,
    ItemType.NOCTIUM_BLADE_4
}
t1.TierAttribute = "VoidKnightTier"
t1.ProgressAttribute = "VoidKnightProgress"
t1.KillsAttribute = "VoidKnightKills"
t1.HaltedProgressAttribute = "VoidKnightHaltedProgress"

local t5 = {
    [t1.ProgressTiers.BASE] = {
        name = "Base Form",
        description = "",
        icon = BedwarsImageId.VOID_KNIGHT_TIER_1,
        progressionRequirements = {
            resourceCount = 90,
            killsAssists = 1,
            resourceType = ItemType.IRON
        },
        swordItem = ItemType.NOCTIUM_BLADE,
        armorValues = {
            ARMOR_SCALE * 1.5,
            ARMOR_SCALE * 2,
            ARMOR_SCALE * 1
        }
    },
    [t1.ProgressTiers.ENHANCED] = {
        name = "Enhanced Form",
        description = "You have grown stronger, the Void enhances your abilities.",
        icon = BedwarsImageId.VOID_KNIGHT_TIER_2,
        progressionRequirements = {
            resourceCount = 160,
            killsAssists = 2,
            resourceType = ItemType.IRON
        },
        swordItem = ItemType.NOCTIUM_BLADE_2,
        armorValues = {
            ARMOR_SCALE * 3,
            ARMOR_SCALE * 4,
            ARMOR_SCALE * 2
        }
    },
    [t1.ProgressTiers.EMPOWERED] = {
        name = "Empowered Form",
        description = "You have grown stronger, the Void empowers your abilities with decay.",
        unlocksDecay = true,
        icon = BedwarsImageId.VOID_KNIGHT_TIER_3,
        progressionRequirements = {
            resourceCount = 11,
            killsAssists = 4,
            resourceType = ItemType.EMERALD
        },
        swordItem = ItemType.NOCTIUM_BLADE_3,
        armorValues = {
            ARMOR_SCALE * 6,
            ARMOR_SCALE * 6,
            ARMOR_SCALE * 3
        }
    },
    [t1.ProgressTiers.CORRUPTED] = {
        name = "Corrupted Form",
        description = "You have become corrupted, the Void shields you from harm.",
        unlocksDecay = true,
        unlocksShield = true,
        icon = BedwarsImageId.VOID_KNIGHT_TIER_4,
        progressionRequirements = {
            resourceCount = 44,
            killsAssists = 6,
            resourceType = ItemType.EMERALD
        },
        swordItem = ItemType.NOCTIUM_BLADE_4,
        armorValues = {
            ARMOR_SCALE * 6,
            ARMOR_SCALE * 8,
            ARMOR_SCALE * 5
        }
    },
    [t1.ProgressTiers.CHOSEN] = {
        name = "Chosen Form",
        description = "You have been chosen, the Void grants you its full power.",
        unlocksDecay = true,
        unlocksShield = true,
        unlocksAscendancy = true,
        icon = BedwarsImageId.VOID_KNIGHT_TIER_5,
        swordItem = ItemType.NOCTIUM_BLADE_4,
        armorValues = {
            ARMOR_SCALE * 6,
            ARMOR_SCALE * 10,
            ARMOR_SCALE * 5
        }
    }
}

return {
    getVoidKnightDefinitionForTier = function(p1) -- getVoidKnightDefinitionForTier | line: 129
        -- upvalues: t5 (copy)
        return t5[p1]
    end,
    VoidKnightBalance = t1,
    VoidKnightTierDefinitions = t5
}
