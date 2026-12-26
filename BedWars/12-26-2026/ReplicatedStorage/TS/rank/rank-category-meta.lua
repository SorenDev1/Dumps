-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local EmmLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").EmmLeaderboard
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local t1 = {
    [RankCategory.RANKED_S18] = {
        queueType = QueueType.BEDWARS_RANKED_S18,
        leaderboard = EmmLeaderboard.RankPoints_S18
    },
    [RankCategory.RANKED_S17] = {
        queueType = QueueType.BEDWARS_RANKED_S17,
        leaderboard = EmmLeaderboard.RankPoints_S17
    },
    [RankCategory.RANKED_S16] = {
        queueType = QueueType.BEDWARS_RANKED_S16,
        leaderboard = EmmLeaderboard.RankPoints_S16
    },
    [RankCategory.RANKED_S15] = {
        queueType = QueueType.BEDWARS_RANKED_S15,
        leaderboard = EmmLeaderboard.RankPoints_S15
    },
    [RankCategory.RANKED_S14] = {
        queueType = QueueType.BEDWARS_RANKED_S14,
        leaderboard = EmmLeaderboard.RankPoints_S14
    },
    [RankCategory.RANKED_S13] = {
        queueType = QueueType.BEDWARS_RANKED_S13,
        leaderboard = EmmLeaderboard.RankPoints_S13
    },
    [RankCategory.RANKED_S12] = {
        queueType = QueueType.BEDWARS_RANKED_S12,
        leaderboard = EmmLeaderboard.RankPoints_S12
    },
    [RankCategory.RANKED_S11] = {
        queueType = QueueType.BEDWARS_RANKED_S11,
        leaderboard = EmmLeaderboard.RankPoints_S11
    },
    [RankCategory.RANKED_S10] = {
        queueType = QueueType.BEDWARS_RANKED_S10,
        leaderboard = EmmLeaderboard.RankPoints_S10
    },
    [RankCategory.RANKED_S9] = {
        queueType = QueueType.BEDWARS_RANKED_S9,
        leaderboard = EmmLeaderboard.RankPoints_S9
    },
    [RankCategory.RANKED_S8] = {
        queueType = QueueType.BEDWARS_RANKED_S8,
        leaderboard = EmmLeaderboard.RankPoints_S8
    },
    [RankCategory.RANKED_S7] = {
        queueType = QueueType.BEDWARS_RANKED_S7,
        leaderboard = EmmLeaderboard.RankPoints_S7
    },
    [RankCategory.RANKED_S6] = {
        queueType = QueueType.BEDWARS_RANKED_S6,
        leaderboard = EmmLeaderboard.RankPoints_S6_2
    },
    [RankCategory.RANKED_S5] = {
        queueType = QueueType.BEDWARS_RANKED_S5,
        leaderboard = EmmLeaderboard.RankPoints_S5
    },
    [RankCategory.RANKED_S4] = {
        queueType = QueueType.BEDWARS_RANKED_S4,
        leaderboard = EmmLeaderboard.RankPoints
    },
    [RankCategory.RANKED_BETA] = {
        queueType = QueueType.BEDWARS_RANKED_BETA,
        leaderboard = EmmLeaderboard.RankPoints
    }
}

return {
    getRankCategoryMeta = function(p1) -- getRankCategoryMeta | line: 72
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    RankCategoryMeta = t1
}
