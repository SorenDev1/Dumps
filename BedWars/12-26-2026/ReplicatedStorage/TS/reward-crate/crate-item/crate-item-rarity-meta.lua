-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateTiers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-tier-types").CrateTiers
local t1 = {
    [CrateItemRarity.ONE_STAR] = {
        id = "common",
        stars = 1,
        gradient = {
            colorBottom = ColorUtil.hexColor(11711154),
            colorTop = ColorUtil.hexColor(16777215)
        },
        tier = CrateTiers.ONE
    },
    [CrateItemRarity.TWO_STAR] = {
        id = "uncommon",
        stars = 2,
        gradient = {
            colorBottom = ColorUtil.hexColor(3319890),
            colorTop = ColorUtil.hexColor(5626232)
        },
        tier = CrateTiers.ONE
    },
    [CrateItemRarity.THREE_STAR] = {
        id = "rare",
        stars = 3,
        gradient = {
            colorBottom = ColorUtil.hexColor(4224511),
            colorTop = ColorUtil.hexColor(6211071)
        },
        tier = CrateTiers.ONE
    },
    [CrateItemRarity.FOUR_STAR] = {
        id = "epic",
        stars = 4,
        gradient = {
            colorBottom = ColorUtil.hexColor(10639871),
            colorTop = ColorUtil.hexColor(13983487)
        },
        tier = CrateTiers.ONE
    },
    [CrateItemRarity.FIVE_STAR] = {
        id = "legendary",
        stars = 5,
        gradient = {
            colorBottom = ColorUtil.hexColor(16711680),
            colorTop = ColorUtil.hexColor(16728642)
        },
        tier = CrateTiers.ONE
    },
    [CrateItemRarity.SIX_STAR] = {
        id = "mythic",
        stars = 1,
        gradient = {
            colorBottom = ColorUtil.hexColor(16753720),
            colorTop = ColorUtil.hexColor(16770560)
        },
        tier = CrateTiers.TWO
    }
}

return {
    getCrateItemRarityMeta = function(p1) -- getCrateItemRarityMeta | line: 62
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
