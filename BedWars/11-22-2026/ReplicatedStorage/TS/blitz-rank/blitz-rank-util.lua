-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PlayfabLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").PlayfabLeaderboard
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local BlitzRankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-division").BlitzRankDivision
local t1 = {
    [BlitzRankDivision.BRONZE_1] = RankDivision.BRONZE_1,
    [BlitzRankDivision.BRONZE_2] = RankDivision.BRONZE_2,
    [BlitzRankDivision.SILVER_1] = RankDivision.SILVER_1,
    [BlitzRankDivision.SILVER_2] = RankDivision.SILVER_2,
    [BlitzRankDivision.GOLD_1] = RankDivision.GOLD_1,
    [BlitzRankDivision.GOLD_2] = RankDivision.GOLD_2,
    [BlitzRankDivision.PLATINUM_1] = RankDivision.PLATINUM_1,
    [BlitzRankDivision.PLATINUM_2] = RankDivision.PLATINUM_2,
    [BlitzRankDivision.DIAMOND_1] = RankDivision.DIAMOND_1,
    [BlitzRankDivision.DIAMOND_2] = RankDivision.DIAMOND_2,
    [BlitzRankDivision.EMERALD] = RankDivision.EMERALD_1
}
local t3 = {
    queueType = QueueType.BLITZ_RANKED_DUELS,
    leaderboard = PlayfabLeaderboard.BlitzRankPoints_Duels
}
local t2 = {
    activeRankMeta = t3,
    ACTIVE_BLITZ_RANK_QUEUE = t3.queueType
}

function t2.getRankPointsFromDivision(p1) -- line: 32
    return p1 * 100
end

function t2.getDivision(p2) -- line: 36
    -- upvalues: BlitzRankDivision (copy)
    return (math.clamp(math.floor(p2 / 100), BlitzRankDivision.BRONZE_1, BlitzRankDivision.EMERALD))
end

function t2.convertToDisplayedRank(p3) -- line: 40
    -- upvalues: BlitzRankDivision (copy), t1 (copy)
    local v5 = math.clamp(math.floor(p3 / 100), BlitzRankDivision.BRONZE_1, BlitzRankDivision.EMERALD)
    local v6 = p3 % 100

    return {
        division = t1[v5],
        rankPoints = v6
    }
end

return {
    BlitzRankUtil = t2
}
