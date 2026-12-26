-- https://lua.expert

return {
    RavenKitBalance = {
        RAVEN_RECEIVE_RATE_SECONDS = 45,
        MAX_RAVENS = 2,
        BASIC_RAVEN_COOLDOWN = 2,
        ULT_RAVEN_COOLDOWN = 30,
        ULT_DURATION = 12,
        RAVEN_FLY_DURATION = 3,
        RAVEN_ATTACH_DURATION = 5,
        RAVEN_ANGLE_LIMIT_DEGREES_PER_SECOND = 300,
        RAVEN_SPEED = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE * 13,
        RAVEN_HIT_RANGE = 5,
        RAVEN_ULT_RANGE = 40,
        TOTAL_RAVEN_ULT_DAMAGE_PER_TICK_RATIO = 0.7,
        RESOURCE_ATTR_NAME = "RAVEN_ENERGY",
        MAX_ULT_ZONE_DISTANCE = 100
    }
}
