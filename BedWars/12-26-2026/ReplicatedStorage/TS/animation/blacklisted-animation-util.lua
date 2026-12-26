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

local function v1(p1) -- line: 10
    -- upvalues: GameAnimationUtil (copy)
    return GameAnimationUtil:getAssetId(p1)
end

local v3 = table.create(#t1)

for v4, v5 in t1 do
    local _ = v4 - 1

    v3[v4] = GameAnimationUtil:getAssetId(v5)
end

local t2 = {}

local function v6(p2) -- line: 21
    return (string.gsub(p2, "%D", ""))
end

local v8 = table.create(#v3)

for v9, v10 in v3 do
    local _ = v9 - 1

    v8[v9] = string.gsub(v10, "%D", "")
end

for _, v11 in v8 do
    t2[v11] = true
end

local t3 = {}

for _, v12 in v3 do
    t3[v12] = true
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "BlacklistedAnimationUtil"
    end
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 50
end

function self.isBlacklisted(_, p5) -- line: 52
    -- upvalues: t2 (copy)
    return t2[string.gsub(p5, "%D", "")] ~= nil
end

self.ANIMATION_ID_BLACKLIST = t3

return {
    BlacklistedAnimationUtil = self
}
