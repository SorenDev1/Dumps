-- https://lua.expert

local WeightedSelect = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.COMMON = "common"
t1.common = "COMMON"
self.RARE = "rare"
t1.rare = "RARE"
self.EPIC = "epic"
t1.epic = "EPIC"

local t4 = {
    [self.EPIC] = {
        name = "EPIC",
        score = 10,
        rarity = 10,
        size = 3.5,
        fishModel = "fish_special",
        showRareEffect = true,
        color = Color3.fromRGB(242, 87, 87)
    },
    [self.RARE] = {
        name = "RARE",
        score = 5,
        rarity = 30,
        size = 3,
        fishModel = "fish_emerald",
        color = Color3.fromRGB(89, 235, 84)
    },
    [self.COMMON] = {
        name = "COMMON",
        score = 3,
        rarity = 100,
        size = 2.5,
        fishModel = "fish_diamond",
        color = Color3.fromRGB(0, 122, 255)
    }
}
local t5 = {
    FishWeightedSelect = WeightedSelect.new({
        {
            weight = t4[self.COMMON].rarity,
            fish = self.COMMON
        },
        {
            weight = t4[self.RARE].rarity,
            fish = self.RARE
        },
        {
            weight = t4[self.EPIC].rarity,
            fish = self.EPIC
        }
    })
}

t5.getFishMetadata = function(p1) -- line: 59
    -- upvalues: t4 (copy)
    return t4[p1]
end

return {
    IceFishingFish = self,
    IceFishMeta = t4,
    IceFishingUtil = t5
}
