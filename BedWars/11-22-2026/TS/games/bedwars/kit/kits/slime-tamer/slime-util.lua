-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IDLE = 0
t1[0] = "IDLE"
self.CHANGING_PLAYER = 1
t1[1] = "CHANGING_PLAYER"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.HEALING = 0
t4[0] = "HEALING"
self2.VOID = 1
t4[1] = "VOID"
self2.STICKY = 2
t4[2] = "STICKY"
self2.FROSTY = 3
t4[3] = "FROSTY"

return {
    SLIME_CHANGE_PLAYER_DURATION = 1,
    HEAL_SLIME_INTERVAL_SECONDS = 2.5,
    SlimeState = self,
    SlimeType = self2,
    SlimeMeta = {
        [self2.HEALING] = {
            name = "Blessed Slime",
            minBuffPercent = 0.05,
            maxBuffPercent = 0.1,
            description = "Restores teammate's missing health every " .. tostring(2.5) .. " seconds.",
            image = images.kits.slime_tamer.healing_image,
            color = Color3.fromRGB(232, 214, 56),
            okSound = GameSound.SLIME_OK_1,
            alertSound = GameSound.SLIME_ALERT_1,
            directSound = GameSound.SLIME_DIRECT_1,
            buffDescription = "Percent missing health restored every " .. tostring(2.5) .. " seconds.",
            statusEffect = StatusEffectType.SLIME_BUFF_HEALING
        },
        [self2.VOID] = {
            name = "Void Slime",
            description = "Boosts damage of the teammate it is following.",
            minBuffPercent = 0.05,
            maxBuffPercent = 0.15,
            buffDescription = "Percent damage boost",
            image = images.kits.slime_tamer.void_placeholder_icon,
            color = Color3.fromRGB(204, 102, 219),
            okSound = GameSound.SLIME_OK_2,
            alertSound = GameSound.SLIME_ALERT_2,
            directSound = GameSound.SLIME_DIRECT_2,
            statusEffect = StatusEffectType.SLIME_BUFF_VOID
        },
        [self2.STICKY] = {
            name = "Sticky Slime",
            description = "Attracts nearby resources with a chance to duplicate them.",
            minBuffPercent = 0.04,
            maxBuffPercent = 0.25,
            buffDescription = "Chance to duplicate",
            color = Color3.fromRGB(56, 209, 79),
            image = images.kits.slime_tamer.slime_buff_sticky_image,
            okSound = GameSound.SLIME_OK_3,
            alertSound = GameSound.SLIME_ALERT_3,
            directSound = GameSound.SLIME_DIRECT_3,
            statusEffect = StatusEffectType.SLIME_BUFF_STICKY
        },
        [self2.FROSTY] = {
            name = "Frosty Slime",
            description = "Slows the movement speed of enemies hit by its teammate.",
            minBuffPercent = 0.1,
            maxBuffPercent = 0.3,
            buffDescription = "Enemy movement speed reduction",
            color = Color3.fromRGB(97, 204, 232),
            image = images.kits.slime_tamer.frosty_slime_image,
            okSound = GameSound.SLIME_OK_4,
            alertSound = GameSound.SLIME_ALERT_4,
            directSound = GameSound.SLIME_DIRECT_4,
            statusEffect = StatusEffectType.SLIME_BUFF_FROSTY
        }
    }
}
