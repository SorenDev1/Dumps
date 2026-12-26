-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RATING = 0
t1[0] = "RATING"
self.RD = 1
t1[1] = "RD"
self.VOLATILITY = 2
t1[2] = "VOLATILITY"
self.SCORE = 3
t1[3] = "SCORE"

return {
    GlickoIndex = self
}
