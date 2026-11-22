-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LEVEL_0 = 0
t1[0] = "LEVEL_0"
self.LEVEL_1 = 1
t1[1] = "LEVEL_1"
self.LEVEL_2 = 2
t1[2] = "LEVEL_2"
self.LEVEL_3 = 3
t1[3] = "LEVEL_3"

return {
    SeahorseLevel = self
}
