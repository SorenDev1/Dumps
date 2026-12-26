-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ENCHANT = "enchant"
t1.enchant = "ENCHANT"
self.FIRE = "fire"
t1.fire = "FIRE"

return {
    StatusEffectCategory = self
}
