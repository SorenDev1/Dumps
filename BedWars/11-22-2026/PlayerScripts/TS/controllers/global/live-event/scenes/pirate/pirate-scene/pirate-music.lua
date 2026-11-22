-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    PirateMusic = {
        name = "music",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 10
            -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), PirateSceneTimestamps (copy), GameSound (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.ShipReappears then
                return nil
            end

            if not p2:get("musicTrack") then
                p2:set("musicTrack", AudioManager:playAudioPlayer(GameSound.PIRATE_EVENT_MUSIC, {
                    bus = BedWarsAudioBuses.MATCH_MUSIC
                }))
            end

            local musicTrack = p2:get("musicTrack")

            if not musicTrack then
                return
            end

            local v1 = p1.elapsedEventTime - PirateSceneTimestamps.ShipReappears

            if math.abs(musicTrack.TimePosition - v1) > 0.25 then
                musicTrack.TimePosition = v1
            end
        end
    }
}
