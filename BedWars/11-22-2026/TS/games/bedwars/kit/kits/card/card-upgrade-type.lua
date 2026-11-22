-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CARD_COUNT_INCREASE_I = "card_count_increase_1"
t1.card_count_increase_1 = "CARD_COUNT_INCREASE_I"
self.CARD_COUNT_INCREASE_II = "card_count_increase_2"
t1.card_count_increase_2 = "CARD_COUNT_INCREASE_II"
self.DAMAGE_INCREASE_I = "damage_increase_1"
t1.damage_increase_1 = "DAMAGE_INCREASE_I"
self.DAMAGE_INCREASE_II = "damage_increase_2"
t1.damage_increase_2 = "DAMAGE_INCREASE_II"
self.SPEED_INCREASE = "speed_increase"
t1.speed_increase = "SPEED_INCREASE"
self.FIRE = "fire"
t1.fire = "FIRE"
self.CRITICAL_HIT = "critical_hit"
t1.critical_hit = "CRITICAL_HIT"
self.LIFE_STEAL = "life_steal"
t1.life_steal = "LIFE_STEAL"
self.KNOCKBACK = "knockback"
t1.knockback = "KNOCKBACK"
self.EXPLOSION = "explosion"
t1.explosion = "EXPLOSION"
self.OVERSIZED = "oversized"
t1.oversized = "OVERSIZED"
self.MINISIZED = "minisized"
t1.minisized = "MINISIZED"
self.SPEED_INCREASE_II = "speed_increase_2"
t1.speed_increase_2 = "SPEED_INCREASE_II"
self.MOONLIT = "moonlit"
t1.moonlit = "MOONLIT"
self.ELECTRIFYING_I = "electrifying_1"
t1.electrifying_1 = "ELECTRIFYING_I"
self.ELECTRIFYING_II = "electrifying_2"
t1.electrifying_2 = "ELECTRIFYING_II"
self.STICKY = "sticky"
t1.sticky = "STICKY"
self.DECAY = "decay"
t1.decay = "DECAY"
self.POISONOUS = "poisonous"
t1.poisonous = "POISONOUS"
self.VOLLEY = "volley"
t1.volley = "VOLLEY"
self.JACK_OF_ALL_TRADES = "jack_of_all_trades"
t1.jack_of_all_trades = "JACK_OF_ALL_TRADES"

return {
    CardUpgradeType = self
}
