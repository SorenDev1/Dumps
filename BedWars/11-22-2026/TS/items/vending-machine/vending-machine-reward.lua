-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = 0
t1[0] = "NONE"
self.DODO_BIRD = 1
t1[1] = "DODO_BIRD"
self.PAINT_BLASTER = 2
t1[2] = "PAINT_BLASTER"
self.TWIRLBLADE = 3
t1[3] = "TWIRLBLADE"
self.CARROT_CANNON = 4
t1[4] = "CARROT_CANNON"
self.BEAR_CLAWS = 5
t1[5] = "BEAR_CLAWS"
self.SPEED_BOOTS = 6
t1[6] = "SPEED_BOOTS"
self.JUMP_BOOTS = 7
t1[7] = "JUMP_BOOTS"
self.BOBA_BLASTER = 8
t1[8] = "BOBA_BLASTER"

return {
    VendingMachineRewardId = self
}
