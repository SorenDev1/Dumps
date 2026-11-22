-- https://lua.expert

local GameSound = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SWITCHING_TRACKS = "switching_tracks"
t1.switching_tracks = "SWITCHING_TRACKS"
self.GOING_TO_SILENCE = "going_to_silence"
t1.going_to_silence = "GOING_TO_SILENCE"

return {
    GameMusicAction = self,
    GameMusicConfig = {
        EARLY_GAME_PLAYLIST = {
            {
                soundId = GameSound.MATCH_MUSIC_EARLY
            }
        },
        LATE_GAME_PLAYLIST = {
            {
                soundId = GameSound.MATCH_MUSIC_LATE
            }
        }
    }
}
