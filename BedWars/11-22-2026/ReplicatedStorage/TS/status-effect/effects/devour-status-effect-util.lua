-- https://lua.expert

local t1 = {
    CONFIG = {
        devour = {
            duration = 1,
            maxSpeedMultiplier = 1.5,
            tickRate = 0.5,
            animationDuration = 0.8
        },
        tasty = {
            tickRate = 1
        }
    },
    STACK_PER_STACKS = 2,
    MAX_STACKS = 4,
    DEVOUR_STATUS_STACKS_SCALING_FUNCTION = function(p1) -- line: 21
        return (math.round((math.min(p1 / 2, 4))))
    end
}

t1.SHOULD_DEVOUR = function(p2) -- line: 25
    return p2 >= 8
end

return {
    DevourStatusEffectUtil = t1
}
