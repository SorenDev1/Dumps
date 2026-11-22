-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BRONZE_1 = 0
t1[0] = "BRONZE_1"
self.BRONZE_2 = 1
t1[1] = "BRONZE_2"
self.BRONZE_3 = 2
t1[2] = "BRONZE_3"
self.BRONZE_4 = 3
t1[3] = "BRONZE_4"
self.SILVER_1 = 4
t1[4] = "SILVER_1"
self.SILVER_2 = 5
t1[5] = "SILVER_2"
self.SILVER_3 = 6
t1[6] = "SILVER_3"
self.SILVER_4 = 7
t1[7] = "SILVER_4"
self.GOLD_1 = 8
t1[8] = "GOLD_1"
self.GOLD_2 = 9
t1[9] = "GOLD_2"
self.GOLD_3 = 10
t1[10] = "GOLD_3"
self.GOLD_4 = 11
t1[11] = "GOLD_4"
self.PLATINUM_1 = 12
t1[12] = "PLATINUM_1"
self.PLATINUM_2 = 13
t1[13] = "PLATINUM_2"
self.PLATINUM_3 = 14
t1[14] = "PLATINUM_3"
self.PLATINUM_4 = 15
t1[15] = "PLATINUM_4"
self.DIAMOND_1 = 16
t1[16] = "DIAMOND_1"
self.DIAMOND_2 = 17
t1[17] = "DIAMOND_2"
self.DIAMOND_3 = 18
t1[18] = "DIAMOND_3"
self.DIAMOND_4 = 19
t1[19] = "DIAMOND_4"
self.EMERALD_1 = 20
t1[20] = "EMERALD_1"
self.EMERALD_2 = 21
t1[21] = "EMERALD_2"
self.EMERALD_3 = 22
t1[22] = "EMERALD_3"
self.EMERALD_4 = 23
t1[23] = "EMERALD_4"
self.NIGHTMARE_1 = 24
t1[24] = "NIGHTMARE_1"

return {
    RankDivision = self
}
