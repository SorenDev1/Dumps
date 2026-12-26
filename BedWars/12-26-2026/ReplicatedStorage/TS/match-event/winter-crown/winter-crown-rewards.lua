-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WinterCrownRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownRewards
local WinterCrownClaimSource = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WinterCrownClaimSource

local function makeEmptyWinterCrownMatchStats() -- line: 5
    return {
        claims = 0,
        crownsTaken = 0,
        reignSeconds = 0,
        activeReignSeconds = 0,
        dethroneHelps = 0,
        kingsDethroned = 0,
        shatters = 0,
        ringSeconds = 0,
        kingHits = 0,
        finalKing = false
    }
end

local function isRewardableCrownClaim(p1) -- line: 20
    -- upvalues: WinterCrownClaimSource (copy)
    if p1.source == WinterCrownClaimSource.ICE then
        return true
    end

    if p1.fromDrop then
        return false
    end

    if p1.previousKingTeamId == nil then
        return p1.source == WinterCrownClaimSource.CENTER
    end

    return p1.previousKingTeamId ~= p1.teamId
end

local function getCrownRewardBreakdown(p2, p3) -- line: 32
    -- upvalues: WinterCrownRewards (copy)
    local t1 = {
        crownTaken = 0,
        activeReign = 0,
        dethroneHelp = 0,
        total = 0
    }

    if not p2 or p3.customMatch or p3.afk then
        return t1
    end

    local v1 = WinterCrownRewards.MATCH_UNIT_CAP
    local v4 = math.max(0, (math.min(math.min(p2.crownsTaken, 1) * WinterCrownRewards.CROWN_TAKEN_UNITS, v1)))

    v1 -= v4
    t1.crownTaken = v4

    local v8 = math.max(0, (math.min(math.floor(p2.activeReignSeconds / WinterCrownRewards.ACTIVE_REIGN_SECONDS_PER_UNIT), v1)))

    v1 -= v8
    t1.activeReign = v8

    local v11 = math.max(0, (math.min(p2.dethroneHelps * WinterCrownRewards.DETHRONE_HELP_UNITS, v1)))

    v1 -= v11
    t1.dethroneHelp = v11
    t1.total = t1.crownTaken + t1.activeReign + t1.dethroneHelp

    return t1
end

local function getCrownRewardUnits(p4, p5) -- line: 55
    -- upvalues: getCrownRewardBreakdown (copy)
    return getCrownRewardBreakdown(p4, p5).total
end

local function getCrownMissionProgress(p6) -- line: 58
    if not p6 then
        return {}
    end

    local t7 = {
        {
            event = {
                type = "WinterCrownClaim"
            },
            amount = math.min(p6.crownsTaken, 1)
        },
        {
            event = {
                type = "WinterCrownActiveReign"
            },
            amount = math.floor(p6.activeReignSeconds)
        },
        {
            event = {
                type = "WinterCrownDethroneHelp"
            },
            amount = p6.dethroneHelps
        },
        {
            event = {
                type = "WinterCrownShatter"
            },
            amount = p6.shatters
        },
        {
            event = {
                type = "WinterCrownRingTime"
            },
            amount = math.floor(p6.ringSeconds)
        },
        {
            event = {
                type = "WinterCrownKingHit"
            },
            amount = p6.kingHits
        }
    }

    local function v12(p7) -- line: 93
        return p7.amount > 0
    end

    local t8 = {}
    local n1 = 0

    for v13, v14 in t7 do
        local _ = v13 - 1

        if v14.amount > 0 == true then
            n1 += 1
            t8[n1] = v14
        end
    end

    return t8
end

return {
    makeEmptyWinterCrownMatchStats = makeEmptyWinterCrownMatchStats,
    isRewardableCrownClaim = isRewardableCrownClaim,
    getCrownRewardBreakdown = getCrownRewardBreakdown,
    getCrownRewardUnits = getCrownRewardUnits,
    getCrownMissionProgress = getCrownMissionProgress
}
