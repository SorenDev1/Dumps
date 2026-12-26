-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    KillEffectMeta = {
        [KillEffectType.NONE] = {
            name = "None"
        },
        [KillEffectType.EXPLODE] = {
            name = "Explode"
        },
        [KillEffectType.SHARK] = {
            name = "Shark Bite",
            image = BedwarsImageId.SHARK_BITE_KILL_EFFECT_RENDER,
            preview = {
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [KillEffectType.STATUE] = {
            name = "Statue"
        },
        [KillEffectType.CONFETTI] = {
            name = "Confetti"
        },
        [KillEffectType.ASCEND] = {
            name = "Ascend"
        },
        [KillEffectType.HEART] = {
            name = "Heart"
        },
        [KillEffectType.NUKE] = {
            name = "Nuke"
        },
        [KillEffectType.JELLY] = {
            name = "Jelly",
            image = images.locker.kill_effects.gumdrop_bounce_pad.gumdrop_bounce_pad_kill_effect_image
        },
        [KillEffectType.BLIMP] = {
            name = "Blimp",
            image = images.locker.kill_effects.blimp.blimp_image,
            preview = {
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [KillEffectType.GIFT] = {
            name = "Gift",
            image = images.locker.kill_effects.blind_box.blind_box_kill_effect_image
        },
        [KillEffectType.SNOWMAN] = {
            name = "Snowman",
            image = images.locker.kill_effects.snowman.snowman_image
        },
        [KillEffectType.ABDUCTION] = {
            name = "Abduction",
            image = images.locker.kill_effects.abduction.abduction_image,
            preview = {
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [KillEffectType.COFFIN] = {
            name = "Coffin",
            image = images.locker.kill_effects.coffin.coffin_image
        },
        [KillEffectType.LANTERN] = {
            name = "Lantern",
            image = images.locker.kill_effects.lantern.lantern_image
        },
        [KillEffectType.ROCKET] = {
            name = "Rocket",
            image = images.locker.kill_effects.rocket.rocket_image,
            preview = {
                offset = Vector3.new(0, 3, 0)
            }
        },
        [KillEffectType.BIRD] = {
            name = "Bird",
            image = images.locker.kill_effects.bird.bird_image
        },
        [KillEffectType.BLACKHOLE] = {
            name = "Blackhole",
            image = images.locker.kill_effects.blackhole_bomb.blackhole_bomb_kill_effect_image
        },
        [KillEffectType.GLITCH] = {
            name = "Glitch",
            image = images.locker.kill_effects.glitch.glitch_image
        },
        [KillEffectType.LIFE_RING] = {
            name = "Life Ring",
            image = images.locker.kill_effects.life_ring.life_ring_image
        },
        [KillEffectType.BEACH_BALL] = {
            name = "Beach Ball",
            image = images.locker.kill_effects.beach_ball.beach_ball_image
        },
        [KillEffectType.PIRATE_SHIP_ATTACK] = {
            name = "Pirate Ship Attack",
            image = images.locker.kill_effects.pirate_ship_attack.pirate_ship_attack_image
        },
        [KillEffectType.GHOST] = {
            name = "Ghost",
            image = images.locker.kill_effects.ghost.davey_ghost_kill_effect_image
        },
        [KillEffectType.KNIFE_RAIN] = {
            name = "Knife Rain",
            image = images.locker.kill_effects.knife_rain.knife_rain_kill_effect_image
        },
        [KillEffectType.MIRROR] = {
            name = "Mirror Dimension",
            image = BedwarsImageId.MIRROR_KILL_EFFECT
        },
        [KillEffectType.BUTTERFLY] = {
            name = "Spirit Orbs Attack",
            image = images.locker.kill_effects.butterfly.butterfly_image
        },
        [KillEffectType.GRAVESTONE] = {
            name = "Gravestone",
            image = images.locker.kill_effects.gravestone.gravestone_image,
            preview = {
                floorVisible = true
            }
        },
        [KillEffectType.RIBBON] = {
            name = "Wrapped Up"
        },
        [KillEffectType.SNOWBALL] = {
            name = "Snowball Fight",
            image = images.locker.kill_effects.snowball.snowball_kill_effect_image
        },
        [KillEffectType.ICE_BLOCK] = {
            name = "Ice Block"
        },
        [KillEffectType.FIREWORK] = {
            name = "Firework"
        },
        [KillEffectType.RAVE] = {
            name = "Rave",
            image = images.locker.kill_effects.rave.rave_image
        },
        [KillEffectType.ATOMIC] = {
            name = "Atomic",
            image = images.locker.kill_effects.atomic.atomic_image
        },
        [KillEffectType.SWORD] = {
            name = "Luminous Sword",
            image = images.locker.kill_effects.sword.sword_image
        },
        [KillEffectType.BOXING_GLOVE] = {
            name = "Boxing Glove",
            image = images.locker.kill_effects.boxing_glove.boxing_glove_image
        },
        [KillEffectType.BUBBLES] = {
            name = "Bubbles",
            image = images.locker.kill_effects.bubbles.bubbles_image
        },
        [KillEffectType.STARS] = {
            name = "Stars",
            image = images.locker.kill_effects.stars.stars_kill_effect_image
        },
        [KillEffectType.SKULL_DROP] = {
            name = "Skull Drop",
            image = ""
        },
        [KillEffectType.RAGE_BLADE] = {
            name = "Rage Blade",
            image = images.locker.kill_effects.rage_blade.rage_blade_image
        },
        [KillEffectType.SOUL_LEAVE] = {
            name = "Soul Leave",
            image = images.locker.kill_effects.soul_leave.soul_leave_image
        },
        [KillEffectType.SKELETON] = {
            name = "Skeleton",
            image = images.locker.kill_effects.skeleton.skeleton_kill_effect_image
        },
        [KillEffectType.GIANT_GLOVE] = {
            name = "Giant Glove",
            image = images.locker.kill_effects.giant_glove.giant_glove_image,
            preview = {
                offset = Vector3.new(0, 0.5, 0)
            }
        },
        [KillEffectType.BROOM] = {
            name = "Broom Sweep",
            image = images.locker.kill_effects.broom.broom_image
        },
        [KillEffectType.PORTAL] = {
            name = "Portal",
            image = images.locker.kill_effects.portal.portal_image
        },
        [KillEffectType.PENGUIN_CRUSH] = {
            name = "Penguin Crush",
            image = images.locker.kill_effects.penguin_crush.penguin_crush_kill_effect_image
        },
        [KillEffectType.ELK] = {
            name = "Antler Strike",
            image = BedwarsImageId.ELK_KILL_EFFECT
        },
        [KillEffectType.SPIRIT_ASSASSIN] = {
            name = "Dragged Under",
            image = images.locker.kill_effects.spirit_assassin.spirit_assassin_kill_effect_image,
            preview = {
                floorVisible = true,
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [KillEffectType.LUNAR_DRAGON] = {
            name = "Lunar Dragon",
            image = images.locker.kill_effects.lunar_dragon.lunar_dragon_image
        },
        [KillEffectType.BLASTING_OFF] = {
            name = "Blasting Off Again",
            image = images.locker.kill_effects.blasting_off.blasting_off_image
        },
        [KillEffectType.TOILET] = {
            name = "Toilet Flush",
            image = images.locker.kill_effects.toilet.toilet_image,
            preview = {
                offset = Vector3.new(0, 0.5, 0),
                customAngle = CFrame.Angles(0, 4.101523742186674, 0)
            }
        },
        [KillEffectType.BLESSED_HEAVEN] = {
            name = "Blessed Heaven",
            image = images.locker.kill_effects.blessed_heaven.blessed_heaven_image
        },
        [KillEffectType.FLOAT_AWAY] = {
            name = "Float Away",
            image = images.locker.kill_effects.float_away.float_away_image
        },
        [KillEffectType.JUDGEMENT_DAY] = {
            name = "Judgement Day",
            image = images.locker.kill_effects.judgement_day.judgement_day_image
        },
        [KillEffectType.SUMMER_PET_DANCE] = {
            name = "Summer Pet Dance",
            image = images.locker.kill_effects.summer_pet_dance.summer_pet_dance_image
        },
        [KillEffectType.DISMANTLE] = {
            name = "Dismantling Slash",
            image = images.locker.kill_effects.dismantle.dismantle_image
        },
        [KillEffectType.RAVEN_EXPLOSION] = {
            name = "Dark Omen",
            image = images.locker.kill_effects.raven_explosion.raven_explosion_kill_effect_image
        },
        [KillEffectType.ALCHEMY_CIRCLE] = {
            name = "Transmutation",
            image = images.locker.kill_effects.alchemy_circle.alchemy_circle_image
        },
        [KillEffectType.WEBBED_UP] = {
            name = "Webbed Up",
            image = images.locker.kill_effects.webbed_up.webbed_up_image
        },
        [KillEffectType.GINGERBREADDED] = {
            name = "Gingerbread Man",
            image = images.locker.kill_effects.gingerbreadded.gingerbreadded_image
        },
        [KillEffectType.SNOWGLOBE] = {
            name = "Snowglobe",
            image = images.locker.kill_effects.snowglobe.snowglobe_image
        },
        [KillEffectType.TUCK_IN] = {
            name = "Tuck In",
            image = BedwarsImageId.TUCK_INTO_BED_KILL_EFFECT_RENDER,
            preview = {
                customAngle = CFrame.Angles(0, 0.6108652381980153, 0)
            }
        },
        [KillEffectType.DYNAMITE] = {
            name = "Dynamite",
            image = images.locker.kill_effects.dynamite.dynamite_image
        },
        [KillEffectType.PAPER] = {
            name = "Paperize",
            image = BedwarsImageId.PAPER_KILL_EFFECT_RENDER
        },
        [KillEffectType.YUZI_BLADE_STORM] = {
            name = "Yuzi Blade Storm",
            image = images.locker.kill_effects.yuzi_blade_storm.yuzi_blade_storm_image
        },
        [KillEffectType.SARCOPHAGUS] = {
            name = "Sarcophagus",
            image = images.locker.kill_effects.sarcophagus.sarcophagus_image,
            preview = {
                customAngle = CFrame.Angles(0, 0.6108652381980153, 0)
            }
        },
        [KillEffectType.MUMMY] = {
            name = "Mummy",
            image = BedwarsImageId.MUMMY_KILL_EFFECT_RENDER
        },
        [KillEffectType.GENIE_LAMP] = {
            name = "Genie Lamp",
            image = BedwarsImageId.GENIE_LAMP_KILL_EFFECT_RENDER
        },
        [KillEffectType.PILLOW_KILL_EFFECT] = {
            name = "Pillow",
            image = images.locker.kill_effects.pillow.pillow_kill_effect_image
        },
        [KillEffectType.FROZEN] = {
            name = "Frozen",
            image = BedwarsImageId.FROZEN_KILL_EFFECT_RENDER
        },
        [KillEffectType.BUTTERFLY_EXPLOSION] = {
            name = "Butterfly Explosion",
            image = BedwarsImageId.BUTTERFLY_EXPLOSION_KILL_EFFECT_RENDER
        },
        [KillEffectType.ELECTROCUTED] = {
            name = "Electrocuted",
            image = BedwarsImageId.ELECTROCUTED_KILL_EFFECT_RENDER
        },
        [KillEffectType.JELLYFISH] = {
            name = "Jellyfish",
            image = BedwarsImageId.JELLYFISH_KILL_EFFECT_RENDER
        },
        [KillEffectType.BLOCK_TRANSFORMATION] = {
            name = "Block Transformation",
            image = BedwarsImageId.BLOCK_TRANSFORMATION_KILL_EFFECT_RENDER
        },
        [KillEffectType.DRAGON_INCINERATE] = {
            name = "Dragon Incinerate",
            image = BedwarsImageId.DRAGON_INCINERATE_KILL_EFFECT_RENDER,
            preview = {
                offset = Vector3.new(0, 1.5, 0)
            }
        },
        [KillEffectType.BAT] = {
            name = "Bat-Splode",
            image = images.locker.kill_effects.bat.bat_kill_effect_image
        },
        [KillEffectType.POLYMORPH] = {
            name = "Witch Polymorph",
            image = images.locker.kill_effects.polymorph.polymorph_kill_effect_image
        },
        [KillEffectType.METEOR] = {
            name = "Meteor",
            image = images.locker.kill_effects.meteor.meteor_kill_effect_image
        },
        [KillEffectType.SLEIGH_RAN_OVER] = {
            name = "Sleigh Ran Over",
            image = images.locker.kill_effects.sleigh.sleigh_kill_effect_image
        },
        [KillEffectType.SNOWBALL_RAN_OVER] = {
            name = "Rolling Snowball",
            image = images.locker.kill_effects.snowball_ran_over.snowball_ran_over_image,
            preview = {
                customAngle = CFrame.Angles(0, -1.5707963267948966, 0)
            }
        },
        [KillEffectType.AURORA_BLAST] = {
            name = "Aurora Blast",
            image = images.locker.kill_effects.aurora_blast.aurora_blast_image
        },
        [KillEffectType.FIRE_CRACKERS] = {
            name = "Fire Crackers",
            image = images.locker.kill_effects.fire_crackers.fire_crackers_image
        },
        [KillEffectType.SHOT_BY_CUPID] = {
            name = "Shot by Cupid",
            image = images.locker.kill_effects.shot_by_cupid.shot_by_cupid_image
        },
        [KillEffectType.VOID_KNIGHT] = {
            name = "Voidify"
        },
        [KillEffectType.EGG_HATCH] = {
            name = "Egg Hatch",
            image = images.locker.kill_effects.egg_hatch.egg_hatch_image
        },
        [KillEffectType.BEE_STING] = {
            name = "Bee Sting",
            image = BedwarsImageId.BEE_STING_KILL_EFFECT_RENDER
        },
        [KillEffectType.FLOWER_SPLOSION] = {
            name = "Flower-Splosion",
            image = images.locker.kill_effects.flower_splosion.flower_splosion_kill_effect_image
        },
        [KillEffectType.CARROT_SPLOSION] = {
            name = "Carrot-Splosion",
            image = images.locker.kill_effects.carrot_splosion.carrot_splosion_image
        },
        [KillEffectType.POP] = {
            name = "Pop",
            image = BedwarsImageId.POP_KILL_EFFECT_RENDER
        }
    }
}
