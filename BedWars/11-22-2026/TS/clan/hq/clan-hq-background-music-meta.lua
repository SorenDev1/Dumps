-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClanHqBackgroundMusicType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types").ClanHqBackgroundMusicType
local t1 = {
    [ClanHqBackgroundMusicType.DEFAULT] = {
        title = "Lobby Music (Default)",
        soundId = GameSound.LOBBY_MUSIC
    },
    [ClanHqBackgroundMusicType.S10_LOBBY_MUSIC] = {
        title = "Season X Lobby Music",
        soundId = GameSound.LOBBY_MUSIC_HEAVEN
    },
    [ClanHqBackgroundMusicType.VOID_MUSIC] = {
        title = "Void Music",
        soundId = GameSound.VOID_THEME_SONG
    }
}

return {
    getClanHqBackgroundMusicMeta = function(p1) -- getClanHqBackgroundMusicMeta | line: 19
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    ClanHqBackgroundMusicMeta = t1
}
