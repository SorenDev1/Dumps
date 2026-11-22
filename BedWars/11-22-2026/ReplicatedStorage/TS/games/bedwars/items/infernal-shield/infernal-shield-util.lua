-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    InfernalShieldfUtil = {
        SHIELD_ITEMS = {
            ItemType.INFERNAL_SHIELD,
            ItemType.GLITCH_INFERNAL_SHIELD
        },
        COOLDOWN_SEC = 11,
        DURATION_SEC = 9
    }
}
