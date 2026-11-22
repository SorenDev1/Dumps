-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TANK = "tank"
t1.tank = "TANK"
self.RUSH = "rush"
t1.rush = "RUSH"
self.DISRUPTOR = "disruptor"
t1.disruptor = "DISRUPTOR"
self.PROWLER = "prowler"
t1.prowler = "PROWLER"

return {
    InfectedVariantType = self
}
