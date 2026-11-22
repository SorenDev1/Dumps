-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    WinEffectMeta = {
        [WinEffectType.NONE] = {
            name = "None"
        },
        [WinEffectType.JUGGERNAUT_BARBARIAN] = {
            name = "Juggernaut Barbarian",
            image = images.locker.win_effects.juggernaut_barbarian.juggernaut_barbarian_image
        },
        [WinEffectType.TRAIN] = {
            name = "Choo Choo Champion",
            image = images.locker.win_effects.train.train_win_effect
        },
        [WinEffectType.SPIRIT_ASSASSIN] = {
            name = "Haunted Spirit Assassin",
            image = images.locker.win_effects.spirit_assassin.spirit_assassin_win_effect_image
        },
        [WinEffectType.GRIM_REAPER] = {
            name = "Grim Reaper",
            image = images.locker.win_effects.grim_reaper.grim_reaper_win_effect_image
        },
        [WinEffectType.STATUE_OF_TRIUMPH] = {
            name = "Divine Triumph",
            image = images.locker.win_effects.statue_of_triumph.statue_of_triumph_image
        },
        [WinEffectType.SPIRIT_BLOSSOM] = {
            name = "Spirit Blossom",
            image = images.locker.win_effects.spirit_blossom.spirit_blossom_image
        },
        [WinEffectType.DRAGON_RIDER] = {
            name = "Dragon Rider",
            image = images.locker.win_effects.dragon_rider.dragon_rider_image
        },
        [WinEffectType.DUST_DEVIL] = {
            name = "Dust Devil",
            image = images.locker.win_effects.dust_devil.dust_devil_image
        },
        [WinEffectType.ANGEL_WINGS] = {
            name = "Angel Wings",
            image = images.locker.win_effects.angel_wings.angel_wings_win_effect_icon
        },
        [WinEffectType.OWL] = {
            name = "Spirit Owl",
            image = BedwarsImageId.OWL_WIN_EFFECT_RENDER
        },
        [WinEffectType.MEGA_BLOCK] = {
            name = "Mega Block",
            image = BedwarsImageId.MEGA_BLOCK_WIN_EFFECT_RENDER
        },
        [WinEffectType.SNOWBOARDER] = {
            name = "Snowboarder Win Effect",
            image = images.locker.win_effects.snowboarder.snowboarder_image
        },
        [WinEffectType.SNOW_BALL_RIDER] = {
            name = "Snowball Rider Win Effect",
            image = images.locker.win_effects.snowball.snowball_win_effect_image
        }
    }
}
