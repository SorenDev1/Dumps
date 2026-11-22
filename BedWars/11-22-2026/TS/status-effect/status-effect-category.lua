-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ENCHANT = "enchant"
t1.enchant = "ENCHANT"

return {
    StatusEffectCategory = self
}
