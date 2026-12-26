-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LIFESTEAL_ENCHANT = "lifesteal_enchant"
t1.lifesteal_enchant = "LIFESTEAL_ENCHANT"
self.REGEN = "regen"
t1.regen = "REGEN"
self.SEAHORSE = "seahorse"
t1.seahorse = "SEAHORSE"
self.SLIME = "SLIME"
t1.SLIME = "SLIME"
self.WAND = "WAND"
t1.WAND = "WAND"
self.CONSUME_SOUL = "consume_soul"
t1.consume_soul = "CONSUME_SOUL"
self.CHAIN_HEAL = "chain_heal"
t1.chain_heal = "CHAIN_HEAL"
self.LIFE_FORCE = "life_force"
t1.life_force = "LIFE_FORCE"
self.SUMMONED_SPIRIT = "summoned_spirit"
t1.summoned_spirit = "SUMMONED_SPIRIT"
self.TEARBLOOM_BUFF = "tearbloom_buff"
t1.tearbloom_buff = "TEARBLOOM_BUFF"
self.CUSTOM_KIT_ABILITY = "custom_kit_ability"
t1.custom_kit_ability = "CUSTOM_KIT_ABILITY"
self.HEALING_RAIN = "healing_rain"
t1.healing_rain = "HEALING_RAIN"

return {
    HealType = self
}
