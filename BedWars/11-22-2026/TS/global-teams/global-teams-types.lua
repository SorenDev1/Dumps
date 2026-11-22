-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SUMMER_2024 = "summer_2024"
t1.summer_2024 = "SUMMER_2024"
self.SUMMER_2025 = "summer_2025"
t1.summer_2025 = "SUMMER_2025"
self.THANKSGIVING_2026 = "thanksgiving_2026"
t1.thanksgiving_2026 = "THANKSGIVING_2026"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.SUMMER_2024_CRAB = "summer_2024_crab"
t4.summer_2024_crab = "SUMMER_2024_CRAB"
self2.SUMMER_2024_TURTLE = "summer_2024_turtle"
t4.summer_2024_turtle = "SUMMER_2024_TURTLE"
self2.SUMMER_2025_TEAM = "summer_2025_team"
t4.summer_2025_team = "SUMMER_2025_TEAM"
self2.THANKSGIVING_2026_TEAM = "thanksgiving_2026_team"
t4.thanksgiving_2026_team = "THANKSGIVING_2026_TEAM"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.KILLS = "kills"
t7.kills = "KILLS"
self3.MATCHES_PLAYED = "matches_played"
t7.matches_played = "MATCHES_PLAYED"
self3.MATCH_WINS = "match_wins"
t7.match_wins = "MATCH_WINS"
self3.TIME_PLAYED = "time_played"
t7.time_played = "TIME_PLAYED"
self3.SUMMER_2025_TREASURE_CHESTS = "summer_2025_treasure_chests"
t7.summer_2025_treasure_chests = "SUMMER_2025_TREASURE_CHESTS"
self3.PENGUINS_KILLED = "penguins_killed"
t7.penguins_killed = "PENGUINS_KILLED"

return {
    GlobalTeamEventKey = self,
    GlobalTeamKey = self2,
    GlobalTeamTimedGoalType = self3
}
