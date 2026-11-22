-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SILVER = 0
t1[0] = "SILVER"
self.GOLD = 1
t1[1] = "GOLD"
self.PRISMATIC = 2
t1[2] = "PRISMATIC"

return {
    PvPArenaAugmentCategory = self
}
