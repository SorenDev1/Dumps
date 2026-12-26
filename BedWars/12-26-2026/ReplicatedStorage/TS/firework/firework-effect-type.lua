-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NORMAL = 0
t1[0] = "NORMAL"
self.SPARKS = 1
t1[1] = "SPARKS"
self.HEART = 2
t1[2] = "HEART"
self.DV = 3
t1[3] = "DV"
self.NEW_YEARS = 4
t1[4] = "NEW_YEARS"
self.GOOSE = 5
t1[5] = "GOOSE"
self.FIREWORK_CRATE = 6
t1[6] = "FIREWORK_CRATE"
self.CONFETTI = 7
t1[7] = "CONFETTI"
self.METEOR = 8
t1[8] = "METEOR"
self.RAINBOW_METEOR = 9
t1[9] = "RAINBOW_METEOR"

return {
    FireworkType = self
}
