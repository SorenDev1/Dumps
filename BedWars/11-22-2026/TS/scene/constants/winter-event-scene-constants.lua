-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FROZEN = 0
t1[0] = "FROZEN"
self.IDLE = 1
t1[1] = "IDLE"
self.MOVING = 2
t1[2] = "MOVING"
self.SPIN = 3
t1[3] = "SPIN"
self.DEAD = 4
t1[4] = "DEAD"
self.DASH_ATTACK = 5
t1[5] = "DASH_ATTACK"
self.SUMMON_ICICLES = 6
t1[6] = "SUMMON_ICICLES"
self.SUMMON_SLAM = 7
t1[7] = "SUMMON_SLAM"
self.AXE_THROW = 8
t1[8] = "AXE_THROW"
self.CHARGE = 9
t1[9] = "CHARGE"
self.AXE_SPIN = 10
t1[10] = "AXE_SPIN"
self.SUMMON_PENGUIN = 11
t1[11] = "SUMMON_PENGUIN"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.MOVE = 0
t4[0] = "MOVE"
self2.DROP_ICICLES = 1
t4[1] = "DROP_ICICLES"
self2.CREATE_FROST = 2
t4[2] = "CREATE_FROST"
self2.CREATE_SPIKES = 3
t4[3] = "CREATE_SPIKES"
self2.PULL_TO_CENTER = 4
t4[4] = "PULL_TO_CENTER"
self2.THROW_AXE = 5
t4[5] = "THROW_AXE"

return {
    WINTER_BOSS_TAG = "WinterBoss",
    BossState = self,
    BossAction = self2
}
