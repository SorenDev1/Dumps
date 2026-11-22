-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local t1 = {
    AnimationType.HALLOWEEN_ALTAR_JUMP,
    AnimationType.HANNAH_JUMP_DOWN,
    AnimationType.DAVEY_JUMP_DOWN,
    AnimationType.SMOKE_JUMP_DOWN,
    AnimationType.LARGE_FALL_1,
    AnimationType.LARGE_FALL_2,
    AnimationType.LARGE_FALL_3,
    AnimationType.STATUE,
    AnimationType.ASCEND,
    AnimationType.TRIUMPH_STATUE_1,
    AnimationType.TRIUMPH_STATUE_2,
    AnimationType.TRIUMPH_STATUE_3,
    AnimationType.TRIUMPH_STATUE_4,
    AnimationType.TRIUMPH_STATUE_1_FRAME,
    AnimationType.TRIUMPH_STATUE_2_FRAME,
    AnimationType.TRIUMPH_STATUE_3_FRAME,
    AnimationType.TRIUMPH_STATUE_4_FRAME,
    AnimationType.BLASTING_OFF_AGAIN_0,
    AnimationType.BLASTING_OFF_AGAIN_1,
    AnimationType.BLASTING_OFF_AGAIN_2,
    AnimationType.BLASTING_OFF_AGAIN_3,
    AnimationType.BLASTING_OFF_AGAIN_4,
    AnimationType.HEAVEN_ASCEND,
    AnimationType.SPIRIT_ASSASSIN_KILL_EFFECT_PLAYER,
    AnimationType.FLOAT_AWAY_HIT,
    AnimationType.FLOAT_AWAY_LOOP,
    AnimationType.HALLOWEEN_BOSS_SPAWN,
    AnimationType.HALLOWEEN_BOSS_SUMMON
}
local t2 = {}

local function v1(p1) -- line: 11
    -- upvalues: GameAnimationUtil (copy)
    return GameAnimationUtil:getAssetId(p1)
end

local v2 = table.create(#t1)

for v3, v4 in t1 do
    local _ = v3 - 1

    v2[v3] = GameAnimationUtil:getAssetId(v4)
end

for _, v5 in v2 do
    t2[v5] = true
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BlacklistedAnimationUtil"
    end
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 35
end

self.ANIMATION_ID_BLACKLIST = t2

return {
    BlacklistedAnimationUtil = self
}
