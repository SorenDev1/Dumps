-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.EASY = 0
t1[0] = "EASY"
self.MEDIUM = 1
t1[1] = "MEDIUM"
self.HARD = 2
t1[2] = "HARD"
self.EASY_MYSTERY = 3
t1[3] = "EASY_MYSTERY"
self.HARD_MYSTERY = 4
t1[4] = "HARD_MYSTERY"

return {
    EasterEggRarity = self
}
