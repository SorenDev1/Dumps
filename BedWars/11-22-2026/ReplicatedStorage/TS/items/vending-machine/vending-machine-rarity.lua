-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.COMMON = 0
t1[0] = "COMMON"
self.RARE = 1
t1[1] = "RARE"
self.LEGENDARY = 2
t1[2] = "LEGENDARY"

return {
    VendingMachineRarity = self
}
