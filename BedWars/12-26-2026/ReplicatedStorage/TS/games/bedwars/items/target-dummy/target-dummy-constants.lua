-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local t1 = {
    1, 2
}
local v1 = 10 * BLOCK_SIZE
local v2 = 5 * BLOCK_SIZE
local v3 = 4 * BLOCK_SIZE
local v4 = if RunService:IsStudio() then 15 else 30
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.SPAWNING = 0
t2[0] = "SPAWNING"
self.IDLE = 1
t2[1] = "IDLE"
self.ROTATING = 2
t2[2] = "ROTATING"
self.AGGRO = 3
t2[3] = "AGGRO"

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.ALERT = "alert"
t5.alert = "ALERT"
self2.SOLO_ATTACK = "solo_attack"
t5.solo_attack = "SOLO_ATTACK"
self2.SPIN_ATTACK = "spin_attack"
t5.spin_attack = "SPIN_ATTACK"
self2.RANGED_ATTACK = "ranged_attack"
t5.ranged_attack = "RANGED_ATTACK"
self2.REMOVE_TARGET = "remove_target"
t5.remove_target = "REMOVE_TARGET"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 84
        return "TargetDummyConstants"
    end
})

self3.__index = self3

function self3.new(...) -- line: 89
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(_) -- line: 93
end

return {
    TARGET_DUMMY_DEFAULT_HITPOINTS = 500,
    TARGET_DUMMY_DIAMOND_HITPOINTS = 750,
    TARGET_DUMMY_EMERALD_HITPOINTS = 1000,
    TARGET_DUMMY_ENLIGHTENED_HITPOINTS = 1500,
    TARGET_DUMMY_INITIAL_IDLE_TIME = 1,
    TARGET_DUMMY_MAX_PLACED = 1,
    TARGET_DUMMY_SOLO_ATTACK_DAMAGE = 40,
    TARGET_DUMMY_SPIN_ATTACK_DAMAGE = 50,
    TARGET_DUMMY_RANGE_ATTACK_DAMAGE = 60,
    TARGET_DUMMY_ATTACK_COOLDOWN = 1,
    TARGET_DUMMY_SOLO_ATTACK_COOLDOWN = 1,
    TARGET_DUMMY_SPIN_ATTACK_COOLDOWN = 2,
    TARGET_DUMMY_RANGED_ATTACK_COOLDOWN = 6,
    TARGET_DUMMY_DAMAGE_DELAY = 0.5,
    TARGET_DUMMY_RANGED_DAMAGE_DELAY = 1.5,
    TARGET_DUMMY_IDLE_TIME_RANGE = t1,
    TARGET_DUMMY_MAXIMUM_RANGE = v1,
    TARGET_DUMMY_SOLO_ATTACK_RANGE = v2,
    TARGET_DUMMY_SPIN_ATTACK_RANGE = v3,
    TARGET_DUMMY_ALERT_COOLDOWN = v4,
    TargetDummyState = self,
    TargetDummyAction = self2,
    TargetDummyConstants = self3
}
