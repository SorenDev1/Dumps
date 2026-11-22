-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GHOST = "ghost"
t1.ghost = "GHOST"
self.ALCHEMIST_INGREDIENTS = "alchemist_ingedients"
t1.alchemist_ingedients = "ALCHEMIST_INGREDIENTS"
self.HIDDEN_METAL = "hidden_metal"
t1.hidden_metal = "HIDDEN_METAL"
self.STARS = "stars"
t1.stars = "STARS"
self.FLAG = "flag"
t1.flag = "FLAG"
self.JAILOR_SOUL = "jailor_soul"
t1.jailor_soul = "JAILOR_SOUL"
self.MURDER_COIN = "murder_coin"
t1.murder_coin = "MURDER_COIN"
self.SHADOW_COIN = "shadow_coin"
t1.shadow_coin = "SHADOW_COIN"
self.ALCHEMY_CRYSTAL = "alchemy_crystal"
t1.alchemy_crystal = "ALCHEMY_CRYSTAL"
self.SPIRIT_GARDENER_SEEDS = "spirit_gardener_seeds"
t1.spirit_gardener_seeds = "SPIRIT_GARDENER_SEEDS"
self.TEARBLOOM_SEED = "tearbloom_seed"
t1.tearbloom_seed = "TEARBLOOM_SEED"
self.SOULVINE_SEED = "soulvine_seed"
t1.soulvine_seed = "SOULVINE_SEED"
self.CRYSTALHEART_SEED = "crystalheart_seed"
t1.crystalheart_seed = "CRYSTALHEART_SEED"
self.SPIRIT_GARDENER_ENERGY = "spirit_gardener_energy"
t1.spirit_gardener_energy = "SPIRIT_GARDENER_ENERGY"
self.FOREST_ENVIRONMENT_PLANT = "forest_environment_plant"
t1.forest_environment_plant = "FOREST_ENVIRONMENT_PLANT"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

return {
    CollectableEntityType = t4
}
