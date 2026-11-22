-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BlockHuntConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-config").BlockHuntConfig

return {
    BlockHuntHidersShop = {
        {
            amount = 1,
            price = 100,
            limitPerGame = 1,
            itemType = ItemType.BAGUETTE,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 100,
            limitPerGame = 2,
            itemType = ItemType.SPEED_POTION,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 100,
            limitPerGame = 1,
            itemType = ItemType.WOOD_BOW,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 8,
            price = 20,
            limitPerGame = 1,
            itemType = ItemType.ARROW,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 80,
            limitPerGame = 1,
            itemType = ItemType.STONE_SWORD,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            superiorItems = { ItemType.IRON_SWORD },
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 100,
            limitPerGame = 1,
            itemType = ItemType.IRON_SWORD,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        }
    }
}
