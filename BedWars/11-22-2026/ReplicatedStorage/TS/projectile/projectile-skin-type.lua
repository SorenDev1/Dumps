-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MUMMY_LASSO = "lasso_mummy"
t1.lasso_mummy = "MUMMY_LASSO"
self.WRANGLER_REINDEER_LASSO = "lasso_wrangler_reindeer_lassy"
t1.lasso_wrangler_reindeer_lassy = "WRANGLER_REINDEER_LASSO"
self.GOLD_VICTORIOUS_TRITON = "gold_victorious_triton"
t1.gold_victorious_triton = "GOLD_VICTORIOUS_TRITON"
self.PLATINUM_VICTORIOUS_TRITON = "platinum_victorious_triton"
t1.platinum_victorious_triton = "PLATINUM_VICTORIOUS_TRITON"
self.DIAMOND_VICTORIOUS_TRITON = "diamond_victorious_triton"
t1.diamond_victorious_triton = "DIAMOND_VICTORIOUS_TRITON"
self.EMERALD_VICTORIOUS_TRITON = "emerald_victorious_triton"
t1.emerald_victorious_triton = "EMERALD_VICTORIOUS_TRITON"
self.NIGHTMARE_VICTORIOUS_TRITON = "nightmare_victorious_triton"
t1.nightmare_victorious_triton = "NIGHTMARE_VICTORIOUS_TRITON"
self.UMA_EASTER_ATTACK_SPIRIT = "uma_easter_attack_spirit"
t1.uma_easter_attack_spirit = "UMA_EASTER_ATTACK_SPIRIT"
self.UMA_EASTER_HEAL_SPIRIT = "uma_easter_heal_spirit"
t1.uma_easter_heal_spirit = "UMA_EASTER_HEAL_SPIRIT"
self.LIFEGUARD_LASSO = "lasso_lifeguard"
t1.lasso_lifeguard = "LIFEGUARD_LASSO"
self.DEMON_TRITON = "demon_triton"
t1.demon_triton = "DEMON_TRITON"
self.SPIRIT_AGNI_CLUSTER_BOMB = "spirit_agni_cluster_bomb"
t1.spirit_agni_cluster_bomb = "SPIRIT_AGNI_CLUSTER_BOMB"
self.GHOST_CHROMA = "ghost_chroma"
t1.ghost_chroma = "GHOST_CHROMA"

return {
    ProjectileSkin = self
}
