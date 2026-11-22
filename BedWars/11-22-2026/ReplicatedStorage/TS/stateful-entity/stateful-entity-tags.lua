-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DIAMOND_GUARDIAN = "DiamondGuardian"
t1.DiamondGuardian = "DIAMOND_GUARDIAN"
self.GOLEM_BOSS = "GolemBoss"
t1.GolemBoss = "GOLEM_BOSS"
self.FLYING_LUCKY_BLOCK = "FlyingLuckyBlock"
t1.FlyingLuckyBlock = "FLYING_LUCKY_BLOCK"
self.GOOSE_BOSS = "GooseBoss"
t1.GooseBoss = "GOOSE_BOSS"
self.TARGET_DUMMY = "TargetDummy"
t1.TargetDummy = "TARGET_DUMMY"
self.VOID_CRATE = "VoidCrate"
t1.VoidCrate = "VOID_CRATE"
self.FALCON = "Falcon"
t1.Falcon = "FALCON"
self.PENGUIN_PIRATE_SHIP = "PenguinPirateShip"
t1.PenguinPirateShip = "PENGUIN_PIRATE_SHIP"
self.BHAA = "Bhaa"
t1.Bhaa = "BHAA"

return {
    StatefulEntityTag = self
}
