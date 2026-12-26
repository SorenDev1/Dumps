-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BedWarsArmor = {
        {
            ItemType.LEATHER_HELMET,
            ItemType.LEATHER_CHESTPLATE,
            ItemType.LEATHER_BOOTS
        },
        {
            ItemType.WARRIOR_HELMET,
            ItemType.WARRIOR_CHESTPLATE,
            ItemType.WARRIOR_BOOTS
        },
        {
            ItemType.IRON_HELMET,
            ItemType.IRON_CHESTPLATE,
            ItemType.IRON_BOOTS
        },
        {
            ItemType.DIAMOND_HELMET,
            ItemType.DIAMOND_CHESTPLATE,
            ItemType.DIAMOND_BOOTS
        },
        {
            ItemType.EMERALD_HELMET,
            ItemType.EMERALD_CHESTPLATE,
            ItemType.EMERALD_BOOTS
        },
        {
            ItemType.VOID_HELMET,
            ItemType.VOID_CHESTPLATE,
            ItemType.VOID_BOOTS
        }
    },
    BedwarsArmorSet = {
        LEATHER = {
            ItemType.LEATHER_HELMET,
            ItemType.LEATHER_CHESTPLATE,
            ItemType.LEATHER_BOOTS
        },
        IRON = {
            ItemType.IRON_HELMET,
            ItemType.IRON_CHESTPLATE,
            ItemType.IRON_BOOTS
        },
        DIAMOND = {
            ItemType.DIAMOND_HELMET,
            ItemType.DIAMOND_CHESTPLATE,
            ItemType.DIAMOND_BOOTS
        },
        EMERALD = {
            ItemType.EMERALD_HELMET,
            ItemType.EMERALD_CHESTPLATE,
            ItemType.EMERALD_BOOTS
        },
        WARRIOR = {
            ItemType.WARRIOR_HELMET,
            ItemType.WARRIOR_CHESTPLATE,
            ItemType.WARRIOR_BOOTS
        },
        VOID = {
            ItemType.VOID_HELMET,
            ItemType.VOID_CHESTPLATE,
            ItemType.VOID_BOOTS
        }
    },
    ArmorPieceToChestplateMap = {
        [ItemType.LEATHER_HELMET] = ItemType.LEATHER_CHESTPLATE,
        [ItemType.LEATHER_BOOTS] = ItemType.LEATHER_CHESTPLATE,
        [ItemType.IRON_HELMET] = ItemType.IRON_CHESTPLATE,
        [ItemType.IRON_BOOTS] = ItemType.IRON_CHESTPLATE,
        [ItemType.DIAMOND_HELMET] = ItemType.DIAMOND_CHESTPLATE,
        [ItemType.DIAMOND_BOOTS] = ItemType.DIAMOND_CHESTPLATE,
        [ItemType.EMERALD_HELMET] = ItemType.EMERALD_CHESTPLATE,
        [ItemType.EMERALD_BOOTS] = ItemType.EMERALD_CHESTPLATE,
        [ItemType.WARRIOR_HELMET] = ItemType.WARRIOR_CHESTPLATE,
        [ItemType.WARRIOR_BOOTS] = ItemType.WARRIOR_CHESTPLATE,
        [ItemType.VOID_HELMET] = ItemType.VOID_CHESTPLATE,
        [ItemType.VOID_BOOTS] = ItemType.VOID_CHESTPLATE
    },
    BedwarsArmorChestPlates = {
        ItemType.LEATHER_CHESTPLATE,
        ItemType.IRON_CHESTPLATE,
        ItemType.DIAMOND_CHESTPLATE,
        ItemType.EMERALD_CHESTPLATE,
        ItemType.WARRIOR_CHESTPLATE,
        ItemType.VOID_CHESTPLATE
    }
}
