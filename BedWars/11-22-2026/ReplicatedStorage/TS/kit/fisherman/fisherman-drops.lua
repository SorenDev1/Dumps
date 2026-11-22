-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weighted-select").WeightedSelect
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GREEN = 0
t1[0] = "GREEN"
self.BLUE = 1
t1[1] = "BLUE"
self.PURPLE = 2
t1[2] = "PURPLE"
self.ORANGE = 3
t1[3] = "ORANGE"

return {
    FishGroup = self,
    FishermanDropsEarlyGame = WeightedSelect.new({
        {
            id = "special_fish_1",
            weight = 1,
            fishModel = "fish_gold",
            fishSizeMultiplier = 2.5,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_4",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.TNT
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 4,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 12,
                    itemType = ItemType.BLASTPROOF_CERAMIC
                }
            }
        },
        {
            id = "special_fish_9",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.GLUE_PROJECTILE
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 1.5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 7,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 3,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 5,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 10,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 10,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 45,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 20,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 30,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_3",
            weight = 30,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 15,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanDropsLateGame = WeightedSelect.new({
        {
            id = "special_fish_1",
            weight = 1,
            fishModel = "fish_gold",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_4",
            weight = 3.5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.TNT
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "special_fish_9",
            weight = 4,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 12,
                    itemType = ItemType.BLASTPROOF_CERAMIC
                }
            }
        },
        {
            id = "special_fish_10",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.GLUE_PROJECTILE
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 3,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 7,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 3,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 6,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 5,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 10,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 5,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 75,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 10,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 50,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanCommonDropsEarlyGame = WeightedSelect.new({
        {
            id = "fish_coin_fish_1",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 7,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "fish_coin_fish_2",
            weight = 6,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "special_fish_1",
            weight = 0.01,
            fishModel = "fish_gold",
            fishSizeMultiplier = 2.5,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.01,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.01,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_4",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.TNT
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 4,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 12,
                    itemType = ItemType.BLASTPROOF_CERAMIC
                }
            }
        },
        {
            id = "special_fish_9",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.GLUE_PROJECTILE
                }
            }
        },
        {
            id = "special_fish_10",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 16,
                    itemType = ItemType.STONE_BRICK
                }
            }
        },
        {
            id = "special_fish_11",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 16,
                    itemType = ItemType.WOOD_PLANK_OAK
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 1,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 3,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 1,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 3,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 7,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 10,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 30,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 20,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 20,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_3",
            weight = 30,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanCommonDropsLateGame = WeightedSelect.new({
        {
            id = "fish_coin_fish_1",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 7,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "fish_coin_fish_2",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.FISH_COIN
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_1",
            weight = 0.05,
            fishModel = "fish_gold",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.05,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.05,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_4",
            weight = 3.5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.TNT
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "special_fish_9",
            weight = 4,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 12,
                    itemType = ItemType.BLASTPROOF_CERAMIC
                }
            }
        },
        {
            id = "special_fish_10",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.GLUE_PROJECTILE
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 2,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 3,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 2,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 6,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 4,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 10,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 5,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 60,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 10,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 40,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanBlueDropsEarlyGame = WeightedSelect.new({
        {
            id = "fish_coin_fish_1",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 7,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "fish_coin_fish_2",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "special_fish_1",
            weight = 1,
            fishModel = "fish_gold",
            fishSizeMultiplier = 2.5,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.05,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.05,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 1,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 3,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 6,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 2,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 4,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 10,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 7,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 40,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 10,
            fishModel = "fish_iron",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 30,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanBlueDropsLateGame = WeightedSelect.new({
        {
            id = "fish_coin_fish_1",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 7,
                    itemType = ItemType.FISH_COIN
                }
            }
        },
        {
            id = "fish_coin_fish_2",
            weight = 5,
            fishModel = "fish_special",
            fishSizeMultiplier = 2.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.FISH_COIN
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_1",
            weight = 1,
            fishModel = "fish_gold",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.2,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 4,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 5,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 6,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_3",
            weight = 8,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "diamond_fish_1",
            weight = 4,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 6,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_2",
            weight = 5,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "diamond_fish_3",
            weight = 10,
            fishModel = "fish_diamond",
            fishSizeMultiplier = 1,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.DIAMOND
                }
            }
        },
        {
            id = "iron_fish_1",
            weight = 5,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 75,
                    itemType = ItemType.IRON
                }
            }
        },
        {
            id = "iron_fish_2",
            weight = 5,
            fishModel = "fish_iron",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 60,
                    itemType = ItemType.IRON
                }
            }
        }
    }),
    FishermanPurpleDrops = WeightedSelect.new({
        {
            id = "special_fish_1",
            weight = 2,
            fishModel = "fish_gold",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.EMERALD
                },
                {
                    amount = 14,
                    itemType = ItemType.DIAMOND
                },
                {
                    amount = 100,
                    itemType = ItemType.IRON
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 8
            }
        },
        {
            id = "special_fish_2",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.CHARGE_SHIELD
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 0.35,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 7,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 8,
                    itemType = ItemType.OBSIDIAN
                }
            }
        },
        {
            id = "special_fish_8",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 8,
                    itemType = ItemType.FISHERMAN_CORAL
                }
            }
        },
        {
            id = "special_fish_9",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.GLUE_PROJECTILE_CHARGING
                }
            }
        },
        {
            id = "special_fish_10",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.TORNADO_LAUNCHER
                }
            }
        },
        {
            id = "special_fish_11",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.TELEPEARL
                }
            }
        },
        {
            id = "special_fish_12",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.BALLOON
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 3,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 6,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        },
        {
            id = "emerald_fish_2",
            weight = 5,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 4,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        }
    }),
    FishermanOrangeDrops = WeightedSelect.new({
        {
            id = "special_fish_1",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 4,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "special_fish_2",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "special_fish_3",
            weight = 1,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "special_fish_4",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_SCYTHE
                }
            }
        },
        {
            id = "special_fish_5",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_GREAT_HAMMER
                }
            }
        },
        {
            id = "special_fish_6",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_DAGGER
                }
            }
        },
        {
            id = "special_fish_7",
            weight = 2,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_GAUNTLETS
                }
            }
        },
        {
            id = "emerald_fish_1",
            weight = 2,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 2,
            drops = {
                {
                    amount = 20,
                    itemType = ItemType.EMERALD
                }
            },
            weightScaling = {
                lowScaleMultiplier = 0.5,
                highScaleMultiplier = 1,
                amountOfFishToScaleToMax = 5
            }
        }
    }),
    BLUE_FISH_UPGRADED_DROPS = {
        {
            id = "addon_fish_blue_1",
            weight = 2,
            fishModel = "fish_emerald",
            fishSizeMultiplier = 4,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.KNOCKBACK_FISH
                }
            }
        },
        {
            id = "addon_fish_blue_2",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.BALLOON
                }
            }
        },
        {
            id = "addon_fish_blue_3",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 2,
                    itemType = ItemType.BANANA_PEEL
                }
            }
        },
        {
            id = "addon_fish_blue_4",
            weight = 3,
            fishModel = "fish_special",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FRYING_PAN
                }
            }
        }
    },
    PURPLE_FISH_UPGRADED_DROPS = {
        {
            id = "addon_fish_1",
            weight = 0.5,
            fishModel = "shark",
            fishSizeMultiplier = 4,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_LAUNCHER
                },
                {
                    amount = 10,
                    itemType = ItemType.ROCKET_LAUNCHER_MISSILE
                }
            }
        },
        {
            id = "addon_fish_2",
            weight = 2,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            drops = {
                {
                    amount = 3,
                    itemType = ItemType.SIEGE_TNT
                }
            }
        },
        {
            id = "addon_fish_3",
            weight = 2,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 10,
                    itemType = ItemType.FIREBALL
                }
            }
        },
        {
            id = "addon_fish_4",
            weight = 0.5,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FISHERMAN_SCYTHE
                }
            }
        },
        {
            id = "addon_fish_5",
            weight = 0.5,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FISHERMAN_GREAT_HAMMER
                }
            }
        },
        {
            id = "addon_fish_6",
            weight = 0.5,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FISHERMAN_DAGGER
                }
            }
        },
        {
            id = "addon_fish_7",
            weight = 0.5,
            fishModel = "shark",
            fishSizeMultiplier = 1.5,
            ignoreMultiplier = true,
            drops = {
                {
                    amount = 1,
                    itemType = ItemType.FISHERMAN_WARFIST
                }
            }
        }
    }
}
