-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DIAMOND_GUARDIAN = "diamond_guardian"
t1.diamond_guardian = "DIAMOND_GUARDIAN"
self.GOLEM_BOSS = "golem_boss"
t1.golem_boss = "GOLEM_BOSS"
self.SPIRIT_GOLEM_BOSS = "spirit_golem_boss"
t1.spirit_golem_boss = "SPIRIT_GOLEM_BOSS"
self.VOID_GOLEM_BOSS = "void_golem_boss"
t1.void_golem_boss = "VOID_GOLEM_BOSS"
self.CHRISTMAS_DIAMOND_GUARDIAN = "christmas_diamond_guardian"
t1.christmas_diamond_guardian = "CHRISTMAS_DIAMOND_GUARDIAN"
self.CHRISTMAS_GOLEM_BOSS = "christmas_golem_boss"
t1.christmas_golem_boss = "CHRISTMAS_GOLEM_BOSS"

return {
    StatefulEntitySkin = self
}
