-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    ArmorTrimEffectMeta = {
        [ArmorTrimEffectType.DEFAULT] = {
            name = "Default"
        },
        [ArmorTrimEffectType.FIRE_WARM] = {
            name = "Fire"
        },
        [ArmorTrimEffectType.FIRE_COOL] = {
            name = "Ice Flame"
        },
        [ArmorTrimEffectType.FIRE_BLACK] = {
            name = "Black Flame",
            unlockable = true,
            image = images.ui.armor_trim.fire_black_image
        },
        [ArmorTrimEffectType.FIRE_PURPLE] = {
            name = "Void Flame",
            unlockable = true,
            image = images.ui.armor_trim.fire_purple_image
        },
        [ArmorTrimEffectType.FIRE_RED] = {
            name = "Hellfire Flame",
            unlockable = true,
            image = images.ui.armor_trim.fire_red_image
        },
        [ArmorTrimEffectType.FROSTY] = {
            name = "Frosty"
        },
        [ArmorTrimEffectType.VOID] = {
            name = "Void"
        },
        [ArmorTrimEffectType.SPIRIT] = {
            name = "Spirit"
        },
        [ArmorTrimEffectType.BAT] = {
            name = "Bat"
        },
        [ArmorTrimEffectType.PHOENIX] = {
            name = "Phoenix"
        },
        [ArmorTrimEffectType.ANNIVERSARY] = {
            name = "Anniversary",
            unlockable = true,
            image = images.events.anniversary.anniversary_image
        }
    }
}
