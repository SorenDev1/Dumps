-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DIAMOND_GUARDIAN = "DiamondGuardian"
t1.DiamondGuardian = "DIAMOND_GUARDIAN"
self.GOLEM_BOSS = "GolemBoss"
t1.GolemBoss = "GOLEM_BOSS"
self.SPIRIT_GOLEM_BOSS = "SpiritGolemBoss"
t1.SpiritGolemBoss = "SPIRIT_GOLEM_BOSS"
self.VOID_GOLEM_BOSS = "VoidGolemBoss"
t1.VoidGolemBoss = "VOID_GOLEM_BOSS"

return {
    StatefulEntityType = self
}
