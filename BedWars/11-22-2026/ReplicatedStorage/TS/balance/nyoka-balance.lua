-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE

return {
    NyokaBalance = {
        MIN_HEAL_RADIUS = BLOCK_SIZE * 3,
        MAX_HEAL_RADIUS = BLOCK_SIZE * 6,
        HEAL_TICK_RATE = 0.3,
        DEFAULT_HEAL_AMOUNT_PER_TICK = 9,
        MENDING_CANOPY_STAFF_DEFAULT_MANA = 100,
        MANA_COST_PER_TICK = 2,
        MENDING_CANOPY_STAFF_MANA_REGEN_AMOUNT_PER_TICK = 1.5,
        STAFF_CHARGE_TICK_RATE = RunService:IsStudio() and 0.25 or 0.25,
        STAFF_MAX_CHARGE = 100,
        STAFF_CHARGE_PER_TICK = 3,
        STAFF_CHARGE_DECAY_TICK_RATE = 1,
        STAFF_CHARGE_DECAY_AMOUNT_PER_TICK = 4,
        STAFF_KNOCKBACK_TICK_RATE = 0.3,
        STAFF_KNOCKBACK_CHARGE_REQUIRED = 20,
        STAFF_GLIDE_CHARGE_REQUIRED = 20,
        STAFF_GLIDE_GRAVITY_MULTIPLIER = 0.7
    }
}
