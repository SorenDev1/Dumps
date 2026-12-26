-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BRONZE_1 = 0
t1[0] = "BRONZE_1"
self.BRONZE_2 = 1
t1[1] = "BRONZE_2"
self.SILVER_1 = 2
t1[2] = "SILVER_1"
self.SILVER_2 = 3
t1[3] = "SILVER_2"
self.GOLD_1 = 4
t1[4] = "GOLD_1"
self.GOLD_2 = 5
t1[5] = "GOLD_2"
self.PLATINUM_1 = 6
t1[6] = "PLATINUM_1"
self.PLATINUM_2 = 7
t1[7] = "PLATINUM_2"
self.DIAMOND_1 = 8
t1[8] = "DIAMOND_1"
self.DIAMOND_2 = 9
t1[9] = "DIAMOND_2"
self.EMERALD = 10
t1[10] = "EMERALD"

return {
    BlitzRankDivision = self
}
