-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Idle = "IDLE"
t1.IDLE = "Idle"
self.Charging = "CHARGING"
t1.CHARGING = "Charging"
self.Charged = "CHARGED"
t1.CHARGED = "Charged"

return {
    ChargeState = self
}
