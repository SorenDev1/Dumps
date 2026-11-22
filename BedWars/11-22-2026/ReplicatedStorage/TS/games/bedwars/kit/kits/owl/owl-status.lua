-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = 0
t1[0] = "DEFAULT"
self.SHOOTING = 1
t1[1] = "SHOOTING"
self.LIFTING = 2
t1[2] = "LIFTING"

return {
    OwlStatus = self
}
