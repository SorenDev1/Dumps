-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = 0
t1[0] = "DEFAULT"
self.MYTHIC_WEAPON = 1
t1[1] = "MYTHIC_WEAPON"
self.HALLOWEEN_LUCKY_BLOCK = 2
t1[2] = "HALLOWEEN_LUCKY_BLOCK"
self.MAGICAL_HERO_LUCKY_BLOCK = 3
t1[3] = "MAGICAL_HERO_LUCKY_BLOCK"

return {
    ItemCatalogCollection = self
}
