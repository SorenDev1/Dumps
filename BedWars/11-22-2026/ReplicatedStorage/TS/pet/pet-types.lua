-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.OVERRIDE = 0
t1[0] = "OVERRIDE"
self.OVERLAY = 1
t1[1] = "OVERLAY"

return {
    PetAnimationPriority = self
}
