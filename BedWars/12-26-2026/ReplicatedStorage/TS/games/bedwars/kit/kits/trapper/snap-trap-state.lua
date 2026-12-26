-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SETTING_UP = 0
t1[0] = "SETTING_UP"
self.ACTIVE = 1
t1[1] = "ACTIVE"
self.USED = 2
t1[2] = "USED"
self.DETONATING = 3
t1[3] = "DETONATING"

return {
    SnapTrapState = self
}
