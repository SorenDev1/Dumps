-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.EXPLOSION = "explosion"
t1.explosion = "EXPLOSION"
self.ENCHANT = "enchant"
t1.enchant = "ENCHANT"
self.MONSTER = "monster"
t1.monster = "MONSTER"

return {
    BlockDamageType = self
}
