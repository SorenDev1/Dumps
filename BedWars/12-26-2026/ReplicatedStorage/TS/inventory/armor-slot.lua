-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HELMET = 0
t1[0] = "HELMET"
self.CHESTPLATE = 1
t1[1] = "CHESTPLATE"
self.BOOTS = 2
t1[2] = "BOOTS"

return {
    ArmorSlot = self,
    AccessoriesCovered = {
        [self.HELMET] = { "hat", "neck" },
        [self.CHESTPLATE] = { "waist", "shoulder", "back", "neck" },
        [self.BOOTS] = { "waist" }
    }
}
