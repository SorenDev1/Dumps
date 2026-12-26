-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    EmoteDisplayMeta = {
        [RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteDisplayType.IMAGE_DEFAULT] = {
            soundsOnBegin = {
                {
                    sound = GameSound.EMOTE_OPEN
                }
            },
            soundsOnEnd = {
                {
                    sound = GameSound.EMOTE_CLOSE
                }
            },
            animation = {
                looped = false,
                type = AnimationType.RAVEN_THROW
            }
        }
    }
}
