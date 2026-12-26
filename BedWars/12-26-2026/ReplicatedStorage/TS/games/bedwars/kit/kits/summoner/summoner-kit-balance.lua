-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE

return {
    SummonerKitBalance = {
        SPELL_TIER_1_DATA = {
            castTime = 0.4,
            damage = 20,
            hitsToLevelUp = 2,
            splitDamage = 15,
            maxRadius = 4 * BLOCK_SIZE
        },
        SPELL_TIER_2_DATA = {
            castTime = 0.5,
            damage = 30,
            hitsToLevelUp = 3,
            splitDamage = 19,
            maxRadius = 5 * BLOCK_SIZE
        },
        SPELL_TIER_3_DATA = {
            castTime = 0.6,
            damage = 40,
            hitsToLevelUp = 5,
            splitDamage = 20,
            maxRadius = 6 * BLOCK_SIZE
        },
        SPELL_TIER_4_DATA = {
            castTime = 0.7,
            damage = 55,
            hitsToLevelUp = nil,
            splitDamage = 20,
            maxRadius = 7 * BLOCK_SIZE
        },
        SPELL_COOLDOWN = RunService:IsStudio() and 3 or 20,
        SPELL_CAST_RANGE = 15 * BLOCK_SIZE,
        CIRCLE_MIN_RADIUS = 1 * BLOCK_SIZE,
        CIRCLE_HEIGHT = 5 * BLOCK_SIZE,
        SPELL_DAMAGE_REDUCTION_MULTIPLIER = 0.9,
        SPELL_MINIMUM_CAST_TIME = 0.5,
        CASTING_MOVE_SPEED_MULTIPLIER = 0.85,
        CLAW_TIER_1_DATA = {
            level = 1,
            damage = 20,
            splitDamage = 6
        },
        CLAW_TIER_2_DATA = {
            level = 2,
            damage = 25,
            splitDamage = 10
        },
        CLAW_TIER_3_DATA = {
            level = 3,
            damage = 35,
            splitDamage = 13
        },
        CLAW_TIER_4_DATA = {
            level = 4,
            damage = 46,
            splitDamage = 16
        },
        CLAW_HITBOX_DIMENSIONS = Vector3.new(4.5 * BLOCK_SIZE, 2 * BLOCK_SIZE, 6.5 * BLOCK_SIZE),
        CLAW_COOLDOWN = 0.45,
        CLAW_CAN_HIT_THROUGH_BLOCKS = false,
        SUMMON_CAN_HIT_THROUGH_BLOCKS = false
    }
}
