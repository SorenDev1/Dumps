-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RED = 0
t1[0] = "RED"
self.ORANGE = 1
t1[1] = "ORANGE"
self.YELLOW = 2
t1[2] = "YELLOW"
self.GREEN = 3
t1[3] = "GREEN"
self.BLUE = 4
t1[4] = "BLUE"
self.INDIGO = 5
t1[5] = "INDIGO"
self.PURPLE = 6
t1[6] = "PURPLE"
self.WHITE = 7
t1[7] = "WHITE"
self.BLACK = 8
t1[8] = "BLACK"
self.BROWN = 9
t1[9] = "BROWN"
self.PINK = 10
t1[10] = "PINK"

return {
    ArmorTrimColor = self
}
