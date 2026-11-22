-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MOUNT = 0
t1[0] = "MOUNT"
self.DISMOUNT = 1
t1[1] = "DISMOUNT"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.DODO_BIRD = "dodo_bird"
t4.dodo_bird = "DODO_BIRD"
self2.DINO = "dino"
t4.dino = "DINO"
self2.ELK = "elk"
t4.elk = "ELK"
self2.TINKER = "tinker"
t4.tinker = "TINKER"
self2.IRON_TINKER = "iron_tinker"
t4.iron_tinker = "IRON_TINKER"
self2.EMERALD_TINKER = "emerald_tinker"
t4.emerald_tinker = "EMERALD_TINKER"
self2.DIAMOND_TINKER = "diamond_tinker"
t4.diamond_tinker = "DIAMOND_TINKER"
self2.VOID_TINKER = "void_tinker"
t4.void_tinker = "VOID_TINKER"
self2.FISH_TANK_TINKER = "fish_tank_tinker"
t4.fish_tank_tinker = "FISH_TANK_TINKER"
self2.FISH_TANK_IRON_TINKER = "fish_tank_iron_tinker"
t4.fish_tank_iron_tinker = "FISH_TANK_IRON_TINKER"
self2.FISH_TANK_EMERALD_TINKER = "fish_tank_emerald_tinker"
t4.fish_tank_emerald_tinker = "FISH_TANK_EMERALD_TINKER"
self2.FISH_TANK_DIAMOND_TINKER = "fish_tank_diamond_tinker"
t4.fish_tank_diamond_tinker = "FISH_TANK_DIAMOND_TINKER"
self2.FISH_TANK_VOID_TINKER = "fish_tank_void_tinker"
t4.fish_tank_void_tinker = "FISH_TANK_VOID_TINKER"
self2.CHAMELEON = "chameleon"
t4.chameleon = "CHAMELEON"
self2.TURKEY = "turkey"
t4.turkey = "TURKEY"

return {
    MountUsedActionType = self,
    MountType = self2
}
