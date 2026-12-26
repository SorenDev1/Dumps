-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BlockHuntConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-config").BlockHuntConfig

return {
    BlockHuntHuntersShop = {
        {
            amount = 1,
            price = 300,
            limitPerGame = 1,
            itemType = ItemType.BLOCK_RADAR,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 100,
            limitPerGame = 1,
            itemType = ItemType.IRON_SWORD,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 200,
            limitPerGame = 1,
            itemType = ItemType.LASSO,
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
            itemType = ItemType.ARROW,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 100,
            limitPerGame = 2,
            itemType = ItemType.TNT,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 1,
            price = 150,
            limitPerGame = 2,
            itemType = ItemType.FIREBALL,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 500,
            limitPerGame = 1,
            itemType = ItemType.HUNTERS_ECHO,
            currency = BlockHuntConfig.BH_ITEM_CURRENCY,
            category = BedwarsShopCategory.Combat
        }
    }
}
