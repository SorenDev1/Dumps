-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = "default"
t1.default = "DEFAULT"
self.FIRE_WARM = "fire_warm"
t1.fire_warm = "FIRE_WARM"
self.FIRE_COOL = "fire_cold"
t1.fire_cold = "FIRE_COOL"
self.FIRE_BLACK = "fire_black"
t1.fire_black = "FIRE_BLACK"
self.FIRE_PURPLE = "fire_purple"
t1.fire_purple = "FIRE_PURPLE"
self.FIRE_RED = "fire_red"
t1.fire_red = "FIRE_RED"
self.FROSTY = "frosty"
t1.frosty = "FROSTY"
self.VOID = "void"
t1.void = "VOID"
self.SPIRIT = "spirit"
t1.spirit = "SPIRIT"
self.BAT = "bat"
t1.bat = "BAT"
self.PHOENIX = "phoenix"
t1.phoenix = "PHOENIX"
self.ANNIVERSARY = "anniversary"
t1.anniversary = "ANNIVERSARY"

return {
    ArmorTrimEffectType = self
}
