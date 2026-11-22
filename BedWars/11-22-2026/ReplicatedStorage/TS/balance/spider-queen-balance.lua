-- https://lua.expert

local BLOCK_SIZE = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local t1 = {
    MAX_SPIDERLINGS = 4,
    WEB_BLOCK_LIFETIME = 35,
    WEB_BLOCK_FADE_DURATION = 5,
    WEB_BRIDGE_MAX_RANGE = BLOCK_SIZE * 17,
    SPIDERLING_MAX_SPAWN_RANGE = BLOCK_SIZE * 17,
    SPIDER_WEB_SLOW_DURATION = 5,
    SPIDER_WEB_SLOW_PER_STACK = 0.15,
    SPIDER_WEB_SLOW_MAX_STACKS = 3,
    SPIDERLING_LIFETIME = 8,
    SPIDERLING_BASE_HEALTH = 30,
    SPIDERLING_BASE_DAMAGE = 4,
    SPIDERLING_MAX_HEALTH = 80,
    SPIDERLING_MAX_DAMAGE = 15,
    SPIDERLING_ATTACK_RANGE = BLOCK_SIZE * 3,
    SPIDERLING_ATTACK_ARMOR_MULTIPLIER = 0.6,
    scaleSpiderlingHealth = function(p1) -- line: 37
        return (math.min(80, 30 + p1 * 2))
    end
}

t1.scaleSpiderlingDamage = function(p2) -- line: 41
    return (math.min(15, 4 + p2 * 0.5))
end

return {
    SpiderQueenBalance = t1
}
