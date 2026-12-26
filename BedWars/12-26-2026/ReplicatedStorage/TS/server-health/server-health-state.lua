-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HEALTHY = "HEALTHY"
t1.HEALTHY = "HEALTHY"
self.LAGGING = "LAGGING"
t1.LAGGING = "LAGGING"
self.CRITICAL = "CRITICAL"
t1.CRITICAL = "CRITICAL"

return {
    ServerHealthState = self,
    ServerHealthMeta = {
        [self.HEALTHY] = {
            threshold = 60,
            multiplier = 1,
            color = Color3.fromRGB(64, 235, 20)
        },
        [self.LAGGING] = {
            threshold = 20,
            multiplier = 0.75,
            color = Color3.fromRGB(255, 186, 0)
        },
        [self.CRITICAL] = {
            threshold = 10,
            multiplier = 0.25,
            color = Color3.fromRGB(227, 18, 18)
        }
    }
}
