-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MELEE = 0
t1[0] = "MELEE"
self.PROJECTILE = 1
t1[1] = "PROJECTILE"

return {
    NecromancerSummonType = self
}
