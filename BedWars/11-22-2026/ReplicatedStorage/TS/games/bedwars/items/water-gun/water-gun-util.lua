-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SINGLE_SHOT = 0
t1[0] = "SINGLE_SHOT"
self.RAPID = 1
t1[1] = "RAPID"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.DEFAULT = 0
t4[0] = "DEFAULT"
self2.SLIME = 1
t4[1] = "SLIME"
self2.FROSTY = 2
t4[2] = "FROSTY"

return {
    WATER_VELOCITY = 70,
    WATER_GRAVITY = 183,
    WaterGunMode = self,
    WaterType = self2
}
