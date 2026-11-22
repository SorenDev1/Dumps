-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.COMMON = 100
t2[100] = "COMMON"
self.UNCOMMON = 60
t2[60] = "UNCOMMON"
self.RARE = 25
t2[25] = "RARE"
self.EPIC = 10
t2[10] = "EPIC"
self.LEGENDARY = 3
t2[3] = "LEGENDARY"
t1.BattleRoyalLootRarity = self
t1.RarityEffectColors = {
    [self.COMMON] = Color3.new(1, 1, 1),
    [self.UNCOMMON] = Color3.new(0.25, 0.94, 0.22),
    [self.RARE] = Color3.fromRGB(40, 101, 234),
    [self.EPIC] = Color3.new(0.87, 0.24, 0.85),
    [self.LEGENDARY] = Color3.new(0.85, 0.7, 0.09)
}
t1.ItemRarityMap = {
    [ItemType.STONE_SWORD] = self.COMMON,
    [ItemType.IRON_SWORD] = self.UNCOMMON,
    [ItemType.DIAMOND_SWORD] = self.EPIC,
    [ItemType.EMERALD_SWORD] = self.LEGENDARY,
    [ItemType.STONE_PICKAXE] = self.COMMON,
    [ItemType.IRON_PICKAXE] = self.UNCOMMON,
    [ItemType.DIAMOND_PICKAXE] = self.EPIC,
    [ItemType.LEATHER_HELMET] = self.COMMON,
    [ItemType.IRON_HELMET] = self.UNCOMMON,
    [ItemType.DIAMOND_HELMET] = self.EPIC,
    [ItemType.EMERALD_HELMET] = self.LEGENDARY,
    [ItemType.LEATHER_CHESTPLATE] = self.COMMON,
    [ItemType.IRON_CHESTPLATE] = self.UNCOMMON,
    [ItemType.DIAMOND_CHESTPLATE] = self.EPIC,
    [ItemType.EMERALD_CHESTPLATE] = self.LEGENDARY,
    [ItemType.LEATHER_BOOTS] = self.COMMON,
    [ItemType.IRON_BOOTS] = self.UNCOMMON,
    [ItemType.DIAMOND_BOOTS] = self.EPIC,
    [ItemType.EMERALD_BOOTS] = self.LEGENDARY,
    [ItemType.WOOD_BOW] = self.UNCOMMON,
    [ItemType.WOOD_CROSSBOW] = self.RARE,
    [ItemType.TACTICAL_CROSSBOW] = self.EPIC,
    [ItemType.HEADHUNTER] = self.LEGENDARY,
    [ItemType.ARROW] = self.COMMON,
    [ItemType.TELEPEARL] = self.RARE,
    [ItemType.FIREBALL] = self.RARE,
    [ItemType.APPLE] = self.COMMON,
    [ItemType.GOLDEN_APPLE] = self.EPIC,
    [ItemType.MINI_SHIELD] = self.UNCOMMON,
    [ItemType.BIG_SHIELD] = self.RARE,
    [ItemType.PIE] = self.UNCOMMON,
    [ItemType.FURY_POTION] = self.RARE,
    [ItemType.SERPENTS_TOUCH_POTION] = self.RARE
}

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 73
        return "BattleRoyaleLootTable"
    end
})

self2.__index = self2

function self2.new(...) -- line: 78
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 82
end

