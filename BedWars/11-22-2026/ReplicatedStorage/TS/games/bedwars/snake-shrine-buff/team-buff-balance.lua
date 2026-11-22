-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    TeamBuffBalance = {
        POISON_SWORD_CHANCE = 25,
        SHOP_REBATE_PERCENTAGE = 0.15,
        RECYCLE_CHANCE = {
            [ItemType.TELEPEARL] = 20,
            [ItemType.GLUE_PROJECTILE] = 20,
            [ItemType.FIREBALL] = 10
        },
        DEFAULT_RECYCLE_CHANCE = 25,
        SNAKE_AGILITY_SPEED_MULTIPLIER = 1.5
    }
}
