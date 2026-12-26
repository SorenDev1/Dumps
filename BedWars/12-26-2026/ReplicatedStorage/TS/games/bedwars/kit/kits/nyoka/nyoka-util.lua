-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local NyokaBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "nyoka-balance").NyokaBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    {
        manaRegenRate = 1.5,
        minHealCooldownDuration = 0.9,
        maxHealCooldownDuration = 1.2,
        minHealAmount = 5,
        maxHealAmount = 7,
        itemType = ItemType.MENDING_CANOPY_STAFF_TIER_1,
        manaId = AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_1,
        abilities = {
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED,
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED
        },
        minHealRadius = NyokaBalance.MIN_HEAL_RADIUS,
        maxHealRadius = NyokaBalance.MAX_HEAL_RADIUS
    },
    {
        manaRegenRate = 2,
        minHealCooldownDuration = 0.75,
        maxHealCooldownDuration = 1.05,
        minHealAmount = 6,
        maxHealAmount = 8,
        minHorizontalKnockback = 0.3,
        maxHorizontalKnockback = 0.5,
        minVerticalKnockback = -0.15,
        maxVerticalKnockback = -0.25,
        minKnockbackCooldown = 0.75,
        maxKnockbackCooldown = 1.5,
        itemType = ItemType.MENDING_CANOPY_STAFF_TIER_2,
        manaId = AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_2,
        abilities = {
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED,
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED
        },
        minHealRadius = NyokaBalance.MIN_HEAL_RADIUS * 1.3,
        maxHealRadius = NyokaBalance.MAX_HEAL_RADIUS * 1.5
    },
    {
        manaRegenRate = 3,
        minHealCooldownDuration = 0.55,
        maxHealCooldownDuration = 0.85,
        minHealAmount = 7,
        maxHealAmount = 9,
        minHorizontalKnockback = 0.6,
        maxHorizontalKnockback = 0.9,
        minVerticalKnockback = -0.25,
        maxVerticalKnockback = -0.4,
        minKnockbackCooldown = 0.45,
        maxKnockbackCooldown = 1,
        itemType = ItemType.MENDING_CANOPY_STAFF_TIER_3,
        manaId = AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_3,
        abilities = {
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED,
            AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED
        },
        extraAbilities = { AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE },
        minHealRadius = NyokaBalance.MIN_HEAL_RADIUS * 1.5,
        maxHealRadius = NyokaBalance.MAX_HEAL_RADIUS * 2
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 57
        return "NyokaUtil"
    end
})

self.__index = self

function self.new(...) -- line: 62
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 66
end

function self.isMendingCanopyStaff(_, p3) -- line: 68
    -- upvalues: t1 (copy)
    local v3

    for v4, v5 in t1 do
        local _ = v4 - 1

        if v5.itemType == p3 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    return not not v3
end

function self.getMendingStaffTierData(_, p5) -- line: 83
    -- upvalues: t1 (copy)
    local v6

    for v7, v8 in t1 do
        local _ = v7 - 1

        if v8.itemType == p5 == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    return v6
end

function self.getStaffAbilities(_, p7) -- line: 99
    -- upvalues: t1 (copy)
    local v9

    for v10, v11 in t1 do
        local _ = v10 - 1

        if v11.itemType == p7 == true then
            v9 = v11
            break
        end

        v9 = nil
    end

    if v9 ~= nil then
        v9 = v9.abilities
    end

    return v9
end

function self.getStaffExtraAbilities(_, p9) -- line: 119
    -- upvalues: t1 (copy)
    local v12

    for v13, v14 in t1 do
        local _ = v13 - 1

        if v14.itemType == p9 == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    if v12 ~= nil then
        v12 = v12.extraAbilities
    end

    return v12
end

function self.getManaId(_, p11) -- line: 139
    -- upvalues: t1 (copy)
    local v15

    for v16, v17 in t1 do
        local _ = v16 - 1

        if v17.itemType == p11 == true then
            v15 = v17
            break
        end

        v15 = nil
    end

    if v15 ~= nil then
        v15 = v15.manaId
    end

    return v15
end

function self.getManaRegenRate(_, p13) -- line: 159
    -- upvalues: NyokaBalance (copy), t1 (copy)
    local v18

    for v19, v20 in t1 do
        local _ = v19 - 1

        if v20.itemType == p13 == true then
            v18 = v20
            break
        end

        v18 = nil
    end

    if v18 ~= nil then
        v18 = v18.manaRegenRate
    end

    if v18 == nil then
        v18 = NyokaBalance.MENDING_CANOPY_STAFF_MANA_REGEN_AMOUNT_PER_TICK
    end

    return v18
end

function self.getStaffs(_) -- line: 183
    -- upvalues: t1 (copy)
    local t5 = {}

    for v21, v22 in t1 do
        local _ = v21 - 1

        table.insert(t5, v22.itemType)
    end

    return t5
end

return {
    MENDING_CANOPY_STAFF_TIER_DATA = t1,
    NyokaUtil = self
}
