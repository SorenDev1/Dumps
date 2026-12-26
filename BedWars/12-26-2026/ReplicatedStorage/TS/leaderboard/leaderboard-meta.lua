-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types")
local Leaderboard, LeaderboardDatabaseContext = v2.Leaderboard, v2.LeaderboardDatabaseContext
local leaderboard = RankUtil.activeRankMeta.leaderboard

local function f(p1) -- line: 11
    return p1
end

local function getTable(p2) -- line: 14
    return p2
end

local t1 = {
    [Leaderboard.OverallWins] = {
        displayName = "Overall Wins",
        description = "Players with the highest number of overall wins",
        maxUsersDisplayed = 100,
        metric = "wins",
        statName = "wins",
        aggregationType = "last",
        displayTopEntityInLobby = true,
        displayInLobby = true,
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.WinsMonthly] = {
        displayName = "Monthly Wins",
        description = "Players with the highest number of wins this month",
        maxUsersDisplayed = 100,
        metric = "wins",
        statName = "wins",
        aggregationType = "sum",
        displayTopEntityInLobby = true,
        displayInLobby = true,
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.RankPoints_S18] = {
        description = "Players with the highest Rank Points",
        maxUsersDisplayed = 200,
        metric = "RP",
        statName = "rank",
        aggregationType = "last",
        displayTopEntityInLobby = true,
        displayInLobby = true,
        displayName = "Ranked Season " .. string.split(RankUtil.activeRankCategory, "RANKED_S")[2],
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.BlitzRankPoints] = {
        displayName = "Blitz Ranked",
        description = "Players with the highest Blitz Rank Points",
        maxUsersDisplayed = 200,
        metric = "RP",
        statName = "rank",
        aggregationType = "last",
        displayInLobby = false,
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.BlitzRankPoints_To2] = {
        displayName = "Ranked Blitz: Doubles",
        description = "Players with the highest Blitz Rank Points",
        maxUsersDisplayed = 200,
        metric = "RP",
        statName = "rank",
        aggregationType = "last",
        displayInLobby = true,
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.BlitzRankPoints_Duels] = {
        displayName = "Ranked Blitz: Duels",
        description = "Players with the highest Blitz Rank Points",
        maxUsersDisplayed = 200,
        metric = "RP",
        statName = "rank",
        aggregationType = "last",
        displayInLobby = true,
        databaseContext = LeaderboardDatabaseContext.EMM
    },
    [Leaderboard.GIFT_LEADERBOARD] = {
        displayName = "Top Gifters",
        description = "The most generous players (100 Gifts = Patron Rank)",
        maxUsersDisplayed = 100,
        metric = "gifts",
        statName = "gifts",
        displayInLobby = true,
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    },
    [Leaderboard.ClanWarAllTime] = {
        displayName = "Clan Wars (All Time)",
        description = "The top clans in Clan Wars",
        maxUsersDisplayed = 10,
        metric = "MS",
        statName = "ms",
        displayInLobby = false,
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    },
    [Leaderboard.WeeklySkulls] = {
        displayName = "Souls",
        description = "The Top Harvesters",
        maxUsersDisplayed = 100,
        metric = "Soul",
        statName = "Souls",
        displayInLobby = false,
        displayTopEntityInLobby = false,
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    },
    [Leaderboard.MARROWS_MADNESS] = {
        displayName = "Marrow's Madness",
        description = "The Top Speed Runners",
        maxUsersDisplayed = 100,
        metric = "Time",
        statName = "Time",
        displayInLobby = false,
        displayTopEntityInLobby = false,
        asc = true,
        statsType = "time",
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    },
    [Leaderboard.PENGUIN_ENDLESS] = {
        displayName = "Penguin Endless",
        description = "Most waves survived in Penguin Survival Endless",
        maxUsersDisplayed = 100,
        metric = "Waves",
        statName = "Best Wave",
        displayInLobby = true,
        displayTopEntityInLobby = false,
        asc = false,
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    },
    [Leaderboard.THANKSGIVING_2026_FOOD] = {
        displayName = "Cornucopia",
        description = "The Top Food Donors",
        maxUsersDisplayed = 100,
        metric = "Food",
        statName = "Food Donated",
        displayInLobby = false,
        displayTopEntityInLobby = false,
        databaseContext = LeaderboardDatabaseContext.ROBLOX_DATASTORE
    }
}

local function isKeyOfTable(p3) -- line: 143
    -- upvalues: t1 (copy)
    return t1[p3] ~= nil
end

return {
    LEADERBOARD_REFRESH_INTERVAL = 300,
    LEADERBOARD_DISABLED = false,
    getLeaderboardMeta = function(p4) -- getLeaderboardMeta | line: 146
        -- upvalues: t1 (copy)
        if t1[p4] ~= nil then
            return t1[p4]
        end
    end,
    getLeaderboardsToDisplay = function() -- getLeaderboardsToDisplay | line: 151
        -- upvalues: v1 (copy), t1 (copy)
        local v3 = v1.entries(t1)

        local function v4(p5) -- line: 153
            return p5[2].displayInLobby
        end

        local t2 = {}
        local n1 = 0

        for v5, v6 in v3 do
            local _ = v5 - 1

            if v6[2].displayInLobby == true then
                n1 += 1
                t2[n1] = v6
            end
        end

        local function v7(p6) -- line: 166
            return p6[1]
        end

        local v9 = table.create(#t2)

        for v10, v11 in t2 do
            local _ = v10 - 1

            v9[v10] = v11[1]
        end

        return v9
    end,
    DEFAULT_LEADERBOARD_TO_DISPLAY = leaderboard,
    LeaderboardMeta = t1
}
