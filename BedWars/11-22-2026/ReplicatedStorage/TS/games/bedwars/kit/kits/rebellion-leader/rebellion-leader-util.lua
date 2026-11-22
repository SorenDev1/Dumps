-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HEALING = "healing"
t1.healing = "HEALING"
self.DAMAGE = "damage"
t1.damage = "DAMAGE"

return {
    AuraType = self
}
