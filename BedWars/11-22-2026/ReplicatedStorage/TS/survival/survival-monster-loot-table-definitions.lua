-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TIER1 = 0
t1[0] = "TIER1"
self.TIER2 = 1
t1[1] = "TIER2"
self.TIER3 = 2
t1[2] = "TIER3"
self.TIER4 = 3
t1[3] = "TIER4"
self.TIER5 = 4
t1[4] = "TIER5"

return {
    SurvivalMonsterLootCategory = self,
    SurvivalMonsterCategoryLootData = {
        [self.TIER1] = {
            lootTable = WeightedSelect.new({
                {
                    weight = 70,
                    amount = 1,
                    itemType = ItemType.IRON
                },
                {
                    weight = 30,
                    amount = 2,
                    itemType = ItemType.IRON
                }
            })
        },
        [self.TIER2] = {
            lootTable = WeightedSelect.new({
                {
                    weight = 40,
                    amount = 1,
                    itemType = ItemType.IRON
                },
                {
                    weight = 60,
                    amount = 2,
                    itemType = ItemType.IRON
                }
            })
        },
        [self.TIER3] = {
            lootTable = WeightedSelect.new({
                {
                    weight = 55,
                    amount = 2,
                    itemType = ItemType.IRON
                },
                {
                    weight = 35,
                    amount = 3,
                    itemType = ItemType.IRON
                },
                {
                    weight = 10,
                    amount = 1,
                    itemType = ItemType.EMERALD
                }
            })
        },
        [self.TIER4] = {
            lootTable = WeightedSelect.new({
                {
                    weight = 50,
                    amount = 5,
                    itemType = ItemType.IRON
                },
                {
                    weight = 35,
                    amount = 1,
                    itemType = ItemType.EMERALD
                },
                {
                    weight = 15,
                    amount = 2,
                    itemType = ItemType.EMERALD
                }
            })
        },
        [self.TIER5] = {
            lootTable = WeightedSelect.new({
                {
                    weight = 100,
                    amount = 10,
                    itemType = ItemType.EMERALD
                }
            })
        }
    }
}
