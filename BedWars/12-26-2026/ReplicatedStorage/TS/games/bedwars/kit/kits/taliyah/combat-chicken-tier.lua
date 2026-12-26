-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LEATHER = 0
t1[0] = "LEATHER"
self.IRON = 1
t1[1] = "IRON"
self.DIAMOND = 2
t1[2] = "DIAMOND"
self.EMERALD = 3
t1[3] = "EMERALD"
self.VOID = 4
t1[4] = "VOID"

return {
    CombatChickenTier = self
}
