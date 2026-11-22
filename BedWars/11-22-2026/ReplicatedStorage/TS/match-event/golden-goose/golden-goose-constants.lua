-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local t1 = {
    initialSpawnTime = 330,
    timeBetweenSpawns = 360,
    numberOfSpawns = 2
}
local t2 = {
    initialSpawnTime = 10,
    timeBetweenSpawns = 15,
    numberOfSpawns = 2
}
local t3 = {}
local self = setmetatable({}, {
    __index = t3
})

self.FLIP_GROUND = "flip_ground"
t3.flip_ground = "FLIP_GROUND"
self.MISSILE_BARRAGE = "missile_barrage"
t3.missile_barrage = "MISSILE_BARRAGE"
self.PATROL_TURN = "patrol_turn"
t3.patrol_turn = "PATROL_TURN"
self.UNBURROW = "unburrow"
t3.unburrow = "UNBURROW"
self.BASIC_ATTACK = "basic_attack"
t3.basic_attack = "BASIC_ATTACK"

local t6 = {}
local self2 = setmetatable({}, {
    __index = t6
})

self2.PATROL = 0
t6[0] = "PATROL"
self2.SPAWNING = 1
t6[1] = "SPAWNING"
self2.IDLE = 2
t6[2] = "IDLE"
self2.ROTATING = 3
t6[3] = "ROTATING"
self2.UNDERGROUND = 4
t6[4] = "UNDERGROUND"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 55
        return "GoldenGooseConstants"
    end
})

self3.__index = self3

function self3.new(...) -- line: 60
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(_) -- line: 64
end

function self3.getBossSpawnConfig(_) -- line: 66
    -- upvalues: RunService (copy), t1 (copy), t2 (copy)
    if RunService:IsStudio() then
        return t2
    end

    return t1
end

function self3.getBossHealth(p3) -- line: 69
    -- upvalues: QueueMeta (copy)
    local v5 = p3:getQueueType()
    local v6 = if v5 then QueueMeta[v5].teams[1].maxPlayers else 4

    if v6 <= 1 then
        return 1250
    end

    if v6 <= 2 then
        return 1850
    end

    if v6 >= 10 then
        return 5000
    end

    return 2500
end

function self3.getQueueType(_) -- line: 83
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v7

    if RunService:IsClient() then
        local MatchController = KnitClient.Controllers.MatchController

        if MatchController then
            return (MatchController:getQueueType())
        end

        v7 = nil
    elseif RunService:IsServer() then
        local MatchService = KnitServer.Services.MatchService
        local v8

        if MatchService then
            v8 = MatchService:getMatchConfig()

            if v8 ~= nil then
                v8 = v8.queueType
            end

            v7 = v8
        end
    end

    return v7
end

self3.GOLDEN_GOOSE_LIFETIME_SEC = 180
self3.SECONDS_PER_BUFF_STACK = 30
self3.GOOSE_STEAL_BUFF_DURATION_SEC = 3
self3.ACTION_DIG_WEIGHT = 20
self3.ACTION_DIG_COOLDOWN_SEC = 8
self3.ACTION_BARRAGE_WEIGHT = 20
self3.ACTION_BARRAGE_COOLDOWN_SEC = 5
self3.ACTION_BARRAGE_LAUNCH_TIMES = {
    1.0833333333333333, 1.3166666666666667, 1.6, 1.95, 2.216666666666667
}
self3.BURROW_DURATION_MULTI_TEAM = 30
self3.BURROW_DURATION_SINGLE_TEAM = 5
self3.BURROW_HEALTH_THRESHOLD = 0.35
self3.UNBURROW_DURATION_SEC = 2
self3.MISSILE_FLIGHT_TIME_SEC = 1
self3.ACTION_BASIC_ATTACK_WEIGHT = 60
self3.INITIAL_IDLE_TIME = 1
self3.IDLE_TIME_RANGE = {
    1, 1.5
}
self3.FLIP_GROUND_DURATION_SEC = 1.6333333333333333

return {
    GooseBossAction = self,
    GooseBossState = self2,
    GoldenGooseConstants = self3
}
