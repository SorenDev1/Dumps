-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BridgeDuelConfig = {
        WOOL_AMOUNT = 50,
        DEPTH_OF_BRIDGE_BLOCKS = 8,
        SCORE_AMOUNT_TO_WIN = 5,
        ROUND_COUNTDOWN = 5,
        RESPAWN_TIME_BASE = 1,
        RESPAWN_TIME_MAX = 5,
        RESPAWN_TIME_INCREASE_PER_DEATH = 0.5,
        STARTER_ITEMS = {
            [ItemType.LEATHER_HELMET] = 1,
            [ItemType.LEATHER_CHESTPLATE] = 1,
            [ItemType.LEATHER_BOOTS] = 1,
            [ItemType.WOOD_BOW] = 1,
            [ItemType.ARROW] = 8,
            [ItemType.SHEARS] = 1
        }
    }
}
