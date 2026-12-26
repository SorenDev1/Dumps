-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IDLE = 0
t1[0] = "IDLE"
self.SWIMMING_TO_ATTACHED = 1
t1[1] = "SWIMMING_TO_ATTACHED"
self.ACTIVE = 2
t1[2] = "ACTIVE"

return {
    AxolotlState = self
}
