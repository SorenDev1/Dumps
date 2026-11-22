-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaStageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaStageType
local t1 = {
    STUDIO_AUGMENT_OVERRIDE = {
        PvPArenaAugmentType.SHOPPING_SPREE,
        PvPArenaAugmentType.EVELYNN,
        PvPArenaAugmentType.HEALTH_REGEN
    },
    STUDIO_FLAG_AUGMENT_EVERY_ROUND = true,
    GRACE_PERIOD_TIME = 5,
    FIRST_INTERMISSION_TIME = 10,
    PRODUCTION_INTERMISSION_ROUND_TIME = 15,
    PRODUCTION_INTERMISSION_ROUND_TIME_WITH_AUGMENT = 30,
    PRODUCTION_AUGMENT_SELECTION_TIME = 25,
    PRODUCTION_MATCH_ROUND_TIME = 50,
    STUDIO_INTERMISSION_ROUND_TIME = 10,
    STUDIO_INTERMISSION_ROUND_WITH_AUGMENT = 15,
    STUDIO_AUGMENT_SELECTION_TIME = 10,
    STUDIO_MATCH_ROUND_TIME = 60,
    ROUND_END_DELAY = 6,
    ROUNDS_PER_RESOURCES = 1,
    ROUND_TEAM_DAMAGE_INCREMENT = 5,
    ROUND_TEAM_HEAL_AMOUNT = 10,
    DAMAGE_MULTIPLIER = 0.5,
    HEALING_MULTIPLIER = 0.5,
    GOLD_PER_KILL = 500,
    GOLD_PER_ROUND_END = 1000,
    GOLD_STARTING_AMOUNT = 1000
}
local SWORD_ICON = BedwarsImageId.SWORD_ICON

t1.MATCH_ICON = SWORD_ICON

local PVP_ARENA_AUGMENT_ICON = BedwarsImageId.PVP_ARENA_AUGMENT_ICON

t1.AUGMENT_ICON = PVP_ARENA_AUGMENT_ICON

local PVP_ARENA_INTERMISSION_ICON = BedwarsImageId.PVP_ARENA_INTERMISSION_ICON

t1.INTERMISSION_ICON = PVP_ARENA_INTERMISSION_ICON

function t1.getIconType(p1) -- line: 60
    -- upvalues: PvPArenaStageType (copy), SWORD_ICON (copy), PVP_ARENA_AUGMENT_ICON (copy), PVP_ARENA_INTERMISSION_ICON (copy)
    if p1 == PvPArenaStageType.NONE then
        return ""
    end

    if p1 == PvPArenaStageType.MATCH then
        return SWORD_ICON
    end

    if p1 == PvPArenaStageType.INTERMISSON then
        return PVP_ARENA_INTERMISSION_ICON
    end

    if p1 == PvPArenaStageType.INTERMISSION_AUGMENT_SELECTION then
        return PVP_ARENA_AUGMENT_ICON
    end
end

function t1.getStageType(p2) -- line: 77
    -- upvalues: PvPArenaStageType (copy)
    if p2 <= 0 then
        return PvPArenaStageType.NONE
    end

    if (p2 - 3) % 4 == 0 then
        return PvPArenaStageType.INTERMISSION_AUGMENT_SELECTION
    end

    if p2 % 2 == 0 then
        return PvPArenaStageType.MATCH
    end

    if p2 % 2 == 1 then
        return PvPArenaStageType.INTERMISSON
    end

    return PvPArenaStageType.NONE
end

function t1.isIntermissionStage(p3) -- line: 91
    -- upvalues: PvPArenaStageType (copy), t1 (copy)
    local t2 = {
        PvPArenaStageType.INTERMISSON,
        PvPArenaStageType.INTERMISSION_AUGMENT_SELECTION
    }
    local v1 = t1.getStageType(p3)

    return table.find(t2, v1) ~= nil
end

function t1.getIntermissionRoundTime(p4) -- line: 97
    -- upvalues: RunService (copy)
    if p4 then
        if RunService:IsStudio() then
            return 15
        end

        return 30
    end

    if RunService:IsStudio() then
        return 10
    end

    return 15
end

function t1.getAugmentSelectionTime() -- line: 105
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return 10
    end

    return 25
end

function t1.getMatchRoundTime() -- line: 109
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return 60
    end

    return 50
end

function t1.isAugmentRound(p5) -- line: 113
    -- upvalues: RunService (copy), t1 (copy)
    local v2 = RunService:IsStudio() and t1.STUDIO_FLAG_AUGMENT_EVERY_ROUND

    return not ((p5 == 0 or p5 % 2 == 0) and not v2)
end

function t1.isRewardRound(p6) -- line: 119
    if p6 % 4 == 0 then
        return p6 ~= 0
    end

    return false
end

function t1.getTeamDamage(p7) -- line: 123
    -- upvalues: t1 (copy)
    return (math.floor((p7 - 1) / 2) + 1) * t1.ROUND_TEAM_DAMAGE_INCREMENT + 5
end

local t3 = {}
local self = setmetatable({}, {
    __index = t3
})

self.TEAM_A = 0
t3[0] = "TEAM_A"
self.TEAM_B = 1
t3[1] = "TEAM_B"

local t6 = {}
local self2 = setmetatable({}, {
    __index = t6
})

self2.TOP_RIGHT = 1
t6[1] = "TOP_RIGHT"
self2.BOTTOM_RIGHT = 2
t6[2] = "BOTTOM_RIGHT"
self2.TOP_LEFT = 3
t6[3] = "TOP_LEFT"
self2.BOTTOM_LEFT = 4
t6[4] = "BOTTOM_LEFT"

return {
    PvPArenaConfig = t1,
    ArenaTeam = self,
    ArenaSide = self2
}
