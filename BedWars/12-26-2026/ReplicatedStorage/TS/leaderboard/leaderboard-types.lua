-- https://lua.expert

local RobloxLeaderboardEnum = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "roblox-leaderboards").RobloxLeaderboardEnum
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.OverallWins = "OverallWins"
t1.OverallWins = "OverallWins"
self.WinsMonthly = "Wins"
t1.Wins = "WinsMonthly"
self.RankPoints = "RankPoints"
t1.RankPoints = "RankPoints"
self.RankPoints_S5 = "RankPoints_S5"
t1.RankPoints_S5 = "RankPoints_S5"
self.RankPoints_S6 = "RankPoints_S6"
t1.RankPoints_S6 = "RankPoints_S6"
self.RankPoints_S6_2 = "RankPoints_S6_2"
t1.RankPoints_S6_2 = "RankPoints_S6_2"
self.RankPoints_S7 = "RankPoints_S7"
t1.RankPoints_S7 = "RankPoints_S7"
self.RankPoints_S8 = "RankPoints_S8"
t1.RankPoints_S8 = "RankPoints_S8"
self.RankPoints_S9 = "RankPoints_S9"
t1.RankPoints_S9 = "RankPoints_S9"
self.RankPoints_S10 = "RankPoints_S10"
t1.RankPoints_S10 = "RankPoints_S10"
self.RankPoints_S11 = "RankPoints_S11"
t1.RankPoints_S11 = "RankPoints_S11"
self.RankPoints_S12 = "RankPoints_S12"
t1.RankPoints_S12 = "RankPoints_S12"
self.RankPoints_S13 = "RankPoints_S13"
t1.RankPoints_S13 = "RankPoints_S13"
self.RankPoints_S14 = "RankPoints_S14"
t1.RankPoints_S14 = "RankPoints_S14"
self.RankPoints_S15 = "RankPoints_S15"
t1.RankPoints_S15 = "RankPoints_S15"
self.RankPoints_S16 = "RankPoints_S16"
t1.RankPoints_S16 = "RankPoints_S16"
self.RankPoints_S17 = "RankPoints_S17"
t1.RankPoints_S17 = "RankPoints_S17"
self.RankPoints_S18 = "RankPoints_S18"
t1.RankPoints_S18 = "RankPoints_S18"
self.BlitzRankPoints = "BlitzRankPoints"
t1.BlitzRankPoints = "BlitzRankPoints"
self.BlitzRankPoints_To2 = "BlitzRankPoints_To2"
t1.BlitzRankPoints_To2 = "BlitzRankPoints_To2"
self.BlitzRankPoints_Duels = "BlitzRankPoints_Duels"
t1.BlitzRankPoints_Duels = "BlitzRankPoints_Duels"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

for v4, v5 in RobloxLeaderboardEnum do
    t4[v4] = v5
end

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.ROBLOX_DATASTORE = "roblox_datastore"
t5.roblox_datastore = "ROBLOX_DATASTORE"
self2.EMM = "emm"
t5.emm = "EMM"

return {
    EmmLeaderboard = self,
    Leaderboard = t4,
    LeaderboardDatabaseContext = self2
}
