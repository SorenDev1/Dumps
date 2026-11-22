-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = 0
t1[0] = "NONE"
self.EASY = 1
t1[1] = "EASY"
self.MEDIUM = 2
t1[2] = "MEDIUM"
self.HARD = 3
t1[3] = "HARD"

return {
    BedwarsKitDifficulty = self
}
