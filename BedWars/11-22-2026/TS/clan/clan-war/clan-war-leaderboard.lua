-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WEEKLY = "weekly"
t1.weekly = "WEEKLY"
self.ALLTIME = "all_time"
t1.all_time = "ALLTIME"

return {
    ClanWarLeaderboardType = self
}
