-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BlockHuntConfig = {
        BH_ITEM_CURRENCY = ItemType.BLOCK_HUNT_COIN,
        RELEASE_MESSAGE_DELAY = 5,
        RELEASE_HUNTERS_DELAY = 45,
        MATCH_DURATION = 525,
        GIVE_HIDER_ALIVE_REWARD_INTERVAL = 30,
        HIDER_INVISIBLITY_DURATION = 10,
        HUNTER_STARTER_ITEMS = {
            [ItemType.WOOD_SWORD] = 1,
            [ItemType.IRON_HELMET] = 1,
            [ItemType.IRON_CHESTPLATE] = 1,
            [ItemType.IRON_BOOTS] = 1
        },
        HIDER_STARTER_ITEMS = {
            [ItemType.WOOD_SWORD] = 1
        }
    }
}
