-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local FrostyHammerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STRENGTH = "strength"
t1.strength = "STRENGTH"
self.SHIELD = "shield"
t1.shield = "SHIELD"
self.SPEED = "speed"
t1.speed = "SPEED"

local t4 = {
    [self.STRENGTH] = {
        name = "Strength",
        tiers = {
            {
                name = tostring(FrostyHammerBalance.DAMAGE_LV1) .. " Attack Damage",
                values = { 100 },
                price = FrostyHammerBalance.ATTACK_LEVEL1_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.DAMAGE_LV2) .. " Attack Damage",
                values = { 180 },
                price = FrostyHammerBalance.ATTACK_LEVEL2_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.DAMAGE_LV3) .. " Attack Damage",
                values = { 250 },
                price = FrostyHammerBalance.ATTACK_LEVEL3_COST,
                currency = ItemType.FROST_CRYSTAL
            }
        }
    },
    [self.SPEED] = {
        name = "Speed",
        tiers = {
            {
                name = tostring(FrostyHammerBalance.ATTACK_SPEED_LV1) .. " Attack Cooldown",
                values = { 100 },
                price = FrostyHammerBalance.SPEED_LEVEL1_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.ATTACK_SPEED_LV2) .. " Attack Cooldown",
                values = { 180 },
                price = FrostyHammerBalance.SPEED_LEVEL2_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.ATTACK_SPEED_LV3) .. " Attack Cooldown",
                values = { 250 },
                price = FrostyHammerBalance.SPEED_LEVEL3_COST,
                currency = ItemType.FROST_CRYSTAL
            }
        }
    },
    [self.SHIELD] = {
        name = "SHIELD",
        tiers = {
            {
                name = tostring(FrostyHammerBalance.SHIELD_LV1) .. " shield per attack",
                values = { 100 },
                price = FrostyHammerBalance.SHIELD_LEVEL1_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.SHIELD_LV2) .. " shield per attack",
                values = { 180 },
                price = FrostyHammerBalance.SHIELD_LEVEL2_COST,
                currency = ItemType.FROST_CRYSTAL
            },
            {
                name = tostring(FrostyHammerBalance.SHIELD_LV3) .. " shield per attack",
                values = { 250 },
                price = FrostyHammerBalance.SHIELD_LEVEL3_COST,
                currency = ItemType.FROST_CRYSTAL
            }
        }
    }
}

return {
    getFrostyHammerUpgradeMeta = function(p1) -- getFrostyHammerUpgradeMeta | line: 77
        -- upvalues: t4 (copy)
        return t4[p1]
    end,
    FrostyHammerUpgrade = self,
    FrostyHammerUpgradeMeta = t4
}
