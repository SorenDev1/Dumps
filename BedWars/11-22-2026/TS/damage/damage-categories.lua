-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ELECTRIC_WITH_ZAPPED_1 = 0
t1[0] = "ELECTRIC_WITH_ZAPPED_1"
self.ELECTRIC_WITH_ZAPPED_2 = 1
t1[1] = "ELECTRIC_WITH_ZAPPED_2"
self.ELECTRIC_WITH_ZAPPED_3 = 2
t1[2] = "ELECTRIC_WITH_ZAPPED_3"
self.ELECTRIC_WITHOUT_ZAPPED = 3
t1[3] = "ELECTRIC_WITHOUT_ZAPPED"
self.PROJECTILE = 4
t1[4] = "PROJECTILE"
self.TRUE_DAMAGE = 5
t1[5] = "TRUE_DAMAGE"
self.REPEATING = 6
t1[6] = "REPEATING"
self.NO_APPLY_ENCHANT = 7
t1[7] = "NO_APPLY_ENCHANT"

return {
    DamageCategory = self
}
