-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = "default"
t1.default = "DEFAULT"
self.VOID_SKYBOX = "void_skybox"
t1.void_skybox = "VOID_SKYBOX"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.DEFAULT = "default"
t4.default = "DEFAULT"
self2.S10_LOBBY_MUSIC = "s10_lobby_music"
t4.s10_lobby_music = "S10_LOBBY_MUSIC"
self2.VOID_MUSIC = "void_music"
t4.void_music = "VOID_MUSIC"

return {
    ClanHqSkyboxType = self,
    ClanHqBackgroundMusicType = self2
}
