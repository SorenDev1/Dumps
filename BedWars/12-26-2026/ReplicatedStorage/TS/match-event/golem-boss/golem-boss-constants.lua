-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local t1 = {
    initialSpawnTime = 780,
    timeBetweenSpawns = 300
}
local t2 = {
    initialSpawnTime = 20,
    timeBetweenSpawns = 500
}
local t3 = {
    initialSpawnTime = 300,
    timeBetweenSpawns = 120
}
local t4 = {
    initialSpawnTime = 360,
    timeBetweenSpawns = 180
}
local t5 = {
    QueueType.BEDWARS_TO1,
    QueueType.BEDWARS_TO2,
    QueueType.BLITZ_RANKED_TO2,
    QueueType.BEDWARS_TO4,
    QueueType.BEDWARS_VOICE_CHAT,
    QueueType.BEDWARS_20v20,
    QueueType.BEDWARS_16v16,
    QueueType.BEDWARS_20v20_LB,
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
    QueueType.MINE_WARS,
    QueueType.OVERPOWERED
}
local v2 = Vector3.new(0, -3 * BLOCK_SIZE, 0)
local t6 = {
    2, 3
}
local v3 = 3 * BLOCK_SIZE
local v4 = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE)
local v5 = BLOCK_SIZE * 2
local t7 = {
    { 0, 45, -45, 90, -90, -135.1 }
}
local v6 = 6 * BLOCK_SIZE
local t8 = {
    { 67.55, -67.55, 0, -135.1 }
}
local v7 = 6 * BLOCK_SIZE
local t9 = {
    GameSound.TITAN_FOOTSTEP_1,
    GameSound.TITAN_FOOTSTEP_2,
    GameSound.TITAN_FOOTSTEP_3,
    GameSound.TITAN_FOOTSTEP_4
}
local t10 = {
    GameSound.TITAN_BLOCK_DISLODGE_1,
    GameSound.TITAN_BLOCK_DISLODGE_2,
    GameSound.TITAN_BLOCK_DISLODGE_3,
    GameSound.TITAN_BLOCK_DISLODGE_4
}
local t11 = {
    GameSound.TITAN_IDLE_1,
    GameSound.TITAN_IDLE_2,
    GameSound.TITAN_IDLE_3,
    GameSound.TITAN_IDLE_4
}
local t12 = {
    StatusEffectType.TITANS_BLESSING,
    StatusEffectType.SPIRIT_TITANS_BLESSING,
    StatusEffectType.VOID_TITANS_BLESSING
}
local v8 = 10 * BLOCK_SIZE
local t13 = {}
local self = setmetatable({}, {
    __index = t13
})

self.PATROL = 0
t13[0] = "PATROL"
self.SPAWNING = 1
t13[1] = "SPAWNING"
self.IDLE = 2
t13[2] = "IDLE"
self.ROTATING = 3
t13[3] = "ROTATING"

local t16 = {}
local self2 = setmetatable({}, {
    __index = t16
})

self2.PATROL_TURN = "patrol_turn"
t16.patrol_turn = "PATROL_TURN"
self2.FIST_SLAM = "fist_slam"
t16.fist_slam = "FIST_SLAM"
self2.HAMMER_SLAM = "hammer_slam"
t16.hammer_slam = "HAMMER_SLAM"
self2.PILLAR_SUMMON = "pillar_summon"
t16.pillar_summon = "PILLAR_SUMMON"
self2.VOID_PORTAL_ATTACK = "void_portal_attack"
t16.void_portal_attack = "VOID_PORTAL_ATTACK"
self2.SKORP_SUMMON = "skorp_summon"
t16.skorp_summon = "SKORP_SUMMON"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 233
        return "GolemBossConstants"
    end
})

self3.__index = self3

function self3.new(...) -- line: 238
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(_) -- line: 242
end

