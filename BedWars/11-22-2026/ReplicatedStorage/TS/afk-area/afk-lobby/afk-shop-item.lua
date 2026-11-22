-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.AFK_CRATE = "afk_crate"
t1.afk_crate = "AFK_CRATE"
self.MINI_POTION = "mini_potion"
t1.mini_potion = "MINI_POTION"
self.BIG_POTION = "big_potion"
t1.big_potion = "BIG_POTION"
self.MINI_COPTER = "mini_copter"
t1.mini_copter = "MINI_COPTER"
self.PILLOW = "pillow"
t1.pillow = "PILLOW"
self.KING_OF_AFK_TITLE = "king_of_afk_title"
t1.king_of_afk_title = "KING_OF_AFK_TITLE"
self.YAWN_EMOTE = "yawn_emote"
t1.yawn_emote = "YAWN_EMOTE"
self.PILLOW_SMASH_EMOTE = "pillow_smash_emote"
t1.pillow_smash_emote = "PILLOW_SMASH_EMOTE"
self.BRB_SIGN = "brb_sign"
t1.brb_sign = "BRB_SIGN"
self.AFK_EMOTE = "afk_emote"
t1.afk_emote = "AFK_EMOTE"
self.SLEEP_EMOTE = "sleep_potion"
t1.sleep_potion = "SLEEP_EMOTE"
self.BRB_EMOTE = "brb_emote"
t1.brb_emote = "BRB_EMOTE"
self.PILLOW_KILL_EFFECT = "pillow_kill_effect"
t1.pillow_kill_effect = "PILLOW_KILL_EFFECT"
self.PILLOW_BED_BREAK_EFFECT = "pillow_bed_break_effect"
t1.pillow_bed_break_effect = "PILLOW_BED_BREAK_EFFECT"

return {
    AfkShopItem = self
}
