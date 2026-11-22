-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    GrimoireBalance = {
        SHIELD_SIZE = 100,
        GROUNDED_STATUS_EFFECT_DURATION = 10,
        MINIMUM_HEALTH_FOR_POWER_CAST = 75,
        UNDEAD_ARMY_SIZE = 3,
        UNDEAD_ARMY_DEFAULT_HELMET = ItemType.IRON_HELMET,
        UNDEAD_ARMY_DEFAULT_SWORD = ItemType.IRON_SWORD,
        FEEBLE_STATUS_EFFECT_DURATION = 30
    }
}