function self3.getBossSpawnConfig(_) -- line: 244
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), getQueueMeta (copy), QueueType (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local v13

    if RunService:IsClient() then
        local MatchController = KnitClient.Controllers.MatchController

        if MatchController then
            v13 = MatchController:getQueueType()
        end
    elseif RunService:IsServer() then
        local MatchService = KnitServer.Services.MatchService
        local v14

        if MatchService then
            v14 = MatchService:getMatchConfig()

            if v14 ~= nil then
                v14 = v14.queueType
            end

            v13 = v14
        end
    end

    if v13 and getQueueMeta(v13).hyperGenGamemode then
        return t3
    end

    if v13 == QueueType.MINE_WARS then
        return t4
    end

    local v15

    if v13 then
        local eventTimeOverrides = getQueueMeta(v13).eventTimeOverrides

        if eventTimeOverrides ~= nil then
            eventTimeOverrides = eventTimeOverrides.titan
        end

        v15 = eventTimeOverrides ~= nil
    else
        v15 = v13
    end

    if v15 then
        return getQueueMeta(v13).eventTimeOverrides.titan
    end

    if RunService:IsStudio() then
        return t2
    end

    return t1
end

local t22 = {
    VOID_GOLEM_FOOTSTEP_SOUNDS = {
        GameSound.VOID_TITAN_FOOTSTEP_1,
        GameSound.VOID_TITAN_FOOTSTEP_2,
        GameSound.VOID_TITAN_FOOTSTEP_3,
        GameSound.VOID_TITAN_FOOTSTEP_4
    },
    VOID_GOLEM_DISLODGE_SOUNDS = {
        GameSound.VOID_TITAN_BLOCK_DISLODGE_1,
        GameSound.VOID_TITAN_BLOCK_DISLODGE_2,
        GameSound.VOID_TITAN_BLOCK_DISLODGE_3,
        GameSound.VOID_TITAN_BLOCK_DISLODGE_4
    },
    VOID_GOLEM_IDLE_SOUNDS = {
        GameSound.VOID_TITAN_IDLE_1,
        GameSound.VOID_TITAN_IDLE_2,
        GameSound.VOID_TITAN_IDLE_3,
        GameSound.VOID_TITAN_IDLE_4
    },
    VOID_GOLEM_PORTAL_OPEN_SOUNDS = {
        GameSound.VOID_TITAN_PORTAL_OPEN_1,
        GameSound.VOID_TITAN_PORTAL_OPEN_2,
        GameSound.VOID_TITAN_PORTAL_OPEN_3,
        GameSound.VOID_TITAN_PORTAL_OPEN_4
    },
    VOID_GOLEM_PORTAL_ANIMATION_DELAY = 2,
    VOID_GOLEM_TIME_BETWEEN_PORTALS = 0.2
}
local t23 = {
    SPIRIT_GOLEM_FOOTSTEP_SOUNDS = {
        GameSound.SPIRIT_TITAN_FOOTSTEP_1,
        GameSound.SPIRIT_TITAN_FOOTSTEP_2,
        GameSound.SPIRIT_TITAN_FOOTSTEP_3,
        GameSound.SPIRIT_TITAN_FOOTSTEP_4
    },
    SPIRIT_GOLEM_DISLODGE_SOUNDS = {
        GameSound.SPIRIT_TITAN_BLOCK_DISLODGE_1,
        GameSound.SPIRIT_TITAN_BLOCK_DISLODGE_2,
        GameSound.SPIRIT_TITAN_BLOCK_DISLODGE_3,
        GameSound.SPIRIT_TITAN_BLOCK_DISLODGE_4
    },
    SPIRIT_GOLEM_IDLE_SOUNDS = {
        GameSound.SPIRIT_TITAN_IDLE_1,
        GameSound.SPIRIT_TITAN_IDLE_2,
        GameSound.SPIRIT_TITAN_IDLE_3,
        GameSound.SPIRIT_TITAN_IDLE_4
    }
}

return {
    VALID_BOSS_QUEUE_TYPES = t5,
    GOLEM_PLATFORM_SIZE_BLOCKS = 7,
    GROUND_Y_OFFSET = v2,
    GOLEM_HITPOINTS = 4300,
    GOLEM_INITIAL_IDLE_TIME = 1,
    GOLEM_IDLE_TIME_RANGE = t6,
    GOLEM_TURN_DURATION = 2,
    SHOCKWAVE_INTERVAL = 0.14,
    GOLEM_SLAM_WEIGHT = 55,
    GOLEM_SLAM_RADIUS = v3,
    GOLEM_BOSS_SLAM_RANGE = 4,
    GOLEM_SLAM_DURATION = 1.5,
    GOLEM_SLAM_HITBOX_SIZE = Vector3.new(11, 9, 11),
    GOLEM_SLAM_DAMAGE = 20,
    GOLEM_SLAM_KNOCKBACK = Vector3.new(100, 25, 100),
    GOLEM_SHOCKWAVE_HITBOX_SIZE = v4,
    GOLEM_SHOCKWAVE_DAMAGE = 15,
    GOLEM_SHOCKWAVE_KNOCKBACK = Vector3.new(25, 300, 25),
    GOLEM_HAMMER_WEIGHT = 35,
    GOLEM_HAMMER_DURATION = 1.25,
    GOLEM_BLOCK_BREAK_INTERVAL = 1,
    GOLEM_REPULSION_INTERVAL = 0.22,
    GOLEM_REPULSION_RANGE = v5,
    GOLEM_REPULSION_DAMAGE = 3,
    GOLEM_REPULSION_KNOCKBACK = Vector3.new(25, 25, 25),
    GOLEM_PILLAR_SUMMON_WEIGHT = 20,
    GOLEM_HAMMER_RAISE_DURATION = 2,
    GOLEM_PILLAR_DEPTH = 1,
    GOLEM_PILLAR_HEIGHT = 2,
    GOLEM_PILLAR_SCHEMATICS = t7,
    GOLEM_PILLAR_OFFSET_FROM_CENTER = v6,
    GOLEM_PILLAR_LAYER_SPAWN_DELAY = 0.075,
    GOLEM_PILLAR_DAMAGE = 12,
    GOLEM_PILLAR_KNOCKBACK = Vector3.new(25, 50, 25),
    GOLEM_PILLAR_HITBOX_SIZE = Vector3.new(12, 12, 12),
    GOLEM_PILLAR_BLOCK_TAG = "GolemPillarBlock",
    GOLEM_HEAL_TOTEM_SCHEMATICS = t8,
    GOLEM_HEAL_TOTEM_OFFSET_FROM_CENTER = v7,
    GOLEM_HEAL_TOTEM_SUMMON_DURATION = 2.25,
    GOLEM_HEAL_TOTEM_HEALTH = 500,
    GOLEM_HEAL_TOTEM_HEAL_PER_TICK = 50,
    GOLEM_HEAL_TOTEM_SPAWN_DELAY = 2,
    GOLEM_HEAL_TOTEM_SPAWN_HP_TRIGGER = 0.6,
    GOLEM_CLIENT_SOUND_DELAY = 0.4,
    BHAA_SUMMON = 20,
    GOLEM_FOOTSTEP_SOUNDS = t9,
    GOLEM_DISLODGE_SOUNDS = t10,
    GOLEM_IDLE_SOUNDS = t11,
    GOLEM_BUFF_TYPES = t12,
    TITAN_BLESSING_RECALL_REDUCTION = 50,
    SPIRIT_GOLEM_BLESSING_MAX_HEAL_PERCENT = 5,
    SPIRIT_GOLEM_BLESSING_TICK_RATE = 5,
    VOID_GOLEM_TRUE_DAMAGE_PERCENT = 5,
    TITAN_BLESSING_DAMAGE_PERCENT_INCREASE = 17.5,
    GOLEM_VARIANT_BLESSING_DAMAGE_PERCENT_INCREASE = 15,
    VOID_GOLEM_PORTALS_PER_ATTACK = 9,
    VOID_GOLEM_LASER_DELAY = 1,
    VOID_GOLEM_LASER_DURATION = 5,
    VOID_GOLEM_LASER_TICK_RATE = 0.25,
    VOID_GOLEM_LASER_DAMAGE = 6,
    GOLEM_DISLODGE_SOUND_CHANCE = 20,
    GOLEM_IDLE_SOUND_CHANCE = 25,
    GOLEM_SCREEN_SHAKE_THRESHOLD = v8,
    GOLEM_PROJECTILE_PENALTY = 0.25,
    GolemBossState = self,
    GolemBossAction = self2,
    getBossHitpoints = function(p3) -- line: 200
        -- upvalues: QueueType (copy), t5 (copy)
        if table.find(t5, p3) == nil then
            return 4300
        end

        local v16 = if p3 == QueueType.BEDWARS_TO1 then 2150 else 4300

        if p3 == QueueType.BEDWARS_TO2 then
            v16 = 3225
        end

        if p3 == QueueType.BEDWARS_TO4 then
            v16 = 4300
        end

        if p3 == QueueType.BEDWARS_20v20 then
            v16 = 12900
        end

        if p3 == QueueType.BEDWARS_20v20_LB then
            v16 = 12900
        end

        if p3 == QueueType.BEDWARS_LUCKY_BLOCK then
            v16 = 4300
        end

        if p3 == QueueType.BEDWARS_LUCKY_BLOCK_TO2 then
            v16 = 3225
        end

        return (math.round(v16))
    end,
    GolemBossConstants = self3,
    VoidGolemBossConstants = t22,
    SpiritGolemBossConstants = t23
}
