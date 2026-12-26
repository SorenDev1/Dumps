-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IDLE = 0
t1[0] = "IDLE"
self.GENERATING = 1
t1[1] = "GENERATING"

return {
    SnowConeMachineState = self
}
