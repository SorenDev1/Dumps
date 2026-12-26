-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SHIELD = 0
t1[0] = "SHIELD"
self.DAMAGE = 1
t1[1] = "DAMAGE"
self.BREAK_SPEED = 2
t1[2] = "BREAK_SPEED"
self.HEALTH_REGEN = 3
t1[3] = "HEALTH_REGEN"

return {
    AxolotlType = self
}
