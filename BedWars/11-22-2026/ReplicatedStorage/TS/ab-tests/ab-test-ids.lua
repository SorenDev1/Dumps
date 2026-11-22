-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SHIFT_LOCK_DEFAULT = 0
t1[0] = "SHIFT_LOCK_DEFAULT"
self.SEND_SESSION_DATA = 1
t1[1] = "SEND_SESSION_DATA"
self.REWARD_DATA = 2
t1[2] = "REWARD_DATA"

return {
    ABTestId = self
}
