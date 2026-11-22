-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FLOATING = 0
t1[0] = "FLOATING"
self.POPPED = 1
t1[1] = "POPPED"

return {
    TNTBalloonState = self
}
