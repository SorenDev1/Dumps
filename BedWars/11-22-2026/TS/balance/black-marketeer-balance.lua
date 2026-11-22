-- https://lua.expert

local BlackMarketShopTier = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "black-marketeer", "black-marketeer-constants").BlackMarketShopTier

return {
    BlackMarketeerBalance = {
        COIN_LIFETIME_SEC = 20,
        BLACK_MARKET_OPEN_SHOP_COOLDOWN = 20,
        BLACK_MARKET_CLOSE_SHOP_COOLDOWN = 5,
        BLACK_MARKET_REROLL_SHOP_COOLDOWN = 8,
        BLACK_MARKET_NUM_RAND_ITEMS = {
            [BlackMarketShopTier[1]] = 5,
            [BlackMarketShopTier[2]] = 6,
            [BlackMarketShopTier[3]] = 7,
            [BlackMarketShopTier[4]] = 8
        },
        BLACK_MARKET_RAND_ITEM_DISCOUNT = {
            [BlackMarketShopTier[1]] = 0.15,
            [BlackMarketShopTier[2]] = 0.2,
            [BlackMarketShopTier[3]] = 0.2,
            [BlackMarketShopTier[4]] = 0.25
        },
        BLACK_MARKET_PROFIT_PERCENT = 0.2,
        FURY_POTION_DURATION = 30,
        FURY_POTION_ATTACK_SPEED_MULTIPLIER = 1.2,
        SERPENTS_TOUCH_POTION_DURATION = 30
    }
}
