-- https://lua.expert

local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.SLOW = "slow"
t2.slow = "SLOW"
self.MEDIUM = "medium"
t2.medium = "MEDIUM"
self.FAST = "fast"
t2.fast = "FAST"
t1.SkatingSpeed = self

return {
    SkatingAttributeValues = t1
}
