-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.OWL = 0
t1[0] = "OWL"
self.DRILL = 1
t1[1] = "DRILL"
self.PEEK = 2
t1[2] = "PEEK"
self.TUTORIAL = 3
t1[3] = "TUTORIAL"
self.SQUAD_LAUNCHER = 4
t1[4] = "SQUAD_LAUNCHER"
self.BALLISTA = 5
t1[5] = "BALLISTA"
self.WIND_TUNNEL = 6
t1[6] = "WIND_TUNNEL"

return {
    LockType = self
}
