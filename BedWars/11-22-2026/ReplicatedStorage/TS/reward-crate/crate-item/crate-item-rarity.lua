-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ONE_STAR = 0
t1[0] = "ONE_STAR"
self.TWO_STAR = 1
t1[1] = "TWO_STAR"
self.THREE_STAR = 2
t1[2] = "THREE_STAR"
self.FOUR_STAR = 3
t1[3] = "FOUR_STAR"
self.FIVE_STAR = 4
t1[4] = "FIVE_STAR"
self.SIX_STAR = 5
t1[5] = "SIX_STAR"

return {
    CrateItemRarity = self
}
