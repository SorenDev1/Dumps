-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BedWarsScythes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedWarsScythes
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SWING = 0
t1[0] = "SWING"
self.SLASH = 1
t1[1] = "SLASH"
self.PULL = 2
t1[2] = "PULL"
self.SPIN = 3
t1[3] = "SPIN"

local t4 = {
    self.SWING,
    self.SLASH,
    self.PULL
}
local t5 = {
    [self.SWING] = {
        fpAnimation = AnimationType.SCYTHE_SLASH_1_FP,
        animation = AnimationType.SCYTHE_SLASH_1,
        sound = { GameSound.SCYTHE_SWING_1 }
    },
    [self.SLASH] = {
        fpAnimation = AnimationType.SCYTHE_SLASH_2_FP,
        animation = AnimationType.SCYTHE_SLASH_2,
        sound = { GameSound.SCYTHE_SWING_2 }
    },
    [self.PULL] = {
        fpAnimation = AnimationType.SCYTHE_PULL_1_FP,
        animation = AnimationType.SCYTHE_PULL_1,
        sound = {
            GameSound.SCYTHE_PULL_2,
            GameSound.SCYTHE_PULL_1
        }
    },
    [self.SPIN] = {
        fpAnimation = AnimationType.SCYTHE_SPIN_FP,
        animation = AnimationType.SCYTHE_SPIN,
        sound = {
            GameSound.SCYTHE_SPIN_1,
            GameSound.SCYTHE_SPIN_1,
            GameSound.SCYTHE_SPIN_3
        }
    }
}
local t6 = {
    SCYTHE_SPIN_RANGE = 15,
    SCYTHE_SPIN_DAMAGE = 15,
    SCYTHE_SLASH_DAMAGE = 15
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 57
        return "ScytheUtil"
    end
})

self2.__index = self2

function self2.new(...) -- line: 62
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 66
end

function self2.isScythe(_, p3) -- line: 68
    -- upvalues: BedWarsScythes (copy)
    if p3 then
        return table.find(BedWarsScythes, p3) ~= nil
    end

    return false
end

function self2.getAnimation(_, p5) -- line: 75
    -- upvalues: t4 (copy), t5 (copy)
    return t5[t4[(if p5 < 0 or #t4 <= p5 then 0 else p5) + 1]]
end

function self2.getScytheAttackSequence(_) -- line: 82
    -- upvalues: t4 (copy)
    return t4
end

function self2.getAttack(_, p8) -- line: 85
    -- upvalues: t4 (copy)
    if #t4 <= p8 or p8 < 0 then
        return t4[1]
    end

    return t4[p8 + 1]
end

return {
    SCYTHE_ATTACKS = self,
    SCYTHE_ATTACK_SEQUENCE = t4,
    SCYTHE_ATTACK_TABLE = t5,
    SCYTHE_BALANCE = t6,
    ScytheUtil = self2
}
