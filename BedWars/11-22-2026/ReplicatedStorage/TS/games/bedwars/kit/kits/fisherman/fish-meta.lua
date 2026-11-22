-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GOLD = "gold"
t1.gold = "GOLD"
self.SPECIAL = "special"
t1.special = "SPECIAL"
self.DIAMOND = "diamond"
t1.diamond = "DIAMOND"
self.IRON = "iron"
t1.iron = "IRON"

local t4 = {
    [self.GOLD] = {
        name = "Gold",
        model = "fish_gold",
        icon = images.ui.common.diamond_icon,
        color = Color3.fromRGB(247, 181, 44)
    },
    [self.SPECIAL] = {
        name = "Special",
        model = "fish_special",
        icon = images.ui.common.diamond_icon,
        color = Color3.fromRGB(220, 111, 127)
    },
    [self.DIAMOND] = {
        name = "Diamond",
        model = "fish_diamond",
        icon = images.ui.common.diamond_icon,
        color = Color3.fromRGB(2, 247, 247)
    },
    [self.IRON] = {
        name = "Iron",
        model = "fish_iron",
        icon = images.ui.common.diamond_icon,
        color = Color3.fromRGB(145, 140, 146)
    }
}

return {
    getFishMetadata = function(p1) -- getFishMetadata | line: 45
        -- upvalues: t4 (copy)
        return t4[p1]
    end,
    FishType = self,
    FishMeta = t4
}
