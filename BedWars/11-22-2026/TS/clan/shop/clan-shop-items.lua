-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LEVEL_UP_CRATE = "level_up_crate"
t1.level_up_crate = "LEVEL_UP_CRATE"
self.BED_COIN_200 = "bed_coin_200"
t1.bed_coin_200 = "BED_COIN_200"
self.BED_COIN_300 = "bed_coin_300"
t1.bed_coin_300 = "BED_COIN_300"
self.VOID_SKYBOX = "void_skybox"
t1.void_skybox = "VOID_SKYBOX"
self.S10_LOBBY_MUSIC = "s10_lobby_music"
t1.s10_lobby_music = "S10_LOBBY_MUSIC"
self.VOID_MUSIC = "void_music"
t1.void_music = "VOID_MUSIC"
self.GOLD_CLAN_BORDER = "gold_clan_border"
t1.gold_clan_border = "GOLD_CLAN_BORDER"
self.SILVER_CLAN_BORDER = "silver_clan_border"
t1.silver_clan_border = "SILVER_CLAN_BORDER"

return {
    ClanShopItem = self
}
