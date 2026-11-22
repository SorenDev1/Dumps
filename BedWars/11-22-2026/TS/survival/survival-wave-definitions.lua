-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    SurvivalWaveDefinitions = {
        {
            totalPenguins = 13,
            rewards = {
                {
                    amount = 10,
                    itemType = ItemType.IRON
                }
            },
            spawnRules = {
                spawnLocationCount = 2
            }
        },
        {
            totalPenguins = 13,
            announcement = "Tall penguins are now spawning!",
            rewards = {
                {
                    amount = 20,
                    itemType = ItemType.IRON
                }
            },
            spawnRules = {
                spawnLocationCount = 2
            }
        },
        {
            totalPenguins = 13,
            announcement = "A pirate ship approaching!",
            rewards = {
                {
                    amount = 25,
                    itemType = ItemType.IRON
                },
                {
                    amount = 1,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 3
            }
        },
        {
            totalPenguins = 17,
            announcement = "Bomber penguins are now spawning!",
            rewards = {
                {
                    amount = 30,
                    itemType = ItemType.IRON
                },
                {
                    amount = 1,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 3
            }
        },
        {
            totalPenguins = 21,
            announcement = "The next wave is gonna be a big one",
            rewards = {
                {
                    amount = 35,
                    itemType = ItemType.IRON
                },
                {
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 4
            }
        },
        {
            totalPenguins = 20,
            announcement = "Sniper penguins are now spawning!",
            rewards = {
                {
                    amount = 40,
                    itemType = ItemType.IRON
                },
                {
                    amount = 3,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 5
            }
        },
        {
            totalPenguins = 26,
            announcement = "Big penguins are now spawning!",
            rewards = {
                {
                    amount = 40,
                    itemType = ItemType.IRON
                },
                {
                    amount = 4,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 6
            }
        },
        {
            totalPenguins = 26,
            announcement = "Wizard penguins are now spawning!",
            rewards = {
                {
                    amount = 45,
                    itemType = ItemType.IRON
                },
                {
                    amount = 5,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 7
            }
        },
        {
            totalPenguins = 23,
            announcement = "The king penguin is coming...",
            rewards = {
                {
                    amount = 50,
                    itemType = ItemType.IRON
                },
                {
                    amount = 6,
                    itemType = ItemType.EMERALD
                }
            },
            spawnRules = {
                spawnLocationCount = 8
            }
        },
        {
            totalPenguins = 30,
            announcement = "THE KING PENGUIN IS HERE!",
            rewards = {},
            spawnRules = {
                spawnLocationCount = 8
            }
        }
    }
}
