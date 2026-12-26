-- https://lua.expert

local splitByTargetCount
local t1 = {
    ATTACK_DAMAGE = 25,
    ATTACK_SPEED = 1,
    ATTACK_RANGE = 17.3,
    HORIZONTAL_KNOCKBACK = 0.3,
    VERTICAL_KNOCKBACK = 0,
    MAX_CHARGE_TIME = 1.5,
    MIN_CHARGE_TIME = 0.3,
    CHARGED_ATTACK_COOLDOWN = 0.7,
    CHARGED_WALK_SPEED_MULTIPLIER = 0.7,
    DAMAGE_AT_MAX_CHARGE = 100,
    MIN_DAMAGE = 25,
    MIN_DEVOUR_APPLIED = 1,
    BONUS_HORIZAONTAL_KNOCKBACK_AT_MAX_CHARGE = 1.2,
    BONUS_VERTICAL_KNOCKBACK_AT_MAX_CHARGE = 0.3,
    DAMAGE_SCALING_FUNCTION = function(p1, _) -- line: 35
        return (math.max(p1 * 100, 25))
    end,
    KNOCKBACK_SCALING_FUNCTION = function(p3) -- line: 39
        return {
            horizontal = 1.2 * p3,
            vertical = 0.3 * p3
        }
    end
}

t1.DEVOUR_STATUS_STACKS_SCALING_FUNCTION = function(p4, p5) -- line: 46
    -- upvalues: splitByTargetCount (ref)
    return splitByTargetCount(5 * p4, p5, 1)
end

function splitByTargetCount(p6, p7, p8) -- line: 51
    return (math.max(math.round(p6 / math.max(p7, 1)), p8))
end

return {
    HotdogBatBalance = t1
}
