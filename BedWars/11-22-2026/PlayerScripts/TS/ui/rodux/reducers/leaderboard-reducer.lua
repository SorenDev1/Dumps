-- https://lua.expert

local t1 = {
    globalStats = nil,
    rankStats = nil,
    blitzRankRating = nil,
    leaderboards = {},
    queues = {}
}

return {
    LeaderboardReducer = function(p1, p2) -- LeaderboardReducer | line: 9
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1
        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        local type = p2.type

        if type == "UpdateLeaderboard" then
            t2.leaderboards[p2.leaderboard] = p2.data
        elseif type == "UpdateAllLeaderboards" then
            t2.leaderboards = p2.leaderboards
        elseif type == "SetStats" then
            t2.globalStats = p2.globalStats
            t2.queues = p2.queues
            t2.rankStats = p2.rankStats
            t2.blitzRankRating = p2.blitzRankRating
        end

        return t2
    end
}
