-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    HAMMER_COOLDOWN = 5,
    HAMMER_TAKEOFF_GRACE_SECONDS = 1,
    HAMMER_MAX_SLAM_DURATION_SECONDS = 3,
    HAMMER_REACTIVATION_SAFETY_GAP_SECONDS = 0.5,
    HAMMER_MIN_TAKEOFF_VELOCITY_FRACTION = 0.25,
    HAMMER_FALL_OVERRIDE_CLEANUP_DELAY_SECONDS = 0.5,
    HAMMER_RADIUS = 16,
    HAMMER_FULL_DAMAGE_RADIUS = 4,
    HAMMER_EDGE_DAMAGE_MULTIPLIER = 0.4,
    MAX_TIER = 3,
    MAX_DAMAGE_DROP_BLOCKS = 30,
    MAX_SLAM_DAMAGE = 150,
    KNOCKBACK_SCALE_PER_BLOCK = 0.02,
    MAX_KNOCKBACK_SCALE = 1.6
}
local t2 = {
    {
        tier = 1,
        baseDamage = 15,
        damagePerBlock = 2.25,
        jumpForce = 18,
        moveSpeedMultiplier = 2.25,
        verticalKnockbackMultiplier = 1.25,
        fallDamageMultiplier = 0.5,
        successfulSlamFallDamageMultiplier = 0.3,
        armorPenetration = 0,
        itemType = ItemType.JADE_HAMMER
    },
    {
        tier = 2,
        baseDamage = 24,
        damagePerBlock = 3,
        jumpForce = 23,
        moveSpeedMultiplier = 2.75,
        verticalKnockbackMultiplier = 1.75,
        fallDamageMultiplier = 0.35,
        successfulSlamFallDamageMultiplier = 0.15,
        armorPenetration = 0.2,
        itemType = ItemType.JADE_HAMMER_2
    },
    {
        tier = 3,
        baseDamage = 33,
        damagePerBlock = 3.9,
        jumpForce = 28,
        moveSpeedMultiplier = 3.25,
        verticalKnockbackMultiplier = 2.25,
        fallDamageMultiplier = 0.2,
        successfulSlamFallDamageMultiplier = 0,
        armorPenetration = 0.4,
        itemType = ItemType.JADE_HAMMER_3
    }
}

t1.HAMMER_TIER_DEFINITIONS = t2

local function v1(p1) -- line: 71
    return p1.itemType
end

local v3 = table.create(#t2)

for v4, v5 in t2 do
    local _ = v4 - 1

    v3[v4] = v5.itemType
end

t1.HAMMER_ITEM_TYPES = v3

local function getHammerDefinition(p2) -- line: 82
    -- upvalues: t2 (copy)
    for v6, v7 in t2 do
        local _ = v6 - 1

        if v7.itemType == p2 == true then
            return v7
        end
    end

    return nil
end

t1.getHammerDefinition = getHammerDefinition

function t1.isJadeHammer(p3) -- line: 98
    -- upvalues: getHammerDefinition (copy)
    return getHammerDefinition(p3) ~= nil
end

function t1.getStarterHammerItem(p4) -- line: 102
    -- upvalues: ItemType (copy), t2 (copy)
    local v8 = #t2 - 1
    local v9 = false
    local v10

    repeat
        if v9 then
            v8 -= 1
        else
            v9 = true
        end

        if not (v8 >= 0) then
            return ItemType.JADE_HAMMER
        end

        v10 = t2[v8 + 1]
    until p4(v10.itemType)

    return v10.itemType
end

function t1.getMaximumSlamDuration(p5) -- line: 124
    return (math.max(0, (math.min(3, p5 - 0.5))))
end

function t1.calculateSlamDamage(p6, p7) -- line: 128
    -- upvalues: BLOCK_SIZE (copy)
    local v14 = math.min(math.max(0, p7) / BLOCK_SIZE, 30)

    return (math.min(p6.baseDamage + v14 * p6.damagePerBlock, 150))
end

function t1.calculateSlamFalloff(p8) -- line: 133
    return 1 - math.clamp((p8 - 4) / 12, 0, 1) * 0.6
end

function t1.calculateSlamKnockback(p9, p10) -- line: 138
    -- upvalues: BLOCK_SIZE (copy)
    local v18 = math.min(1 + math.max(0, p10) / BLOCK_SIZE * 0.02, 1.6)

    return {
        horizontal = v18,
        vertical = p9.verticalKnockbackMultiplier * v18
    }
end

return {
    JadeBalance = t1
}
