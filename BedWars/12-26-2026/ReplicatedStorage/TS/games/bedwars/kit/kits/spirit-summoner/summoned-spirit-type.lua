-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ATTACK = "attack"
t1.attack = "ATTACK"
self.HEAL = "heal"
t1.heal = "HEAL"

return {
    SummonedSpiritType = self
}
