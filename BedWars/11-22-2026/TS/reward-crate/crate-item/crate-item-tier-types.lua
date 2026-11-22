-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ONE = 0
t1[0] = "ONE"
self.TWO = 1
t1[1] = "TWO"

return {
    CrateTiers = self,
    CrateStarTierColors = {
        [self.TWO] = Color3.fromRGB(255, 199, 138)
    }
}
