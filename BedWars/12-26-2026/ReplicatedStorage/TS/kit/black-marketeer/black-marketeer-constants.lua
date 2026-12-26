-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BlackMarketShopTier = {
        "TIER0",
        ItemType.BLACK_MARKET_UPGRADE_1,
        ItemType.BLACK_MARKET_UPGRADE_2,
        ItemType.BLACK_MARKET_UPGRADE_3
    }
}
