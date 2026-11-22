-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FIGHTER = 0
t1[0] = "FIGHTER"
self.TANK = 1
t1[1] = "TANK"
self.DEFENDER = 2
t1[2] = "DEFENDER"
self.MOVEMENT = 3
t1[3] = "MOVEMENT"
self.DESTROYER = 4
t1[4] = "DESTROYER"
self.ECONOMY = 5
t1[5] = "ECONOMY"
self.SUPPORT = 6
t1[6] = "SUPPORT"
self.RANGED = 7
t1[7] = "RANGED"
self.MISC = 8
t1[8] = "MISC"

return {
    BedwarsClass = self
}
