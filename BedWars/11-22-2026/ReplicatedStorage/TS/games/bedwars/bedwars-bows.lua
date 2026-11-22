-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BedwarsBows = {
        ItemType.WOOD_BOW,
        ItemType.FALCONER_BOW,
        ItemType.FEATHER_BOW,
        ItemType.GOLDEN_BOW,
        ItemType.WOOD_CROSSBOW,
        ItemType.OG_WOOD_CROSSBOW,
        ItemType.FLOWER_CROSSBOW,
        ItemType.FALCONER_CROSSBOW,
        ItemType.TACTICAL_CROSSBOW,
        ItemType.HEADHUNTER,
        ItemType.FLOWER_HEADHUNTER,
        ItemType.TACTICAL_HEADHUNTER,
        ItemType.FALCONER_HEADHUNTER
    }
}
