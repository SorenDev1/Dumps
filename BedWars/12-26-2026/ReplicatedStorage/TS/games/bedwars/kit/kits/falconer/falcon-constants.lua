-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SPAWNING = 0
t1[0] = "SPAWNING"
self.RECALLED = 1
t1[1] = "RECALLED"
self.SCOUTING = 2
t1[2] = "SCOUTING"
self.AGGRO = 3
t1[3] = "AGGRO"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.T1 = 0
t4[0] = "T1"
self2.T2 = 1
t4[1] = "T2"
self2.T3 = 2
t4[2] = "T3"
self2.T4 = 3
t4[3] = "T4"

local t7 = {}
local t8 = {
    __index = {}
}

return {
    FALCON_STATE_ATTRIBUTE = "FalconState",
    BIRD_HITPOINTS = 100,
    STRIKE_ZONE_RADIUS = 60,
    RECALL_SPEED = 80,
    SCOUTING_SPEED = 45,
    AGGRO_SPEED = 60,
    ATTACK_INTERVAL = 3,
    ATTACK_RANGE = 8,
    ATTACK_DAMAGE = 14,
    SCOUTING_HEIGHT = 60,
    SCOUTING_RADIUS = 60,
    MIN_DISTANCE_TO_TELEPORT = 50,
    MIN_MOVE_DISTANCE_TO_TARGET = 3,
    MIN_Y = -100,
    SEND_BIRD_COOLDOWN = 5,
    SEND_BIRD_RANGE = 300,
    SEND_BIRD_MIN_HEALTH = 100,
    FORCE_RECALL_DISTANCE = 250,
    MAX_STRIKE_ZONE_DISTANCE = 165.1471862576143,
    BIRD_POSITION_SYNC_INTERVAL = 3,
    FalconState = self,
    FalconTier = self2,
    FalconMeta = {
        [self2.T1] = {
            hitPoints = 100,
            attackDamage = 14
        },
        [self2.T2] = {
            hitPoints = 140,
            attackDamage = 16
        },
        [self2.T3] = {
            hitPoints = 180,
            attackDamage = 18
        },
        [self2.T4] = {
            hitPoints = 220,
            attackDamage = 20
        }
    },
    FalconAction = setmetatable(t7, t8)
}
