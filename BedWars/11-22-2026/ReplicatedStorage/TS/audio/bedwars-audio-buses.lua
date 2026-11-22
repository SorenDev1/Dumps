-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local v1 = AudioManager:createChildBus("BedWars.LobbyMusic", AudioCategory.MUSIC)
local v2 = AudioManager:createChildBus("BedWars.MatchMusic", AudioCategory.MUSIC)

return {
    BedWarsAudioBuses = {
        LOBBY_MUSIC = v1,
        MATCH_MUSIC = v2,
        EMOTE_MUSIC = AudioManager:createChildBus("BedWars.EmoteMusic", AudioCategory.COSMETICS),
        RAIN = AudioManager:createChildBus("BedWars.Rain", AudioCategory.AMBIENCE),
        WINTER_AMBIENCE = AudioManager:createChildBus("BedWars.WinterAmbience", AudioCategory.AMBIENCE),
        WINTER_MUSIC = AudioManager:createChildBus("BedWars.WinterMusic", v2)
    }
}
