-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MINICOPTER = "Minicopter"
t1.Minicopter = "MINICOPTER"
self.ATTACK_HELI = "AttackMinicopter"
t1.AttackMinicopter = "ATTACK_HELI"
self.UFO = "UFO"
t1.UFO = "UFO"
self.FLYING_CLOUD = "FlyingCloud"
t1.FlyingCloud = "FLYING_CLOUD"
self.HOT_AIR_BALLOON = "HotAirBalloon"
t1.HotAirBalloon = "HOT_AIR_BALLOON"
self.FLYING_BROOM = "FlyingBroom"
t1.FlyingBroom = "FLYING_BROOM"
self.JELLYFISH_MOUNT = "JellyfishMount"
t1.JellyfishMount = "JELLYFISH_MOUNT"
self.SLEIGH = "Sleigh"
t1.Sleigh = "SLEIGH"
self.FLYING_CARPET = "FlyingCarpet"
t1.FlyingCarpet = "FLYING_CARPET"

return {
    VehicleType = self
}
