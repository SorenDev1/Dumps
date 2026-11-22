-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RANGE = "range"
t1.range = "RANGE"
self.HEAT = "heat"
t1.heat = "HEAT"
self.POWER = "power"
t1.power = "POWER"

local t4 = {
    [self.HEAT] = {
        name = "Heat",
        tiers = {
            {
                name = "+100% Fire Damage",
                price = 1,
                values = { 100 },
                currency = ItemType.EMBER
            },
            {
                name = "+180% Fire Damage",
                price = 2,
                values = { 180 },
                currency = ItemType.EMBER
            },
            {
                name = "+250% Fire Damage",
                price = 3,
                values = { 250 },
                currency = ItemType.EMBER
            },
            {
                name = "+50% Fire Armor Penetration",
                price = 6,
                values = { 250, 50 },
                currency = ItemType.EMBER
            }
        }
    },
    [self.POWER] = {
        name = "Power",
        tiers = {
            {
                name = "+30% Brittle Attack Damage",
                price = 1,
                values = { 30 },
                currency = ItemType.EMBER
            },
            {
                name = "+50% Brittle Attack Damage",
                price = 2,
                values = { 50 },
                currency = ItemType.EMBER
            },
            {
                name = "+80% Brittle Attack Damage",
                price = 3,
                values = { 80 },
                currency = ItemType.EMBER
            },
            {
                name = "Flames Knockback Enemies",
                price = 8,
                values = { 80, 0.65 },
                currency = ItemType.EMBER
            }
        }
    },
    [self.RANGE] = {
        name = "Range",
        tiers = {
            {
                name = "+25% Flame Range",
                price = 1,
                values = { 25 },
                currency = ItemType.EMBER
            },
            {
                name = "+50% Flame Range",
                price = 2,
                values = { 50 },
                currency = ItemType.EMBER
            },
            {
                name = "+75% Flame Range",
                price = 3,
                values = { 75 },
                currency = ItemType.EMBER
            },
            {
                name = "Fire Burns Flammable Blocks",
                price = 4,
                values = { 75, 1 },
                currency = ItemType.EMBER
            }
        }
    }
}

return {
    getFlamethrowerUpgradeMeta = function(p1) -- getFlamethrowerUpgradeMeta | line: 91
        -- upvalues: t4 (copy)
        return t4[p1]
    end,
    FlamethrowerUpgrade = self,
    FlamethrowerUpgradeMeta = t4
}
