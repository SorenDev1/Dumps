-- https://lua.expert

local MathExtras = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local t1 = {
    MAX_SCALE = 7.5,
    BLOCKS_TO_REACH_MAX_SCALE = 10000,
    SPEED = 34,
    MIN_DESTROY_RADIUS = 12,
    MAX_DESTROY_RADIUS = 30,
    BLOCK_COUNT_ATTRIBUTE = "SnowballRiderWinEffect_BlockCount",
    ABILITY_PROJECTILE_TYPE = "mega_frozen_snowball"
}

function t1.getScale(p1, p2) -- line: 22
    -- upvalues: MathExtras (copy), t1 (copy)
    local v2 = math.clamp(p2 / t1.BLOCKS_TO_REACH_MAX_SCALE, 0, 1)

    return (MathExtras:lerp(p1, t1.MAX_SCALE, v2))
end

return {
    SnowballWinEffectUtil = t1
}
