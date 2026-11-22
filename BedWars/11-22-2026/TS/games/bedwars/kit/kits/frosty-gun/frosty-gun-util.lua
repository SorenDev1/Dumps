-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MIST = 0
t1[0] = "MIST"
self.PROJECTILE = 1
t1[1] = "PROJECTILE"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "FrostyStaffUtil"
    end
})

self2.__index = self2

function self2.new(...) -- line: 24
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 28
end

function self2.getWeaponMistDamage(_, p3) -- line: 30
    -- upvalues: ItemType (copy)
    if p3 == ItemType.FROST_STAFF_1 then
        return 4
    end

    if p3 == ItemType.FROST_STAFF_2 then
        return 7
    end

    if p3 == ItemType.FROST_STAFF_3 then
        return 12
    end

    return 0
end

function self2.getWeaponMistDamageCooldown(_, p5) -- line: 44
    -- upvalues: ItemType (copy)
    if p5 == ItemType.FROST_STAFF_1 or p5 == ItemType.FROST_STAFF_2 then
        return 0.18
    end

    if p5 == ItemType.FROST_STAFF_3 then
        return 0.16
    end

    return 0.2
end

function self2.getStackFromProjectile(_, p7) -- line: 58
    if p7 == "frosty_snowball_1" then
        return 2
    end

    if p7 == "frosty_snowball_2" then
        return 3
    end

    if p7 == "frosty_snowball_3" then
        return 4
    end

    return 0
end

function self2.getStackFromMist(_, p9) -- line: 72
    -- upvalues: ItemType (copy)
    if p9 == ItemType.FROST_STAFF_1 or p9 == ItemType.FROST_STAFF_2 or p9 == ItemType.FROST_STAFF_3 then
        return 1
    end

    return 0
end

function self2.isFrostyStaff(_, p11) -- line: 86
    -- upvalues: ItemType (copy)
    return not (p11 ~= ItemType.FROST_STAFF_1 and p11 ~= ItemType.FROST_STAFF_2 and p11 ~= ItemType.FROST_STAFF_3)
end

self2.MAX_COLD_STACK = 10
self2.MAX_SLOW = 0.5
self2.FROZEN_DURATION = 1.5
self2.COLD_DURATION = 7
self2.COLD_RESIST_DURATION = 10
self2.MIST_DAMAGE_ARMOR_MULTIPLIER = 0.85
self2.MIST_RANGE = BLOCK_SIZE * 8
self2.MAX_CHARGE_STACK = 1

return {
    FrostyGunMode = self,
    FrostyStaffUtil = self2
}
