-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local t1 = {
    180, 480, 720
}
local t2 = {
    5, 60
}
local t3 = {
    60, 180, 360, 600, 900
}
local t4 = {
    QueueType.BEDWARS_TO1,
    QueueType.BEDWARS_TO2,
    QueueType.BLITZ_RANKED_TO2,
    QueueType.BEDWARS_TO4,
    QueueType.BEDWARS_VOICE_CHAT,
    QueueType.BEDWARS_20v20,
    QueueType.BEDWARS_20v20_LB,
    QueueType.BEDWARS_16v16,
    QueueType.BEDWARS_LUCKY_BLOCK,
    QueueType.BEDWARS_LUCKY_BLOCK_TO2,
    QueueType.BEDWARS_5v5,
    QueueType.HYPER_GEN_TO4,
    QueueType.BEDWARS_NB4,
    QueueType.BEDWARS_MEGA,
    RankUtil.activeRankMeta.queueType,
    QueueType.COMBINED_KIT_TO4,
    QueueType.ALL_RANDOM_KIT_TO4,
    QueueType.CUSTOM_KIT,
    QueueType.OVERPOWERED
}
local t5 = {
    1, 3
}
local v1 = 5 * BLOCK_SIZE
local v2 = 3 * BLOCK_SIZE
local t6 = {}
local self = setmetatable({}, {
    __index = t6
})

self.SPAWNING = 0
t6[0] = "SPAWNING"
self.IDLE = 1
t6[1] = "IDLE"
self.WANDER = 2
t6[2] = "WANDER"
self.AGGRO = 3
t6[3] = "AGGRO"

local t9 = {}
local self2 = setmetatable({}, {
    __index = t9
})

self2.MOVE = "move"
t9.move = "MOVE"
self2.FOLLOW_ATTACK = "follow_attack"
t9.follow_attack = "FOLLOW_ATTACK"
self2.ATTACK = "attack"
t9.attack = "ATTACK"
self2.REMOVE_TARGET = "remove_target"
t9.remove_target = "REMOVE_TARGET"

return {
    GUARDIAN_HITPOINTS = 450,
    GUARDIAN_MOVE_SPEED = 9,
    GUARDIAN_ATTACK_MOVE_SPEED = 12,
    DIAMONDS_PER_KILL = 3,
    GUARDIAN_WANDER_RADIUS = 14,
    GUARDIAN_ATTACK_COOLDOWN = 2,
    GUARDIAN_TURN_RATE = 0.15,
    GUARDIAN_ATTACK_DAMAGE = 8,
    GUARDIAN_DAMAGE_DELAY = 0.5,
    GUARDIAN_LATENCY_COMPENSATION = 0.001,
    GUARDIAN_TURN_DURATION = 0.25,
    GUARDIAN_SERVER_MOVE_RATE = 10,
    VALID_MOB_QUEUE_TYPES = t4,
    GUARDIAN_IDLE_TIME_RANGE = t5,
    GUARDIAN_AGGRO_RADIUS = v1,
    GUARDIAN_ATTACK_RANGE = v2,
    DiamondGuardianState = self,
    DiamondGuardianAction = self2,
    getDiamondGuardianSpawnTimes = function() -- line: 90
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), getQueueMeta (copy), t1 (copy), t2 (copy), t3 (copy)
        local v5

        if RunService:IsClient() then
            local MatchController = KnitClient.Controllers.MatchController

            if MatchController then
                v5 = MatchController:getQueueType()
            end
        elseif RunService:IsServer() then
            local MatchService = KnitServer.Services.MatchService
            local v6

            if MatchService then
                v6 = MatchService:getMatchConfig()

                if v6 ~= nil then
                    v6 = v6.queueType
                end

                v5 = v6
            end
        end

        if v5 and getQueueMeta(v5).hyperGenGamemode then
            return t3
        end

        local v7

        if v5 then
            local eventTimeOverrides = getQueueMeta(v5).eventTimeOverrides

            if eventTimeOverrides ~= nil then
                eventTimeOverrides = eventTimeOverrides.diamondGuardians
            end

            v7 = eventTimeOverrides ~= nil
        else
            v7 = v5
        end

        if v7 then
            return getQueueMeta(v5).eventTimeOverrides.diamondGuardians
        end

        if RunService:IsStudio() then
            return t2
        end

        return t1
    end
}
