-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SPEED = "speed"
t1.speed = "SPEED"
self.RANGE = "range"
t1.range = "RANGE"
self.COOLDOWN = "cooldown"
t1.cooldown = "COOLDOWN"
self.DAMAGE = "damage"
t1.damage = "DAMAGE"
self.LASSO_ARMOR = "lasso_armor"
t1.lasso_armor = "LASSO_ARMOR"
self.HEAVY = "heavy"
t1.heavy = "HEAVY"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.OFFENSIVE = "Offensive"
t4.Offensive = "OFFENSIVE"
self2.DEFENSIVE = "Defensive"
t4.Defensive = "DEFENSIVE"
self2.MISC = "Misc"
t4.Misc = "MISC"

return {
    LassoUpgradeType = self,
    LassoCategory = self2
}
