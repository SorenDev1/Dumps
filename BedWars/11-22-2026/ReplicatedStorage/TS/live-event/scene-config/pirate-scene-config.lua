-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    pirateSceneConfig = {
        sceneName = "pirate scene",
        timeConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "live-event-system").TimeConfig.betweenDates({
            startDate = DateTime.fromUniversalTime(2022, 8, 26, 20, 0, 0),
            endDate = DateTime.fromUniversalTime(2022, 8, 26, 20, 3, 0)
        }),
        preload = {
            sounds = {
                GameSound.BLUNDERBUSS_SHOOT,
                GameSound.PIRATE_EVENT_FIRST_ENTRY,
                GameSound.PIRATE_EVENT_MOTHERSHIP,
                GameSound.PIRATE_EVENT_MUSIC,
                GameSound.PIRATE_EVENT_THUNDER,
                GameSound.PIRATE_EVENT_SHIP_CRASH,
                GameSound.PIRATE_EVENT_SHIP_CREAK
            }
        }
    }
}
