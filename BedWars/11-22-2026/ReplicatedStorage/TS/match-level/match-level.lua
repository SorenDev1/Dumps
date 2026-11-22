-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ZERO = 0
t1[0] = "ZERO"
self.ONE = 1
t1[1] = "ONE"
self.TWO = 2
t1[2] = "TWO"
self.THREE = 3
t1[3] = "THREE"
self.FOUR = 4
t1[4] = "FOUR"
self.FIVE = 5
t1[5] = "FIVE"
self.SIX = 6
t1[6] = "SIX"
self.SEVEN = 7
t1[7] = "SEVEN"
self.EIGHT = 8
t1[8] = "EIGHT"
self.NINE = 9
t1[9] = "NINE"
self.TEN = 10
t1[10] = "TEN"

return {
    MatchLevel = self
}
