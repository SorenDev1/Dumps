-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HOT = "1"
t1["1"] = "HOT"
self.COLD = "2"
t1["2"] = "COLD"

return {
    HotPotatoTeamId = self
}
