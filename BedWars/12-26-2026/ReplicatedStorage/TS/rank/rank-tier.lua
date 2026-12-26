-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BRONZE = "bronze"
t1.bronze = "BRONZE"
self.SILVER = "silver"
t1.silver = "SILVER"
self.GOLD = "gold"
t1.gold = "GOLD"
self.PLATINUM = "platinum"
t1.platinum = "PLATINUM"
self.DIAMOND = "diamond"
t1.diamond = "DIAMOND"
self.EMERALD = "emerald"
t1.emerald = "EMERALD"
self.NIGHTMARE = "nightmare"
t1.nightmare = "NIGHTMARE"

return {
    RankTier = self
}
