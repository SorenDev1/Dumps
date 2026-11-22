-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SILVER = 0
t1[0] = "SILVER"
self.GOLD = 1
t1[1] = "GOLD"

return {
    DiscountTier = self,
    discountAmount = {
        [self.SILVER] = 0.25,
        [self.GOLD] = 0.4
    },
    discountColor = {
        [self.SILVER] = Color3.fromRGB(211, 211, 211),
        [self.GOLD] = Color3.fromRGB(212, 175, 55)
    },
    discountImage = {
        [self.SILVER] = images.ui.clans.clan_cp_coin,
        [self.GOLD] = images.ui.merchant.gold_icon
    }
}
