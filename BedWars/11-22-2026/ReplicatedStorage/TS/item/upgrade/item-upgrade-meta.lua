-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    [ItemType.WOOD_SWORD] = { ItemType.STONE_SWORD },
    [ItemType.STONE_SWORD] = { ItemType.IRON_SWORD },
    [ItemType.IRON_SWORD] = { ItemType.DIAMOND_SWORD },
    [ItemType.DIAMOND_SWORD] = { ItemType.EMERALD_SWORD }
}
local t2 = {
    [ItemType.WOOD_SCYTHE] = { ItemType.STONE_SCYTHE },
    [ItemType.STONE_SCYTHE] = { ItemType.IRON_SCYTHE },
    [ItemType.IRON_SCYTHE] = { ItemType.DIAMOND_SCYTHE },
    [ItemType.DIAMOND_SCYTHE] = { ItemType.MYTHIC_SCYTHE }
}
local t3 = {
    [ItemType.WOOD_DAGGER] = { ItemType.STONE_DAGGER },
    [ItemType.STONE_DAGGER] = { ItemType.IRON_DAGGER },
    [ItemType.IRON_DAGGER] = { ItemType.DIAMOND_DAGGER },
    [ItemType.DIAMOND_DAGGER] = { ItemType.MYTHIC_DAGGER }
}
local t4 = {
    [ItemType.WOOD_GREAT_HAMMER] = { ItemType.STONE_GREAT_HAMMER },
    [ItemType.STONE_GREAT_HAMMER] = { ItemType.IRON_GREAT_HAMMER },
    [ItemType.IRON_GREAT_HAMMER] = { ItemType.DIAMOND_GREAT_HAMMER },
    [ItemType.DIAMOND_GREAT_HAMMER] = { ItemType.MYTHIC_GREAT_HAMMER }
}
local t5 = {
    [ItemType.WOOD_GAUNTLETS] = { ItemType.STONE_GAUNTLETS },
    [ItemType.STONE_GAUNTLETS] = { ItemType.IRON_GAUNTLETS },
    [ItemType.IRON_GAUNTLETS] = { ItemType.DIAMOND_GAUNTLETS },
    [ItemType.DIAMOND_GAUNTLETS] = { ItemType.MYTHIC_GAUNTLETS }
}
local t6 = {
    [ItemType.WOOD_DAO] = { ItemType.STONE_DAO },
    [ItemType.STONE_DAO] = { ItemType.IRON_DAO },
    [ItemType.IRON_DAO] = { ItemType.DIAMOND_DAO },
    [ItemType.DIAMOND_DAO] = { ItemType.EMERALD_DAO }
}
local t7 = {
    [ItemType.WOOD_GUN_BLADE] = { ItemType.STONE_GUN_BLADE },
    [ItemType.STONE_GUN_BLADE] = { ItemType.IRON_GUN_BLADE },
    [ItemType.IRON_GUN_BLADE] = { ItemType.DIAMOND_GUN_BLADE },
    [ItemType.DIAMOND_GUN_BLADE] = { ItemType.EMERALD_GUN_BLADE }
}

return {
    ItemUpgradeMeta = {
        t1,
        {
            [ItemType.WOOD_BOW] = { ItemType.WOOD_CROSSBOW }
        },
        {
            [ItemType.BASEBALL_BAT] = { ItemType.FRYING_PAN }
        },
        {
            [ItemType.LEATHER_HELMET] = { ItemType.IRON_HELMET },
            [ItemType.IRON_HELMET] = { ItemType.DIAMOND_HELMET },
            [ItemType.DIAMOND_HELMET] = { ItemType.EMERALD_HELMET }
        },
        {
            [ItemType.LEATHER_CHESTPLATE] = { ItemType.IRON_CHESTPLATE },
            [ItemType.IRON_CHESTPLATE] = { ItemType.DIAMOND_CHESTPLATE },
            [ItemType.DIAMOND_CHESTPLATE] = { ItemType.EMERALD_CHESTPLATE }
        },
        {
            [ItemType.LEATHER_BOOTS] = { ItemType.IRON_BOOTS },
            [ItemType.IRON_BOOTS] = { ItemType.DIAMOND_BOOTS },
            [ItemType.DIAMOND_BOOTS] = { ItemType.EMERALD_BOOTS }
        },
        t2,
        t3,
        t4,
        t5,
        t6,
        t7
    }
}
