-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    BountyUtil = {
        GEAR_PAYOUTS = {
            [ItemType.LEATHER_CHESTPLATE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(20, 30)
                }
            },
            [ItemType.IRON_CHESTPLATE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(40, 60)
                }
            },
            [ItemType.DIAMOND_CHESTPLATE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(30, 50)
                },
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(3, 4)
                }
            },
            [ItemType.WARRIOR_CHESTPLATE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(45, 55)
                },
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(4, 5)
                }
            },
            [ItemType.VOID_CHESTPLATE] = {
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(4, 6)
                }
            },
            [ItemType.EMERALD_CHESTPLATE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(45, 55)
                },
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(12, 15)
                }
            },
            [ItemType.NOCTIUM_BLADE] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(10, 15)
                }
            },
            [ItemType.NOCTIUM_BLADE_2] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(40, 60)
                }
            },
            [ItemType.NOCTIUM_BLADE_3] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(60, 80)
                },
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(2, 3)
                }
            },
            [ItemType.NOCTIUM_BLADE_4] = {
                {
                    itemType = ItemType.IRON,
                    amount = NumberRange.new(45, 55)
                },
                {
                    itemType = ItemType.EMERALD,
                    amount = NumberRange.new(10, 13)
                }
            }
        },
        PAYOUT_ORDER = {
            ItemType.EMERALD_CHESTPLATE,
            ItemType.DIAMOND_CHESTPLATE,
            ItemType.IRON_CHESTPLATE,
            ItemType.LEATHER_CHESTPLATE
        },
        GEAR_SCORE = {
            [ItemType.LEATHER_CHESTPLATE] = 1,
            [ItemType.IRON_CHESTPLATE] = 2,
            [ItemType.DIAMOND_CHESTPLATE] = 3,
            [ItemType.WARRIOR_CHESTPLATE] = 3,
            [ItemType.VOID_CHESTPLATE] = 3,
            [ItemType.EMERALD_CHESTPLATE] = 4
        },
        GEAR_HEALTH_EQUIVALANCE = {
            [ItemType.LEATHER_CHESTPLATE] = 140,
            [ItemType.IRON_CHESTPLATE] = 240,
            [ItemType.DIAMOND_CHESTPLATE] = 330,
            [ItemType.EMERALD_CHESTPLATE] = 440
        },
        MAX_TIME_ALIVE_SCALING_SEC = 300,
        MAX_ASSIST_TIME = 10,
        MIN_TIME_ALIVE = 20
    }
}
