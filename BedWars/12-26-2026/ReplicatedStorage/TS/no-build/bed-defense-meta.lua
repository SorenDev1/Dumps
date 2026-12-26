-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BedDefenseMeta = {
        {
            layers = { ItemType.WOOL_WHITE },
            cost = {
                amount = 0,
                itemType = ItemType.IRON
            }
        },
        {
            layers = { ItemType.WOOD_PLANK_OAK },
            cost = {
                amount = 16,
                itemType = ItemType.IRON
            }
        },
        {
            layers = {
                ItemType.WOOD_PLANK_OAK,
                ItemType.WOOL_WHITE
            },
            cost = {
                amount = 20,
                itemType = ItemType.IRON
            }
        },
        {
            layers = {
                ItemType.WOOD_PLANK_OAK,
                ItemType.STONE_BRICK
            },
            cost = {
                amount = 40,
                itemType = ItemType.IRON
            }
        },
        {
            layers = {
                ItemType.WOOD_PLANK_OAK,
                ItemType.STONE_BRICK,
                ItemType.BLASTPROOF_CERAMIC
            },
            cost = {
                amount = 80,
                itemType = ItemType.IRON
            }
        }
    }
}
