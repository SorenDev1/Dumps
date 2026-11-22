-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.KETCHUP = "ketchup"
t1.ketchup = "KETCHUP"
self.MUSTARD = "mustard"
t1.mustard = "MUSTARD"

return {
    CondimentGunModes = self
}
