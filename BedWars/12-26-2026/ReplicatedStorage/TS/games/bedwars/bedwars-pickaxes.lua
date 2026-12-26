-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BedwarsPickaxes = {
        ItemType.WOOD_PICKAXE,
        ItemType.STONE_PICKAXE,
        ItemType.IRON_PICKAXE,
        ItemType.DIAMOND_PICKAXE,
        ItemType.LASER_PICKAXE
    }
}
