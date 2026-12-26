-- https://lua.expert

local MatchLevel = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "match-level", "match-level").MatchLevel
local t1 = {
    REDUCTION_PER_LEVEL_ABOVE = { 0, 0.16, 0.32, 0.48, 0.6 },
    INCREASE_PER_LEVEL_BELOW = 0.2
}
local t2 = {
    [MatchLevel.ZERO] = {
        forgePointsAwarded = 0,
        experienceRequired = 0,
        experienceAwardedForKill = 105,
        experienceAwardedForAssist = 70
    },
    [MatchLevel.ONE] = {
        forgePointsAwarded = 2,
        experienceRequired = 100,
        experienceAwardedForKill = 215,
        experienceAwardedForAssist = 105
    },
    [MatchLevel.TWO] = {
        forgePointsAwarded = 3,
        experienceRequired = 200,
        experienceAwardedForKill = 262.2,
        experienceAwardedForAssist = 174.79999999999998
    },
    [MatchLevel.THREE] = {
        forgePointsAwarded = 3,
        experienceRequired = 300,
        experienceAwardedForKill = 331.2,
        experienceAwardedForAssist = 285.2
    },
    [MatchLevel.FOUR] = {
        forgePointsAwarded = 4,
        experienceRequired = 400,
        experienceAwardedForKill = 365.40000000000003,
        experienceAwardedForAssist = 361.2
    },
    [MatchLevel.FIVE] = {
        forgePointsAwarded = 4,
        experienceRequired = 500,
        experienceAwardedForKill = 387.59999999999997,
        experienceAwardedForAssist = 418
    },
    [MatchLevel.SIX] = {
        forgePointsAwarded = 5,
        experienceRequired = 600,
        experienceAwardedForKill = 397.8,
        experienceAwardedForAssist = 455.59999999999997
    },
    [MatchLevel.SEVEN] = {
        forgePointsAwarded = 5,
        experienceRequired = 700,
        experienceAwardedForKill = 523.6,
        experienceAwardedForAssist = 605.1999999999999
    },
    [MatchLevel.EIGHT] = {
        forgePointsAwarded = 6,
        experienceRequired = 800,
        experienceAwardedForKill = 588,
        experienceAwardedForAssist = 615
    },
    [MatchLevel.NINE] = {
        forgePointsAwarded = 6,
        experienceRequired = 900,
        experienceAwardedForKill = 729,
        experienceAwardedForAssist = 772.5
    },
    [MatchLevel.TEN] = {
        forgePointsAwarded = 8,
        experienceRequired = 1000,
        experienceAwardedForKill = 885,
        experienceAwardedForAssist = 885
    }
}

return {
    MatchExperienceFactors = t1,
    MatchLevelMeta = t2,
    getMatchLevelMeta = function(p1) -- line: 85
        -- upvalues: t2 (copy)
        return t2[p1]
    end
}
