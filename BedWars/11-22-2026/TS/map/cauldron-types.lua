-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BrewablePotions = {
        ItemType.INVISIBILITY_POTION,
        ItemType.JUMP_POTION
    }
}
