-- https://lua.expert

local MathUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local t1 = {
    MAX_MOMENTUM = 100,
    BASE_SPEED = 18,
    MAX_SPEED = 27,
    MOMENTUM_TICK_RATE_SECONDS = 0.1,
    MEDIUM_SKATE_THRESHOLD = 25,
    FAST_SKATE_THRESHOLD = 65,
    INITIAL_MOMENTUM_DROP = -1,
    MOMENTUM_DROP_MULTIPLIER_ON_TICK = 1.05,
    ON_ICE_MOMENTUM_MULTIPLIER = 2.5,
    JUMPING_MOMENTUM_COST = 5,
    MAX_DAMAGE_MOMENTUM_COST = 20,
    PROJECTILE_DAMAGE_MOMENTUM_MULTIPLIER = 2,
    DAMAGE_SCALING_FACTOR = 0.4,
    MOVEMENT_SPEED_MIN = 10,
    HIGH_SPEED_THRESHOLD = 95,
    DODGE_THRESHOLD = 70,
    DODGE_BUFFER_TIME = 0.5,
    DODGE_COOLDOWN_SECONDS = 12,
    FROZEN_BLOCK_DURATION_SECONDS = 5,
    FREEZE_COOLDOWN_SECONDS = 14,
    FROZEN_BLOCK_INTERVAL_SECONDS = 6,
    MOMENTUM_REPORT_DELTA = 10,
    sanitizeMomentum = function(p1) -- sanitizeMomentum | line: 61
        -- upvalues: MathUtil (copy)
        if type(p1) == "table" then
            local momentumValue = p1.momentumValue

            if MathUtil.isFiniteNumber(momentumValue) then
                return (math.clamp(momentumValue, 0, 100))
            end
        end

        return nil
    end
}

function t1.getFovMultiplier(p2) -- line: 78
    if p2 < 25 then
        return 1
    end

    if p2 < 65 then
        return 1.05
    end

    return 1.1
end

function t1.getMomentumDeltaForElapsedTime(p3) -- line: 91
    if p3 >= 10 then
        return 5
    end

    local v2 = math.exp(-(13 * p3 / 10 - 3))
    local v3 = v2 + 1
    local v4 = v2 + 2

    return 10 / v3 * (1 - 1 / v4)
end

function t1.getMomentumSpeed(p4) -- line: 109
    -- upvalues: t1 (copy)
    return 18 * (1 + p4 / t1.MAX_MOMENTUM * 0.5)
end

return {
    GlacialSkaterBalance = t1
}
