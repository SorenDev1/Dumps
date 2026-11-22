-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HUMANS = "1"
t1["1"] = "HUMANS"
self.INFECTED = "2"
t1["2"] = "INFECTED"

return {
    InfectedTeamId = self
}
