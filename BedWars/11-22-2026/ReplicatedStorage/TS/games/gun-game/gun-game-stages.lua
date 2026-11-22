-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    gunGameStages = {
        {
            {
                quantity = 1,
                item = ItemType.IRON_GAUNTLETS
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.LASER_SWORD
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.WOOD_CROSSBOW
            },
            {
                quantity = 1e999,
                item = ItemType.ARROW
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.IRON_SWORD
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.CARROT_CANNON
            },
            {
                quantity = 1e999,
                item = ItemType.CARROT_ROCKET
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.NINJA_CHAKRAM_3
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.IRON_SCYTHE
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.TOY_HAMMER
            }
        },
        {
            {
                quantity = 1e999,
                item = ItemType.SPEAR
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.IRON_GREAT_HAMMER
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.HEADHUNTER
            },
            {
                quantity = 1e999,
                item = ItemType.ARROW
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.IRON_DAGGER
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.BANANARANG
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.STONE_SWORD
            }
        },
        {
            {
                quantity = 1,
                item = ItemType.BAGUETTE
            }
        }
    }
}
