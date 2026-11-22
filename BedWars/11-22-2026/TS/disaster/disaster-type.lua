-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.METEORS = "meteors"
t1.meteors = "METEORS"
self.VOID_RISE = "void_rise"
t1.void_rise = "VOID_RISE"
self.TOXIC_RAIN = "toxic_rain"
t1.toxic_rain = "TOXIC_RAIN"
self.TORNADO = "tornado"
t1.tornado = "TORNADO"
self.LIGHTNING = "lightning"
t1.lightning = "LIGHTNING"

return {
    DisasterType = self
}
