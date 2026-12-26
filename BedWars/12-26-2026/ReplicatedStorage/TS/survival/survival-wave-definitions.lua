-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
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
        boss = "pirate-ship",
        announcement = "A pirate ship is approaching!",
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
        boss = "king-penguin",
        announcement = "THE KING PENGUIN IS HERE!",
        rewards = {},
        spawnRules = {
            spawnLocationCount = 8
        }
    }
}

return {
    getSurvivalWaveDefinition = function(p1) -- getSurvivalWaveDefinition | line: 134
        -- upvalues: t1 (copy)
        local v1 = p1 - 1
        local n1 = 0

        for _ in t1 do
            n1 += 1
        end

        return t1[v1 % n1 + 1]
    end,
    SurvivalWaveDefinitions = t1
}
