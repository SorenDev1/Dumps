-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DRAGON_BREATH = "dragon_breath"
t1.dragon_breath = "DRAGON_BREATH"
self.DRAGON_FLAP_WINGS = "dragon_flap_wings"
t1.dragon_flap_wings = "DRAGON_FLAP_WINGS"
self.TRANSFORM = "transform"
t1.transform = "TRANSFORM"
self.Dragon_DEACTIVE = "dragon_deactive"
t1.dragon_deactive = "Dragon_DEACTIVE"

return {
    VoidDragonActions = self
}
