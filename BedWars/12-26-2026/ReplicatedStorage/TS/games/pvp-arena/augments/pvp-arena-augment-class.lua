-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STAT = 0
t1[0] = "STAT"
self.ABILITY = 1
t1[1] = "ABILITY"
self.ENCHANT = 2
t1[2] = "ENCHANT"
self.PASSIVE = 3
t1[3] = "PASSIVE"
self.ITEM = 4
t1[4] = "ITEM"

return {
    PvPArenaAugmentClass = self
}
