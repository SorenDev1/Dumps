-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TIER_1 = 1
t1[1] = "TIER_1"
self.TIER_2 = 2
t1[2] = "TIER_2"
self.TIER_3 = 3
t1[3] = "TIER_3"
self.TIER_4 = 4
t1[4] = "TIER_4"
self.TIER_5 = 5
t1[5] = "TIER_5"

local t4 = {
    [self.TIER_1] = {
        secCharge = 1,
        maxSpellCharges = 2,
        numTotalCrystalsReq = 0,
        projectileType = "sorcerer_projectile_1",
        projectileVelocity = 70,
        projectileLifetime = 0.9,
        projectileOnHitDamage = 10,
        explosionDamageMultiplier = 0.65,
        explodeRadius = 2.8,
        explodePower = 1.5,
        abilityId = AbilityId.SORCERER_EXPLOSION_TIER_1,
        abilityIcon = BedwarsImageId.SORCERER_ABILITY_TIER_1,
        nextTier = self.TIER_2,
        explosionDamageRadius = 4 * BLOCK_SIZE
    },
    [self.TIER_2] = {
        secCharge = 1,
        maxSpellCharges = 3,
        projectileType = "sorcerer_projectile_2",
        projectileVelocity = 100,
        projectileLifetime = 1,
        projectileOnHitDamage = 12,
        explosionDamageMultiplier = 0.7,
        explodeRadius = 3.2,
        explodePower = 2,
        abilityId = AbilityId.SORCERER_EXPLOSION_TIER_2,
        abilityIcon = BedwarsImageId.SORCERER_ABILITY_TIER_1,
        nextTier = self.TIER_3,
        numTotalCrystalsReq = RunService:IsStudio() and 2 or 5,
        explosionDamageRadius = 4.6 * BLOCK_SIZE
    },
    [self.TIER_3] = {
        secCharge = 2,
        maxSpellCharges = 4,
        projectileType = "sorcerer_projectile_3",
        projectileVelocity = 140,
        projectileLifetime = 1.1,
        projectileOnHitDamage = 14,
        explosionDamageMultiplier = 0.75,
        explodeRadius = 3.8,
        explodePower = 10,
        abilityId = AbilityId.SORCERER_EXPLOSION_TIER_3,
        abilityIcon = BedwarsImageId.SORCERER_ABILITY_TIER_2,
        nextTier = self.TIER_4,
        numTotalCrystalsReq = RunService:IsStudio() and 3 or 12,
        explosionDamageRadius = 5.2 * BLOCK_SIZE
    },
    [self.TIER_4] = {
        secCharge = 2,
        maxSpellCharges = 5,
        projectileType = "sorcerer_projectile_4",
        projectileVelocity = 200,
        projectileLifetime = 1.3,
        projectileOnHitDamage = 18,
        explosionDamageMultiplier = 0.8,
        explodeRadius = 4.4,
        explodePower = 10.5,
        abilityId = AbilityId.SORCERER_EXPLOSION_TIER_4,
        abilityIcon = BedwarsImageId.SORCERER_ABILITY_TIER_2,
        numTotalCrystalsReq = RunService:IsStudio() and 4 or 20,
        explosionDamageRadius = 6 * BLOCK_SIZE,
        nextTier = self.TIER_5
    },
    [self.TIER_5] = {
        secCharge = 3,
        maxSpellCharges = 6,
        projectileType = "sorcerer_projectile_5",
        projectileVelocity = 245,
        projectileLifetime = 1.55,
        projectileOnHitDamage = 24,
        explosionDamageMultiplier = 0.9,
        explodeRadius = 5.2,
        explodePower = 12,
        abilityId = AbilityId.SORCERER_EXPLOSION_TIER_5,
        abilityIcon = BedwarsImageId.SORCERER_ABILITY_TIER_3,
        numTotalCrystalsReq = RunService:IsStudio() and 5 or 32,
        explosionDamageRadius = 6.8 * BLOCK_SIZE
    }
}
local t9 = {
    NUM_CRYSTALS_SPAWNED_MATCH_START = RunService:IsStudio() and 30 or 12,
    SPELL_CHARGE_MOVE_SPEED_MODIFIER = 0.5,
    HIGHEST_TIER = self.TIER_5,
    getSorcererTierData = function(p1) -- line: 116
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}

t9.getSorcererTier = function(p2) -- line: 120
    -- upvalues: DeviceUtil (copy), v1 (copy), self (copy), t4 (copy)
    if DeviceUtil.isHoarceKat() then
        return self.TIER_4
    end

    local CrystalsCollected = p2:GetAttribute("CrystalsCollected")
    local v3, v4

    if CrystalsCollected == 0 then
        v4 = false
    elseif CrystalsCollected == CrystalsCollected and CrystalsCollected then
        v3 = CrystalsCollected
        v4 = true
    else
        v4 = false
    end

    if not v4 then
        v3 = 0
    end

    local v5 = v1.entries(t4)

    local function v6(p3, p4) -- line: 131
        local numTotalCrystalsReq = p3[2].numTotalCrystalsReq

        if numTotalCrystalsReq == nil then
            numTotalCrystalsReq = 0
        end

        local numTotalCrystalsReq2 = p4[2].numTotalCrystalsReq

        if numTotalCrystalsReq2 == nil then
            numTotalCrystalsReq2 = 0
        end

        return numTotalCrystalsReq2 < numTotalCrystalsReq
    end

    table.sort(v5, v6)

    local v7

    for v8, v9 in v5 do
        local _ = v8 - 1
        local _ = v9[1]
        local numTotalCrystalsReq = v9[2].numTotalCrystalsReq

        if numTotalCrystalsReq == nil then
            numTotalCrystalsReq = 0
        end

        if numTotalCrystalsReq <= v3 == true then
            v7 = v9
            break
        end

        v7 = nil
    end

    if v7 ~= nil then
        v7 = v7[1]
    end

    if v7 == nil then
        v7 = self.TIER_1
    end

    return v7
end

t9.getSorcererMeta = function() -- line: 177
    -- upvalues: t4 (copy)
    return t4
end

t9.getSorcererTierFromCharge = function(p5) -- line: 181
    -- upvalues: v1 (copy), self (copy), t4 (copy)
    local v10 = v1.entries(t4)

    local function v11(p6, p7) -- line: 183
        return p6[2].secCharge < p7[2].secCharge
    end

    table.sort(v10, v11)

    local v12

    for v13, v14 in v10 do
        local _ = v13 - 1
        local _ = v14[1]

        if p5 < v14[2].secCharge == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    if v12 ~= nil then
        v12 = v12[1]
    end

    if v12 == nil then
        v12 = self.TIER_1
    end

    return v12
end

return {
    SorcererTier = self,
    SorcererTierMeta = t4,
    SorcererBalance = t9
}
