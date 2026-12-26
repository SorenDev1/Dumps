-- https://lua.expert

local PvPArenaAugmentCategory = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-category").PvPArenaAugmentCategory
local t1 = {
    [PvPArenaAugmentCategory.SILVER] = {
        title = {
            displayName = "Silver",
            color = Color3.fromRGB(192, 192, 192)
        },
        hexagonOutlineGradient = ColorSequence.new(Color3.fromRGB(122, 122, 122), Color3.fromRGB(255, 255, 255))
    },
    [PvPArenaAugmentCategory.GOLD] = {
        title = {
            displayName = "Gold",
            color = Color3.fromRGB(245, 181, 41)
        },
        hexagonOutlineGradient = ColorSequence.new(Color3.fromRGB(245, 181, 41), Color3.fromRGB(255, 250, 247))
    },
    [PvPArenaAugmentCategory.PRISMATIC] = {
        title = {
            displayName = "Prismatic",
            color = Color3.fromRGB(43, 219, 255)
        },
        hexagonOutlineGradient = ColorSequence.new(Color3.fromRGB(43, 219, 255), Color3.fromRGB(219, 186, 255))
    }
}

return {
    getPvpArenaAugmentCategoryMeta = function(p1) -- getPvpArenaAugmentCategoryMeta | line: 27
        -- upvalues: PvPArenaAugmentCategory (copy), t1 (copy)
        return t1[if p1 == nil then PvPArenaAugmentCategory.SILVER else p1]
    end
}
