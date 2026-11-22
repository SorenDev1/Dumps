-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HERO = "Hero"
t1.Hero = "HERO"
self.VILLAIN = "Villain"
t1.Villain = "VILLAIN"

return {
    HVFaction = self
}
