-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IDLE = 0
t1[0] = "IDLE"
self.TAMED = 1
t1[1] = "TAMED"

return {
    SheepState = self
}
