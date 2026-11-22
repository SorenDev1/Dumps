-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RETRACTED = 0
t1[0] = "RETRACTED"
self.EXTENDED = 1
t1[1] = "EXTENDED"

return {
    BridgeState = self
}
