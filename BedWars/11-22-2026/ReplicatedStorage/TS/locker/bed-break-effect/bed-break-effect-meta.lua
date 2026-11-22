-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    BedBreakEffectMeta = {
        [BedBreakEffectType.NONE] = {
            name = "None"
        },
        [BedBreakEffectType.METEOR] = {
            name = "Meteor",
            image = images.locker.bed_break_effects.meteor.meteor_image
        },
        [BedBreakEffectType.LIGHTNING_STRIKE] = {
            name = "Lightning Strike",
            image = images.locker.bed_break_effects.lightning_strike.lightning_strike_image
        },
        [BedBreakEffectType.VOID_PORTAL] = {
            name = "Event Horizon",
            image = images.locker.bed_break_effects.void_portal.void_portal_image
        },
        [BedBreakEffectType.CRYSTALLIZE] = {
            name = "Crystallized",
            image = images.locker.bed_break_effects.crystallize.crystallize_image
        },
        [BedBreakEffectType.GHOSTIFY] = {
            name = "Ghostify",
            image = images.locker.bed_break_effects.ghostify.ghostify_image
        },
        [BedBreakEffectType.FIREWOOD] = {
            name = "Firewood",
            image = images.locker.bed_break_effects.firewood.firewood_image
        },
        [BedBreakEffectType.CUBE_SPLIT] = {
            name = "Cube Split",
            image = BedwarsImageId.CUBE_SPLIT_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.BUTTERFLY_SWARM] = {
            name = "Butterfly Swarm",
            image = BedwarsImageId.BUTTERFLY_SWARM_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.PET] = {
            name = "Pet Bed",
            image = BedwarsImageId.PET_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.SNAKE] = {
            name = "Snake",
            image = images.locker.bed_break_effects.lny_2025_golden_snake.lny_2025_golden_snake_bed_break_effect_image
        },
        [BedBreakEffectType.UFO] = {
            name = "UFO",
            image = images.locker.bed_break_effects.ufo.ufo_image,
            preview = {
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [BedBreakEffectType.SARCOPHAGUS] = {
            name = "Sarcophagus",
            image = images.locker.bed_break_effects.sarcophagus_image_2.sarcophagus_image_2
        },
        [BedBreakEffectType.CONFETTI] = {
            name = "Confetti",
            image = BedwarsImageId.CONFETTI_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.FROZEN] = {
            name = "Frozen",
            image = BedwarsImageId.FROST_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.BUTTERFLY_EXPLOSION] = {
            name = "Butterfly Explosion",
            image = BedwarsImageId.AERY_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.ELECTROCUTED] = {
            name = "Electrocuted",
            image = BedwarsImageId.ELEKTRA_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.JELLYFISH] = {
            name = "Jellyfish",
            image = BedwarsImageId.JELLYFISH_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.DRAGON_INCINERATE] = {
            name = "Dragon Incinerate",
            image = BedwarsImageId.DRAGON_INCINERATE_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.PILLOW] = {
            name = "Pillow",
            image = images.locker.bed_break_effects.pillow.pillow_bed_break_effect_image
        },
        [BedBreakEffectType.BAT] = {
            name = "Bat-Splode",
            image = images.locker.bed_break_effects.bat.bat_bed_break_effect_image
        },
        [BedBreakEffectType.CENTIPEDE] = {
            name = "Centipede",
            image = images.locker.bed_break_effects.centipede.centipede_image
        },
        [BedBreakEffectType.SNOWBALL] = {
            name = "Snowball",
            image = images.locker.bed_break_effects.snowball.snowball_image
        },
        [BedBreakEffectType.ROSE] = {
            name = "Rose",
            image = images.locker.bed_break_effects.rose.rose_image
        },
        [BedBreakEffectType.FIREWORK] = {
            name = "Firework",
            image = images.locker.bed_break_effects.firework.firework_image
        },
        [BedBreakEffectType.VOID_CREATURES] = {
            name = "Void Creature",
            image = images.locker.bed_break_effects.match_event.match_event_bed_break_effect_image
        },
        [BedBreakEffectType.POP] = {
            name = "Pop",
            image = BedwarsImageId.POP_BED_BREAK_EFFECT_RENDER
        },
        [BedBreakEffectType.BALLOONS] = {
            name = "Float Away",
            image = images.locker.bed_break_effects.balloons.balloons_image
        },
        [BedBreakEffectType.FLOWER_SPLOSION] = {
            name = "Flower-Splosion",
            image = images.locker.bed_break_effects.flower_splosion.flower_splosion_bed_break_effect_image
        }
    }
}