self2.Tier0Chest = WeightedSelect.new({
    {
        amount = 1,
        itemType = ItemType.STONE_SWORD,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.IRON_SWORD,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.STONE_PICKAXE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.IRON_PICKAXE,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_HELMET,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_CHESTPLATE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_BOOTS,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.IRON_HELMET,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.IRON_CHESTPLATE,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.IRON_BOOTS,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.WOOD_BOW,
        weight = self.RARE,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(8, 16)
            }
        }
    },
    {
        amount = 1,
        itemType = ItemType.APPLE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.MINI_SHIELD,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.BIG_SHIELD,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.PIE,
        weight = self.UNCOMMON
    }
})
self2.Tier1Chest = WeightedSelect.new({
    {
        amount = 1,
        itemType = ItemType.IRON_SWORD,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_SWORD,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.IRON_PICKAXE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_PICKAXE,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.IRON_HELMET,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.IRON_CHESTPLATE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.IRON_BOOTS,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_HELMET,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_CHESTPLATE,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_BOOTS,
        weight = self.LEGENDARY
    },
    {
        itemType = ItemType.FIREBALL,
        amount = NumberRange.new(1, 3),
        weight = self.EPIC
    },
    {
        itemType = ItemType.ARROW,
        amount = NumberRange.new(16, 24),
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.TELEPEARL,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.WOOD_BOW,
        weight = self.COMMON,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(8, 16)
            }
        }
    },
    {
        amount = 1,
        itemType = ItemType.WOOD_CROSSBOW,
        weight = self.EPIC,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(16, 32)
            }
        }
    },
    {
        itemType = ItemType.APPLE,
        amount = NumberRange.new(1, 3),
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.BIG_SHIELD,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.PIE,
        weight = self.RARE
    }
})
self2.Tier2Chest = WeightedSelect.new({
    {
        amount = 1,
        itemType = ItemType.DIAMOND_SWORD,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_SWORD,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_PICKAXE,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_HELMET,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_CHESTPLATE,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_BOOTS,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_HELMET,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_CHESTPLATE,
        weight = self.LEGENDARY
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_BOOTS,
        weight = self.LEGENDARY
    },
    {
        itemType = ItemType.FIREBALL,
        amount = NumberRange.new(1, 2),
        weight = self.RARE
    },
    {
        itemType = ItemType.ARROW,
        amount = NumberRange.new(50),
        weight = self.EPIC
    },
    {
        amount = 1,
        itemType = ItemType.TELEPEARL,
        weight = self.RARE
    },
    {
        amount = 1,
        itemType = ItemType.WOOD_CROSSBOW,
        weight = self.COMMON,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(16, 32)
            }
        }
    },
    {
        amount = 1,
        itemType = ItemType.TACTICAL_CROSSBOW,
        weight = self.RARE,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(16, 32)
            }
        }
    },
    {
        itemType = ItemType.APPLE,
        amount = NumberRange.new(2, 3),
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.GOLDEN_APPLE,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.FURY_POTION,
        weight = self.EPIC
    },
    {
        amount = 1,
        itemType = ItemType.SERPENTS_TOUCH_POTION,
        weight = self.EPIC
    }
})
self2.Tier3Chest = WeightedSelect.new({
    {
        amount = 1,
        itemType = ItemType.DIAMOND_SWORD,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_SWORD,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_PICKAXE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_HELMET,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_CHESTPLATE,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.DIAMOND_BOOTS,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_HELMET,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_CHESTPLATE,
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.EMERALD_BOOTS,
        weight = self.UNCOMMON
    },
    {
        itemType = ItemType.FIREBALL,
        amount = NumberRange.new(1, 5),
        weight = self.RARE
    },
    {
        itemType = ItemType.ARROW,
        amount = NumberRange.new(50),
        weight = self.RARE
    },
    {
        amount = 3,
        itemType = ItemType.TELEPEARL,
        weight = self.COMMON
    },
    {
        amount = 1,
        itemType = ItemType.TACTICAL_CROSSBOW,
        weight = self.COMMON,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(16, 32)
            }
        }
    },
    {
        amount = 1,
        itemType = ItemType.HEADHUNTER,
        weight = self.UNCOMMON,
        extraItems = {
            {
                itemType = ItemType.ARROW,
                amount = NumberRange.new(16, 32)
            }
        }
    },
    {
        itemType = ItemType.GOLDEN_APPLE,
        amount = NumberRange.new(1, 3),
        weight = self.UNCOMMON
    },
    {
        amount = 1,
        itemType = ItemType.FURY_POTION,
        weight = self.EPIC
    },
    {
        amount = 1,
        itemType = ItemType.SERPENTS_TOUCH_POTION,
        weight = self.EPIC
    }
})
t1.BattleRoyaleLootTable = self2

return {
    BattleRoyaleUtil = t1
}
