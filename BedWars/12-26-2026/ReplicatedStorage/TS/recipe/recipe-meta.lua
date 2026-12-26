-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    [ItemType.TIME_BOMB_POTION] = {
        timeToCraft = 3,
        ingredients = {
            ItemType.EMERALD_BLOCK,
            ItemType.EMERALD_BLOCK,
            ItemType.EMERALD_BLOCK
        },
        result = ItemType.TIME_BOMB_POTION
    },
    [ItemType.SLEEP_SPLASH_POTION] = {
        timeToCraft = 4,
        ingredients = {
            ItemType.MUSHROOMS,
            ItemType.MUSHROOMS,
            ItemType.MUSHROOMS
        },
        result = ItemType.SLEEP_SPLASH_POTION
    },
    [ItemType.BIG_SHIELD] = {
        timeToCraft = 7,
        ingredients = {
            ItemType.THORNS,
            ItemType.THORNS,
            ItemType.WILD_FLOWER
        },
        result = ItemType.BIG_SHIELD
    },
    [ItemType.POISON_SPLASH_POTION] = {
        timeToCraft = 5,
        ingredients = {
            ItemType.THORNS,
            ItemType.MUSHROOMS,
            ItemType.MUSHROOMS
        },
        result = ItemType.POISON_SPLASH_POTION
    },
    [ItemType.HEAL_SPLASH_POTION] = {
        timeToCraft = 5,
        ingredients = {
            ItemType.WILD_FLOWER,
            ItemType.WILD_FLOWER,
            ItemType.WILD_FLOWER
        },
        result = ItemType.HEAL_SPLASH_POTION
    }
}

return {
    getRecipeMeta = function(p1) -- getRecipeMeta | line: 31
        -- upvalues: t1 (copy)
        local v1 = t1[p1]

        if v1 == nil then
            return {
                timeToCraft = 2,
                ingredients = {}
            }
        end

        return v1
    end,
    recipes = t1
}
