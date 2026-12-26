-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local SprintConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sprint", "sprint-constants").SprintConstants
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TRAVELING = "traveling"
t1.traveling = "TRAVELING"
self.SEARCHING = "searching"
t1.searching = "SEARCHING"
self.BLOCKED = "blocked"
t1.blocked = "BLOCKED"
self.RETREATING = "retreating"
t1.retreating = "RETREATING"
self.RECOVERING = "recovering"
t1.recovering = "RECOVERING"
self.WAITING = "waiting"
t1.waiting = "WAITING"
self.OVERCLOCKED = "overclocked"
t1.overclocked = "OVERCLOCKED"

return {
    GatherBotStatus = self,
    GatherBotBalance = {
        GATHER_BOT_BASIC_HITPOINTS = 150,
        GATHER_BOT_PRO_HITPOINTS = 200,
        GATHER_BOT_BASIC_WALK_SPEED = SprintConstants.RUN_SPEED,
        GATHER_BOT_PRO_WALK_SPEED = SprintConstants.RUN_SPEED,
        GATHER_BOT_CAREFUL_WALK_SPEED = SprintConstants.RUN_SPEED,
        GATHER_BOT_BRAKING_TIME = 0.1,
        GATHER_BOT_CAREFUL_BRAKING_TIME = 0.2,
        GATHER_BOT_JUMP_HEIGHT = 8,
        GATHER_BOT_MAX_CLIMB_BLOCKS = 2,
        GATHER_BOT_MAX_DROP_BLOCKS = 2,
        GATHER_BOT_MAX_GAP_BLOCKS = 1,
        GATHER_BOT_RADIUS = 10,
        GATHER_BOT_MAX_AMOUNT = 4,
        GATHER_BOT_DANGER_RADIUS = BLOCK_SIZE * 13.4,
        GATHER_BOT_AVOIDANCE_RADIUS = BLOCK_SIZE * 3,
        GATHER_BOT_AVOIDANCE_STOP_RADIUS = BLOCK_SIZE * 2,
        GATHER_BOT_ROUTE_ABORT_RANGE = BLOCK_SIZE * 10,
        GATHER_BOT_UPDATE_INTERVAL = 0.1,
        GATHER_BOT_REROUTE_COOLDOWN = 5,
        GATHER_BOT_SPEECH_COOLDOWN = 20,
        GATHER_BOT_REROUTE_TIMEOUT = 12,
        GATHER_BOT_ROAM_DISTANCE = 6,
        GATHER_BOT_MIN_ROAM_DISTANCE = 2,
        GATHER_BOT_GENERATOR_APPROACH_RANGE = 1,
        GATHER_BOT_CHEST_APPROACH_RANGE = 1,
        GATHER_BOT_PATHFINDING_TIMEOUT = 2,
        GATHER_BOT_STUCK_TIMEOUT = 3,
        GATHER_BOT_DROP_MULTIPLIER_PERCENT = 0.6,
        GATHER_BOT_OVERCLOCK_COOLDOWN = 20,
        GATHER_BOT_OVERCLOCK_RANGE = BLOCK_SIZE * 8.4,
        GATHER_BOT_DAMAGE_RATE = 0.5,
        GATHER_BOT_OVERCLOCK_DAMAGE = 4,
        GATHER_BOT_OVERCLOCK_DURATION = 5,
        GATHER_BOT_OVERCLOCK_MAX_ARCS = 6,
        GATHER_BOT_OVERCLOCK_WALK_SPEED_MULTIPLIER = 1.5
    }
}
