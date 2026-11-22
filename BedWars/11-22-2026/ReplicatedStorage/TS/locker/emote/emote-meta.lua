-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets")
local getEmoteAsset, getEmoteAssetFromString = v1.getEmoteAsset, v1.getEmoteAssetFromString
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type")
local EmoteDisplayType, EmoteType = v2.EmoteDisplayType, v2.EmoteType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local t1 = {
    [EmoteType.BED_BREAK] = {
        name = "Bed Break",
        image = images.locker.emotes.bed_break_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.NONE] = {
        name = "None",
        image = "",
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LUNAR_TIGER_BUILDER] = {
        name = "Lunar Tiger Builder",
        image = images.locker.emotes.Event.lunar.lunar_tiger_builder_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_LANTERN] = {
        name = "Vulcan Lanterns",
        image = images.locker.emotes.vulcan_lantern_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.RED_ENVELOPE] = {
        name = "Red Envelope",
        image = images.locker.emotes.red_envelope_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LNY_2022] = {
        name = "Lunar New Year 2022",
        image = images.locker.emotes.Event.lny_2022.lny_2022_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.PENGUIN_FALL] = {
        name = "Penguin Fall",
        image = images.locker.emotes.penguin_fall_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.PENGUIN_DISCO] = {
        name = "Penguin Disco",
        image = images.locker.emotes.penguin_disco_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CLETUS_CARROT] = {
        name = "Cletus Carrot",
        image = images.locker.emotes.cletus_carrot_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WIZARD_READING_YOU] = {
        name = "Wizard Reading You",
        image = images.locker.emotes.wizard_reading_you_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WINSTREAK_PLUS_ONE] = {
        name = "Winstreak +1",
        image = images.locker.emotes.winstreak_plus_one_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_LETS_GO] = {
        name = "Vulcan Let's Go!",
        image = images.locker.emotes.vulcan_lets_go_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_HEART] = {
        name = "Vulcan Love",
        image = images.locker.emotes.vulcan_heart_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_GG] = {
        name = "Vulcan GG",
        image = images.locker.emotes.vulcan_gg_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SHIELDER_CLAP] = {
        name = "Shielder Clap",
        image = images.locker.emotes.shielder_clap_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.PIRATE_BALLOONS] = {
        name = "Balloon Expert",
        image = images.locker.emotes.pirate_balloons_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.MELODY_TUNES] = {
        name = "Melody Tunes",
        image = images.locker.emotes.melody_tunes_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.MELODY_DIAMOND] = {
        name = "Diamond Lover",
        image = images.locker.emotes.melody_diamond_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CRY_ABOUT_IT] = {
        name = "Cry About It",
        image = images.locker.emotes.cry_about_it_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LASSY_EMERALDS] = {
        name = "Emerald Collector",
        image = images.locker.emotes.lassy_emeralds_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LASSY_CAPTURE] = {
        name = "Roped",
        image = images.locker.emotes.lassy_capture_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.GRIM_REAPER_LANTERN] = {
        name = "Grim Reaper Lantern",
        image = images.locker.emotes.grim_reaper_lantern_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.EMERALD_CHEST] = {
        name = "Emerald Chest",
        image = images.locker.emotes.emerald_chest_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ELDER_TREE] = {
        name = "Forest Eldertree",
        image = images.locker.emotes.elder_tree_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CUTE_GRIM_REAPER] = {
        name = "Adorable Grim Reaper",
        image = images.locker.emotes.cute_grim_reaper_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CHUNKY_ELDER_TREE] = {
        name = "Chonky Eldertree",
        image = images.locker.emotes.chunky_elder_tree_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BUILDER_SPARKLE] = {
        name = "Builder Sparkle",
        image = images.locker.emotes.builder_sparkle_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BUILDER_HAMMER] = {
        name = "Builder Hammer",
        image = images.locker.emotes.builder_hammer_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BANANA_BARBARIAN] = {
        name = "Banana Barbarian",
        image = images.locker.emotes.banana_barbarian_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ARCHER_CHEERS] = {
        name = "Cheers!",
        image = images.locker.emotes.archer_cheers_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BABY_DODO] = {
        name = "Baby Dodo",
        image = images.locker.emotes.baby_dodo_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BED_BREAKER] = {
        name = "Bed Breaker",
        image = images.locker.emotes.bed_breaker_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BED_KING] = {
        name = "Bed Camper",
        image = images.locker.emotes.bed_king_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BEE_CUTE] = {
        name = "Bee Cute",
        image = images.locker.emotes.bee_cute_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BEEKEEPER_EMERALD] = {
        name = "Beemerald",
        image = images.locker.emotes.beekeeper_emerald_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BOUNTY_HUNTER] = {
        name = "Bounty Hunter On The Move",
        image = images.locker.emotes.bounty_hunter_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CONTROLLING_REAPER] = {
        name = "Controlling Reaper",
        image = images.locker.emotes.controlling_reaper_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.DEAD_BAKER] = {
        name = "Dead Baker",
        image = images.locker.emotes.dead_baker_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.HEADLESS_CLETUS] = {
        name = "Headless Cletus",
        image = images.locker.emotes.headless_cletus_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.JADE_VAMPIRE] = {
        name = "Vampire Jade",
        image = images.locker.emotes.jade_vampire_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.NO_BULLY] = {
        name = "No Bully",
        image = images.locker.emotes.no_bully_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.RAVEN_FLOWER] = {
        name = "Raven's Flower",
        image = images.locker.emotes.raven_flower_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.RAVEN_KNIFE] = {
        name = "Knifed up Raven",
        image = images.locker.emotes.raven_knife_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.READY_UP] = {
        name = "Ready Up!",
        image = images.locker.emotes.ready_up_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.REAPER_SMILE] = {
        name = "Reaper Smile",
        image = images.locker.emotes.reaper_smile_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SPOOKY] = {
        name = "Spooky",
        image = images.locker.emotes.spooky_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SURRENDER] = {
        name = "Surrender",
        image = images.locker.emotes.surrender_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_ERROR] = {
        name = "Vulcan Error",
        image = images.locker.emotes.vulcan_error_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_GRAVE] = {
        name = "Vulcan Grave",
        image = images.locker.emotes.vulcan_grave_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WAITING_ON_IRON] = {
        name = "Waiting on Iron",
        image = images.locker.emotes.waiting_on_iron_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ZOMBIE_MELODY] = {
        name = "Zombie Melody",
        image = images.locker.emotes.zombie_melody_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ZOMBIE_BARBARIAN] = {
        name = "Zombie Barbarian",
        image = images.locker.emotes.zombie_barbarian_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.HAPPY_GOMPY] = {
        name = "Happy Gompy",
        image = images.locker.emotes.happy_gompy_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FISHERMAN] = {
        name = "Fisherman",
        image = images.locker.emotes.fisherman_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ANGRY_BUILDER] = {
        name = "Angry Builder",
        image = getEmoteAsset(EmoteType.ANGRY_BUILDER),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ARCHER] = {
        name = "Archer Angry",
        image = getEmoteAsset(EmoteType.ARCHER),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ARSON] = {
        name = "Arson Amy",
        image = getEmoteAsset(EmoteType.ARSON),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AXOLOTL_SLEEPING] = {
        name = "Axolotl Sleeping",
        image = getEmoteAsset(EmoteType.AXOLOTL_SLEEPING),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AXOLOTLS] = {
        name = "Axolotls",
        image = getEmoteAsset(EmoteType.AXOLOTLS),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BAKER_THUMBS_UP] = {
        name = "Baker Thumbs Up",
        image = getEmoteAsset(EmoteType.BAKER_THUMBS_UP),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BALLOONS] = {
        name = "Balloons",
        image = getEmoteAsset(EmoteType.BALLOONS),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BEE] = {
        name = "Been Chillin'",
        image = getEmoteAsset(EmoteType.BEE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BOO] = {
        name = "Boo",
        image = getEmoteAsset(EmoteType.BOO),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CHRISTMAS_ROCKET] = {
        name = "Christmas Rocket",
        image = getEmoteAsset(EmoteType.CHRISTMAS_ROCKET),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.DUO] = {
        name = "Duo",
        image = getEmoteAsset(EmoteType.DUO),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.EMERALD_ARMOR] = {
        name = "Emerald Armor",
        image = getEmoteAsset(EmoteType.EMERALD_ARMOR),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FREIYA] = {
        name = "Freiya Smile",
        image = getEmoteAsset(EmoteType.FREIYA),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FREIYA_2] = {
        name = "Freiya Hoodie",
        image = getEmoteAsset(EmoteType.FREIYA_2),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FREIYA_SNOWMAN] = {
        name = "Freiya Snowman",
        image = getEmoteAsset(EmoteType.FREIYA_SNOWMAN),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.HEART] = {
        name = "Ghosty Love",
        image = getEmoteAsset(EmoteType.HEART),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LUCKY_GIFT] = {
        name = "Lucky Block Gift",
        image = getEmoteAsset(EmoteType.LUCKY_GIFT),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.PYRO_COAL] = {
        name = "Pyro Coal",
        image = getEmoteAsset(EmoteType.PYRO_COAL),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.RAVEN_SKETCH] = {
        name = "Raven Sketch",
        image = getEmoteAsset(EmoteType.RAVEN_SKETCH),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.REAPER_GIFT] = {
        name = "Reaper Gift",
        image = getEmoteAsset(EmoteType.REAPER_GIFT),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SAD_GOMPY] = {
        name = "Sad Gompy",
        image = getEmoteAsset(EmoteType.SAD_GOMPY),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SELFIE] = {
        name = "Christmas Selfie",
        image = getEmoteAsset(EmoteType.SELFIE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.STOCKING] = {
        name = "Stocking",
        image = getEmoteAsset(EmoteType.STOCKING),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.TEAMWORK] = {
        name = "Spirit Catcher Teamwork",
        image = getEmoteAsset(EmoteType.TEAMWORK),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WINSTREAK] = {
        name = "Winstreak",
        image = getEmoteAsset(EmoteType.WINSTREAK),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WORM_FARMER] = {
        name = "Worm Farmer Cletus",
        image = getEmoteAsset(EmoteType.WORM_FARMER),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ELDERTREE_GG] = {
        name = "Eldertree GG",
        image = getEmoteAsset(EmoteType.ELDERTREE_GG),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FREIYA_3] = {
        name = "Freiya Snowflake",
        image = getEmoteAsset(EmoteType.FREIYA_3),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CHRISTMAS_TREE] = {
        name = "Christmas Tree",
        image = getEmoteAsset(EmoteType.CHRISTMAS_TREE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CHRISTMAS_DODO] = {
        name = "Christmas Dodo",
        image = getEmoteAsset(EmoteType.CHRISTMAS_DODO),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ROCK_OUT] = {
        name = "Rock Out",
        joinable = true,
        animation = {
            looped = true,
            type = AnimationType.ROCK_OUT
        },
        soundsOnBegin = {
            {
                sound = sounds.locker.emotes.rock_out_sounds_on_begin_sound,
                config = {
                    looped = true
                }
            }
        }
    },
    [EmoteType.PARTY_UP] = {
        name = "Party Up",
        joinable = true,
        animation = {
            looped = true,
            type = AnimationType.PARTY_UP
        },
        soundsOnBegin = {
            {
                sound = sounds.locker.emotes.party_up_sounds_on_begin_sound,
                config = {
                    looped = true
                }
            }
        }
    },
    [EmoteType.SIDE_TO_SIDE] = {
        name = "Side to Side",
        joinable = true,
        animation = {
            looped = true,
            type = AnimationType.SIDE_TO_SIDE
        },
        soundsOnBegin = {
            {
                sound = sounds.locker.emotes.side_to_side_sounds_on_begin_sound,
                config = {
                    looped = true
                }
            }
        }
    },
    [EmoteType.ACADEMY_AERY_GL] = {
        name = "Aery Good Luck",
        image = getEmoteAsset(EmoteType.ACADEMY_AERY_GL),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ACADEMY_AERY_READ] = {
        name = "Aery Read",
        image = getEmoteAsset(EmoteType.ACADEMY_AERY_READ),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AERY_KILLER_INSTINCT] = {
        name = "Killer Instinct Aery",
        image = getEmoteAsset(EmoteType.AERY_KILLER_INSTINCT),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AERY_PRO] = {
        name = "Pro Aery",
        image = getEmoteAsset(EmoteType.AERY_PRO),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AERY_WINSTREAK] = {
        name = "Aery Winstreak",
        image = getEmoteAsset(EmoteType.AERY_WINSTREAK),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.AMY_NO] = {
        name = "Amy No",
        image = getEmoteAsset(EmoteType.AMY_NO),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ARCHER_THUMBS_DOWN] = {
        name = "Thumbs Down",
        image = getEmoteAsset(EmoteType.ARCHER_THUMBS_DOWN),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BARBARIAN_ENRAGED] = {
        name = "Barbarian Rage",
        image = getEmoteAsset(EmoteType.BARBARIAN_ENRAGED),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BARBARIAN_WAVE] = {
        name = "Barbarian Wave",
        image = getEmoteAsset(EmoteType.BARBARIAN_WAVE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BUILDER_SPEECHLESS] = {
        name = "Builder Speechless",
        image = getEmoteAsset(EmoteType.BUILDER_SPEECHLESS),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.CLAN_INVITE] = {
        name = "Clan Invite",
        image = getEmoteAsset(EmoteType.CLAN_INVITE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.DE_VANESSA_SPEECHLESS] = {
        name = "Vanessa Speechless",
        image = getEmoteAsset(EmoteType.DE_VANESSA_SPEECHLESS),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.DONT_RUSH_ME_PLS] = {
        name = "Don't Rush Me Pls",
        image = getEmoteAsset(EmoteType.DONT_RUSH_ME_PLS),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.DUCK_CELEBRATION] = {
        name = "Duck Celebration",
        image = getEmoteAsset(EmoteType.DUCK_CELEBRATION),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.ELDER_TREE_INJURED] = {
        name = "Injured",
        image = images.locker.emotes.elder_tree_injured_image,
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FARMER_ANGRY] = {
        name = "Farmer Cletus Ouchies",
        image = getEmoteAsset(EmoteType.FARMER_ANGRY),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.FREIYA_SURPRISED] = {
        name = "Surprised Freiya",
        image = getEmoteAsset(EmoteType.FREIYA_SURPRISED),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.GRIM_REAPER_GG] = {
        name = "Grim Reaper GG",
        image = getEmoteAsset(EmoteType.GRIM_REAPER_GG),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.GRIM_REAPER_STICKER] = {
        name = "Grim Reaper Sticker",
        image = getEmoteAsset(EmoteType.GRIM_REAPER_STICKER),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.JADE_GG] = {
        name = "Jade GG",
        image = getEmoteAsset(EmoteType.JADE_GG),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.JADE_HEART] = {
        name = "Jade Heart",
        image = getEmoteAsset(EmoteType.JADE_HEART),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LASSY_CELEBRATION] = {
        name = "Celebration!",
        image = getEmoteAsset(EmoteType.LASSY_CELEBRATION),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.LASSY_GRAB] = {
        name = "Lassy Grab",
        image = getEmoteAsset(EmoteType.LASSY_GRAB),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.MINER_UWU] = {
        name = "Miner UWU",
        image = getEmoteAsset(EmoteType.MINER_UWU),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.MINER_LAUGH] = {
        name = "Miner HAHA!",
        image = getEmoteAsset(EmoteType.MINER_LAUGH),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SPACE_MINER_RAGE] = {
        name = "Miner Rage",
        image = getEmoteAsset(EmoteType.SPACE_MINER_RAGE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SPIRIT_CATACHER_LOL] = {
        name = "LOL",
        image = getEmoteAsset(EmoteType.SPIRIT_CATACHER_LOL),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SPIRIT_TEAMWORK] = {
        name = "Spirit Teamwork",
        image = getEmoteAsset(EmoteType.SPIRIT_TEAMWORK),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.TO_BATTLE] = {
        name = "To Battle!",
        image = getEmoteAsset(EmoteType.TO_BATTLE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.VULCAN_LOADING] = {
        name = "Vulcan Loading...",
        image = getEmoteAsset(EmoteType.VULCAN_LOADING),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.WARRIOR_UPDATE_DAY] = {
        name = "Update Hype",
        image = getEmoteAsset(EmoteType.WARRIOR_UPDATE_DAY),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.YUZI_HYPE] = {
        name = "Yuzi Hype",
        image = getEmoteAsset(EmoteType.YUZI_HYPE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.NICE] = {
        name = "Nyx Nice",
        image = getEmoteAsset(EmoteType.NICE),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.SLAY] = {
        name = "Crocowolf Slay",
        image = getEmoteAsset(EmoteType.SLAY),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.BOUNTY_MAD] = {
        name = "Bounty Hunter Mad",
        image = getEmoteAsset(EmoteType.BOUNTY_MAD),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.NIGHTMARE_1] = {
        name = "Nightmare",
        animation = {
            looped = true,
            type = AnimationType.NIGHTMARE_LOOP,
            previewReplicatedStorageAssets = {
                {
                    path = "Effects/NightmareEmote",
                    offset = CFrame.new(0, -2.8, 0)
                }
            }
        },
        soundsOnBegin = {
            {
                sound = sounds.locker.emotes.nightmare_1_sounds_on_begin_sound,
                config = {
                    looped = true
                }
            }
        }
    },
    [EmoteType.VICTORIOUS_BETA] = {
        name = "Victorious BETA",
        image = getEmoteAsset(EmoteType.VICTORIOUS_BETA),
        emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
    },
    [EmoteType.EASTER_BUNNY] = {
        name = "Easter Bunny",
        animation = {
            looped = false,
            noAutoPlayAnimation = true,
            type = AnimationType.EASTER_BUNNY_EMOTE_PLAYER,
            previewReplicatedStorageAssets = {
                {
                    path = "Misc/EasterBunny",
                    offset = CFrame.new(2, 0, 0)
                }
            }
        }
    }
}
local BEACH_VACATION = EmoteType.BEACH_VACATION
local t2 = {
    name = "Beach Vacation"
}
local t3 = {
    type = AnimationType.BEACH_VACATION
}
local t4 = {
    path = "Misc/BlueBeachChair",
    attachTo = "LowerTorso"
}

t4.offset = CFrame.new(0, 1.3, 0) * CFrame.Angles(0, 3.141592653589793, 0)
t3.previewReplicatedStorageAssets = { t4, "Misc/CoconutDrink" }
t3.looped = true
t3.hideItemInHand = true
t2.animation = t3
t1[BEACH_VACATION] = t2
t1[EmoteType.WIGGLE] = {
    name = "Wiggle",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.WIGGLE
    }
}
t1[EmoteType.ROCK_PAPER_SCISSORS] = {
    name = "Rock Paper Scissors",
    animation = {
        looped = false,
        type = AnimationType.ROCK_PAPER_SCISSORS
    },
    soundsOnBegin = {
        {
            sound = GameSound.EMOTE_OPEN
        }
    },
    randomIcons = {
        BedwarsImageId.HAND_FIST_ICON,
        BedwarsImageId.HAND_SCISSOR_ICON,
        BedwarsImageId.HAND_STOP_ICON
    }
}
t1[EmoteType.COIN_TOSS] = {
    name = "Coin Toss",
    animation = {
        looped = false,
        hideItemInHand = true,
        type = AnimationType.COIN_TOSS,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/Coin",
                attachTo = "RightHand"
            }
        }
    },
    soundsOnBegin = {
        {
            sound = GameSound.EMOTE_OPEN
        }
    },
    randomIcons = {
        BedwarsImageId.COIN_TOSS_SKULL,
        BedwarsImageId.COIN_TOSS_BONES
    }
}
t1[EmoteType.BAKER_PIECE_OF_CAKE] = {
    name = "Piece of Cake",
    image = getEmoteAsset(EmoteType.BAKER_PIECE_OF_CAKE)
}
t1[EmoteType.BAKER_PROTECTION] = {
    name = "Item Protection",
    image = getEmoteAsset(EmoteType.BAKER_PROTECTION)
}
t1[EmoteType.BARB_U_SHALL_NOT_PASS] = {
    name = "U Shall Not Pass",
    image = getEmoteAsset(EmoteType.BARB_U_SHALL_NOT_PASS)
}
t1[EmoteType.BUILDER_HELP_PLS] = {
    name = "Builder Needs Help",
    image = getEmoteAsset(EmoteType.BUILDER_HELP_PLS)
}
t1[EmoteType.CLETUS_TROLL] = {
    name = "Cletus Troll",
    image = getEmoteAsset(EmoteType.CLETUS_TROLL)
}
t1[EmoteType.CYBER_DAB] = {
    name = "Cyber Dab",
    image = getEmoteAsset(EmoteType.CYBER_DAB)
}
t1[EmoteType.TIGER_WELL_PLAYED] = {
    name = "Well Played",
    image = getEmoteAsset(EmoteType.TIGER_WELL_PLAYED)
}
t1[EmoteType.CYBER_DEFENSE] = {
    name = "Vulcan Defense",
    image = getEmoteAsset(EmoteType.CYBER_DEFENSE)
}
t1[EmoteType.CYBER_MAD] = {
    name = "Cyber Mad",
    image = images.locker.emotes.cyber_mad_image
}
t1[EmoteType.CYBER_OVERHEAT] = {
    name = "Vulcan Overheat",
    disabled = true,
    image = getEmoteAsset(EmoteType.VULCAN_OVERHEAT)
}
t1[EmoteType.VULCAN_OVERHEAT] = {
    name = "Vulcan Overheat",
    image = getEmoteAsset(EmoteType.VULCAN_OVERHEAT)
}
t1[EmoteType.DINO_HAI] = {
    name = "Dino Hai",
    image = getEmoteAsset(EmoteType.DINO_HAI)
}
t1[EmoteType.DINO_RAWR] = {
    name = "Dino Rawr",
    image = getEmoteAsset(EmoteType.DINO_RAWR)
}
t1[EmoteType.DINO_YIPEEE] = {
    name = "Dino Yipeee",
    image = getEmoteAsset(EmoteType.DINO_YIPEEE)
}
t1[EmoteType.FREIYA_BEG] = {
    name = "Freiya Hearts",
    disabled = true,
    image = getEmoteAsset(EmoteType.FREIYA_HEARTS)
}
t1[EmoteType.FREIYA_HEARTS] = {
    name = "Freiya Hearts",
    image = getEmoteAsset(EmoteType.FREIYA_HEARTS)
}
t1[EmoteType.LUMEN_PAIN] = {
    name = "Lumen Pain",
    image = getEmoteAsset(EmoteType.LUMEN_PAIN)
}
t1[EmoteType.MELODY_YOU_ROCK] = {
    name = "Melody You Rock",
    image = getEmoteAsset(EmoteType.MELODY_YOU_ROCK)
}
t1[EmoteType.METAL_DETECTOR] = {
    name = "Metal Detector",
    image = getEmoteAsset(EmoteType.METAL_DETECTOR)
}
t1[EmoteType.OH_MY_STARS] = {
    name = "Oh My Stars!",
    image = getEmoteAsset(EmoteType.OH_MY_STARS)
}
t1[EmoteType.RAINING_GEMS] = {
    name = "Raining Gems",
    image = getEmoteAsset(EmoteType.RAINING_GEMS)
}
t1[EmoteType.RAVEN_RIP] = {
    name = "Raven RIP",
    image = getEmoteAsset(EmoteType.RAVEN_RIP)
}
t1[EmoteType.REAPER_GOT_EM] = {
    name = "Reaper Got Em",
    image = getEmoteAsset(EmoteType.REAPER_GOT_EM)
}
t1[EmoteType.SMOKE_WAVE] = {
    name = "Smoke Wave",
    image = getEmoteAsset(EmoteType.SMOKE_WAVE)
}
t1[EmoteType.STAR_COLLECTOR_FUN] = {
    name = "Stella Fun",
    image = getEmoteAsset(EmoteType.STAR_COLLECTOR_FUN)
}
t1[EmoteType.TESLA_DANGER] = {
    name = "Tesla Danger Sign",
    image = getEmoteAsset(EmoteType.TESLA_DANGER)
}
t1[EmoteType.JADE_IM_THE_BEST] = {
    name = "Jade I'm The Best",
    image = getEmoteAsset(EmoteType.JADE_IM_THE_BEST)
}
t1[EmoteType.LV50_DUO_WOMBO_COMBO] = {
    name = "Level 50 Wombo Combo",
    image = getEmoteAsset(EmoteType.LV50_DUO_WOMBO_COMBO)
}
t1[EmoteType.SPIRIT_DUO_EZ] = {
    name = "Spirit Duo EZ",
    image = getEmoteAsset(EmoteType.SPIRIT_DUO_EZ)
}
t1[EmoteType.PENGUIN_PUNCH] = {
    name = "Penguin Punch",
    image = images.locker.emotes.penguin_punch_image
}
t1[EmoteType.PENGUIN_DEAL_WITH_IT] = {
    name = "Penguin Deal With It",
    image = images.locker.emotes.penguin_deal_with_it_image
}
t1[EmoteType.PENGUIN_KING_TROPHY] = {
    name = "Penguin King Trophy",
    image = images.locker.emotes.penguin_king_trophy_image
}
t1[EmoteType.HANNAH_GHOST_MOMENT] = {
    name = "Hannah Ghost Moment",
    image = images.locker.emotes.hannah_ghost_moment_image
}
t1[EmoteType.HANNAH_SORRY_NOT] = {
    name = "Hannah Sorry Not Sorry",
    image = images.locker.emotes.hannah_sorry_not_image
}
t1[EmoteType.SMOKE_AGAIN] = {
    name = "Smoke Again!",
    image = images.locker.emotes.smoke_again_image
}
t1[EmoteType.ZEPHYR_BEGONE] = {
    name = "Zephyr Begone",
    image = images.locker.emotes.zephyr_begone_image
}
t1[EmoteType.ZEPHYR_GOING_FAST] = {
    name = "Zephyr Gotta Go Fast!",
    image = images.locker.emotes.zephyr_going_fast_image
}
t1[EmoteType.SEARCHING_FAR_AWAY] = {
    name = "Searching Far Away",
    animation = {
        looped = true,
        type = AnimationType.SEARCHING_FAR_AWAY
    }
}
t1[EmoteType.PIRATES_GOODBYE] = {
    name = "Pirate's Goodbye",
    animation = {
        looped = false,
        type = AnimationType.PIRATES_GOODBYE
    }
}
t1[EmoteType.HANNAH_GHOSTED] = {
    name = "Hannah Ghosted",
    image = images.locker.emotes.hannah_ghosted_image
}
t1[EmoteType.HANNAH_FEAR] = {
    name = "Hannah Fear",
    image = images.locker.emotes.hannah_fear_image
}
t1[EmoteType.HANNAH_FIRED_UP] = {
    name = "Hannah Fired Up",
    image = images.locker.emotes.hannah_fired_up_image
}
t1[EmoteType.SMOKE_DUDE] = {
    name = "Smoke Dude...",
    image = images.locker.emotes.smoke_dude_image
}
t1[EmoteType.GHOST_DAVEY] = {
    name = "Ghost Pirate Davey",
    image = images.locker.emotes.ghost_davey_image
}
t1[EmoteType.ALCHEMIST_SAD] = {
    name = "Alchemist Sad",
    image = getEmoteAsset(EmoteType.ALCHEMIST_SAD)
}
t1[EmoteType.AMY_EASTER_NO_IRON] = {
    name = "Amy No Iron?",
    image = getEmoteAsset(EmoteType.AMY_EASTER_NO_IRON)
}
t1[EmoteType.BAKER_PROFIT] = {
    name = "Baker Profit",
    image = getEmoteAsset(EmoteType.BAKER_PROFIT)
}
t1[EmoteType.BEE_KEEPER_THANKS] = {
    name = "Beekeeper Thanks",
    image = getEmoteAsset(EmoteType.BEE_KEEPER_THANKS)
}
t1[EmoteType.BUILDER_LEAVE_DOOR] = {
    name = "Builder Door Is Over There",
    image = getEmoteAsset(EmoteType.BUILDER_LEAVE_DOOR)
}
t1[EmoteType.BUILDER_SHEESH] = {
    name = "Builder Sheesh",
    image = getEmoteAsset(EmoteType.BUILDER_SHEESH)
}
t1[EmoteType.COBALT_CHARGED] = {
    name = "Cobalt Charged",
    image = getEmoteAsset(EmoteType.COBALT_CHARGED)
}
t1[EmoteType.CROCOWOLF_YOU_CANT_RUN] = {
    name = "Crocowolf You Can't Run",
    image = getEmoteAsset(EmoteType.CROCOWOLF_YOU_CANT_RUN)
}
t1[EmoteType.FARMER_CRY] = {
    name = "Farmer Cletus Cry",
    image = getEmoteAsset(EmoteType.FARMER_CRY)
}
t1[EmoteType.AMY_SILENT] = {
    name = "Amy Are You Serious?",
    image = getEmoteAsset(EmoteType.AMY_SILENT)
}
t1[EmoteType.FARMER_NOT_BAD] = {
    name = "Farmer Cletus Not Bad",
    image = getEmoteAsset(EmoteType.FARMER_NOT_BAD)
}
t1[EmoteType.DOM_IM_DONE] = {
    name = "Dom I'm Done!",
    image = getEmoteAsset(EmoteType.DOM_IM_DONE)
}
t1[EmoteType.MAGE_ELEMENTAL] = {
    name = "Whim Elemental",
    image = getEmoteAsset(EmoteType.MAGE_ELEMENTAL)
}
t1[EmoteType.FIRE_DRAGON_SIP] = {
    name = "Kaliyah Sip",
    image = images.locker.emotes.fire_dragon_sip_image
}
t1[EmoteType.FIRE_DRAGON_WHAT] = {
    name = "Kaliyah What",
    image = getEmoteAsset(EmoteType.FIRE_DRAGON_WHAT)
}
t1[EmoteType.FIRE_DRAGON_WIN_STREAK] = {
    name = "Kaliyah Win Streak",
    image = getEmoteAsset(EmoteType.FIRE_DRAGON_WIN_STREAK)
}
t1[EmoteType.FISHERMAN_GOLD] = {
    name = "Fisherman Go For Gold",
    image = getEmoteAsset(EmoteType.FISHERMAN_GOLD)
}
t1[EmoteType.FREIYA_POP_CAT] = {
    name = "Freiya Pop Cat",
    image = getEmoteAsset(EmoteType.FREIYA_POP_CAT)
}
t1[EmoteType.GHOST_CATCHER_IN_LOVE] = {
    name = "Spirit Catcher In Love",
    image = getEmoteAsset(EmoteType.GHOST_CATCHER_IN_LOVE)
}
t1[EmoteType.LUCIA_PATHETIC] = {
    name = "Lucía Pathetic",
    image = getEmoteAsset(EmoteType.LUCIA_PATHETIC)
}
t1[EmoteType.MARCO_VILLAGER] = {
    name = "Merchant Marco Villager",
    image = getEmoteAsset(EmoteType.MARCO_VILLAGER)
}
t1[EmoteType.MELODY_FACE_PALM] = {
    name = "Melody Face Palm",
    image = getEmoteAsset(EmoteType.MELODY_FACE_PALM)
}
t1[EmoteType.MELODY_PEACE_OUT] = {
    name = "Melody Peace Out",
    image = getEmoteAsset(EmoteType.MELODY_PEACE_OUT)
}
t1[EmoteType.METAL_DETECTOR_BORING] = {
    name = "Metal Detector Boring",
    image = getEmoteAsset(EmoteType.METAL_DETECTOR_BORING)
}
t1[EmoteType.PENGUIN_SLEEP] = {
    name = "Penguin Sleep",
    image = getEmoteAsset(EmoteType.PENGUIN_SLEEP)
}
t1[EmoteType.PINANTA_PARTY_TIME] = {
    name = "Piñata Party Time",
    image = getEmoteAsset(EmoteType.PINANTA_PARTY_TIME)
}
t1[EmoteType.STELLA_HEART] = {
    name = "Stella Heart",
    image = getEmoteAsset(EmoteType.STELLA_HEART)
}
t1[EmoteType.VOID_DRAGON_ANGRY] = {
    name = "Xu'rot Angry",
    image = getEmoteAsset(EmoteType.VOID_DRAGON_ANGRY)
}
t1[EmoteType.VOID_DRAGON_ART] = {
    name = "Xu'rot Pose",
    image = getEmoteAsset(EmoteType.VOID_DRAGON_ART)
}
t1[EmoteType.YUZI_ANGRY] = {
    name = "Yuzi Angry",
    image = getEmoteAsset(EmoteType.YUZI_ANGRY)
}
t1[EmoteType.ZEPHYR_SMUG] = {
    name = "Zephyr Smug",
    image = getEmoteAsset(EmoteType.ZEPHYR_SMUG)
}
t1[EmoteType.BOOK_READ] = {
    name = "Research",
    animation = {
        hideItemInHand = true,
        type = AnimationType.BOOK_READ,
        previewItems = { ItemType.MAGE_SPELLBOOK }
    }
}
t1[EmoteType.KNIGHTS_BOW] = {
    name = "Knight's Bow",
    animation = {
        hideItemInHand = true,
        type = AnimationType.KNIGHTS_BOW,
        previewItems = { ItemType.HEAVENLY_SWORD }
    }
}
t1[EmoteType.ZEN_HOVER] = {
    name = "Tranquility",
    animation = {
        looped = true,
        type = AnimationType.ZEN_HOVER
    }
}
t1[EmoteType.SKELETON_PARTY] = {
    name = "Skeleton Party",
    image = images.locker.emotes.skeleton_party_image
}
t1[EmoteType.TRICK_OR_TREAT] = {
    name = "Trick or Treat!",
    image = images.locker.emotes.trick_or_treat_image
}
t1[EmoteType.GRIM_THRILLER] = {
    name = "Grim Reaper Thriller",
    image = images.locker.emotes.grim_thriller_image
}
t1[EmoteType.NO_CANDY] = {
    name = "Yuzi No Candy",
    image = images.locker.emotes.no_candy_image
}
t1[EmoteType.ZOMBIE_JADE] = {
    name = "Zombie Jade",
    image = images.locker.emotes.zombie_jade_image
}
t1[EmoteType.NECROMANCER_SUMMON] = {
    name = "Crypt Summon",
    image = images.locker.emotes.necromancer_summon_image
}
t1[EmoteType.DV_500K] = {
    name = "DV 500k",
    image = images.locker.emotes.dv_500_k_image
}
t1[EmoteType.XMAS_AERY] = {
    name = "Christmas Aery",
    image = images.locker.emotes.xmas_aery_image
}
t1[EmoteType.XMAS_LASSY_CATCH] = {
    name = "Christmas Lassy Lasso",
    image = images.locker.emotes.xmas_lassy_catch_image
}
t1[EmoteType.BARB_XMAS_LIGHTS] = {
    name = "Barb Christmas Lights",
    image = images.locker.emotes.barb_xmas_lights_image
}
t1[EmoteType.CHILLY] = {
    name = "Chilly",
    image = images.locker.emotes.chilly_image
}
t1[EmoteType.GINGERBREAD_COZY] = {
    name = "Gingerbread Man Cozy",
    image = images.locker.emotes.gingerbread_cozy_image
}
t1[EmoteType.BAKING_GINGERBREAD] = {
    name = "Baker Eats Gingerbread",
    image = images.locker.emotes.baking_gingerbread_image
}
t1[EmoteType.MOUNTAIN_COOL] = {
    name = "Frost Cool",
    image = images.locker.emotes.mountain_cool_image
}
t1[EmoteType.BRUH] = {
    name = "Frost Bruh",
    image = images.locker.emotes.bruh_image
}
t1[EmoteType.CHRISTMAS_ELDERTREE] = {
    name = "Christmas Eldertree 2022",
    image = images.locker.emotes.Event.christmas.christmas_eldertree_image
}
t1[EmoteType.SHEILA_NEW_YEARS] = {
    name = "Sheila New Year's 2023",
    image = images.locker.emotes.sheila_new_years_image
}
t1[EmoteType.SHEEP_HERDER_NEW_YEARS_23] = {
    name = "Sheep Herder New Year's 2023",
    image = images.locker.emotes.sheep_herder_new_years_23_image
}
t1[EmoteType.SPIRIT_NEW_YEARS_23] = {
    name = "Spirit New Year's 2023",
    image = images.locker.emotes.spirit_new_years_23_image
}
t1[EmoteType.KALIYAH_NEW_YEARS_23] = {
    name = "Kaliyah New Year's 2023",
    image = images.locker.emotes.kaliyah_new_years_23_image
}
t1[EmoteType.AFK_TEAMMATE] = {
    name = "AFK Teammate",
    image = getEmoteAsset(EmoteType.AFK_TEAMMATE)
}
t1[EmoteType.BARB_ANGRY] = {
    name = "Barbarian Angry",
    image = getEmoteAsset(EmoteType.BARB_ANGRY)
}
t1[EmoteType.BARB_PIN] = {
    name = "Barbarian Pin",
    image = getEmoteAsset(EmoteType.BARB_PIN)
}
t1[EmoteType.BATHING_IN_MONEY] = {
    name = "Bathing in Money",
    image = getEmoteAsset(EmoteType.BATHING_IN_MONEY)
}
t1[EmoteType.BING_CHILLING] = {
    name = "Bing Chilling",
    image = getEmoteAsset(EmoteType.BING_CHILLING)
}
t1[EmoteType.BONGO_CAT_FREIYA] = {
    name = "Bongo Cat Freiya",
    image = getEmoteAsset(EmoteType.BONGO_CAT_FREIYA)
}
t1[EmoteType.BOUNTY_HUNTER_HUNT] = {
    name = "On the Hunt",
    image = getEmoteAsset(EmoteType.BOUNTY_HUNTER_HUNT)
}
t1[EmoteType.BUILDER_IDEA] = {
    name = "New Idea!",
    image = getEmoteAsset(EmoteType.BUILDER_IDEA)
}
t1[EmoteType.BURNING_THE_BED] = {
    name = "Burn the bed",
    image = getEmoteAsset(EmoteType.BURNING_THE_BED)
}
t1[EmoteType.MIC_UP] = {
    name = "Mic Up",
    image = getEmoteAsset(EmoteType.MIC_UP)
}
t1[EmoteType.GET_TRAPPED] = {
    name = "Get Trapped",
    image = getEmoteAsset(EmoteType.GET_TRAPPED)
}
t1[EmoteType.VULCAN_GET_REAL] = {
    name = "Vulcan Get Real",
    image = getEmoteAsset(EmoteType.VULCAN_GET_REAL)
}
t1[EmoteType.HATTER_GG] = {
    name = "Umbra GG",
    image = getEmoteAsset(EmoteType.HATTER_GG)
}
t1[EmoteType.HATTER_HEART] = {
    name = "Umbra Heart",
    image = getEmoteAsset(EmoteType.HATTER_HEART)
}
t1[EmoteType.HATTER_SHY] = {
    name = "Umbra Shy",
    image = getEmoteAsset(EmoteType.HATTER_SHY)
}
t1[EmoteType.JADE_BONKING] = {
    name = "Jade Bonking",
    image = getEmoteAsset(EmoteType.JADE_BONKING)
}
t1[EmoteType.JADE_SAD] = {
    name = "Jade Sad",
    image = getEmoteAsset(EmoteType.JADE_SAD)
}
t1[EmoteType.KALIYAH_ANGRY] = {
    name = "Kaliyah Angry",
    image = getEmoteAsset(EmoteType.KALIYAH_ANGRY)
}
t1[EmoteType.LANI_IDK] = {
    name = "IDK",
    image = getEmoteAsset(EmoteType.LANI_IDK)
}
t1[EmoteType.LANI_POINT] = {
    name = "Lani Point",
    image = getEmoteAsset(EmoteType.LANI_POINT)
}
t1[EmoteType.LASSY_SIDE_EYE] = {
    name = "Side Eye",
    image = getEmoteAsset(EmoteType.LASSY_SIDE_EYE)
}
t1[EmoteType.LUCIA_WHATS_POPPIN] = {
    name = "Whats Poppin",
    image = getEmoteAsset(EmoteType.LUCIA_WHATS_POPPIN)
}
t1[EmoteType.LUMEN_REVERSE_CARD] = {
    name = "Reverse Card",
    image = getEmoteAsset(EmoteType.LUMEN_REVERSE_CARD)
}
t1[EmoteType.MARCO_DIAMOND_SWORD] = {
    name = "Diamond Sword Discount",
    image = getEmoteAsset(EmoteType.MARCO_DIAMOND_SWORD)
}
t1[EmoteType.SHEEP_HERDER_LOVE] = {
    name = "Sheep Herder Love",
    image = getEmoteAsset(EmoteType.SHEEP_HERDER_LOVE)
}
t1[EmoteType.SHEILA_COZY] = {
    name = "Sheila Cozy",
    image = getEmoteAsset(EmoteType.SHEILA_COZY)
}
t1[EmoteType.SPIRIT_COUPLE] = {
    name = "Spirit Couple",
    image = getEmoteAsset(EmoteType.SPIRIT_COUPLE)
}
t1[EmoteType.SURPRISE_ATTACK] = {
    name = "Surprise Attack",
    image = getEmoteAsset(EmoteType.SURPRISE_ATTACK)
}
t1[EmoteType.TNT] = {
    name = "TNT",
    image = getEmoteAsset(EmoteType.TNT)
}
t1[EmoteType.VANESSA_DESERVE] = {
    name = "Deserved",
    image = getEmoteAsset(EmoteType.VANESSA_DESERVE)
}
t1[EmoteType.WHAT_DID_I_SEE] = {
    name = "What did I just see...",
    image = getEmoteAsset(EmoteType.WHAT_DID_I_SEE)
}
t1[EmoteType.ASSASSIN] = {
    name = "Assassin",
    image = getEmoteAsset(EmoteType.ASSASSIN)
}
t1[EmoteType.DISCO] = {
    name = "Disco Dance",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.DISCO_DANCE,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/DiscoFloorTile",
                offset = CFrame.new(0, -3, 0)
            }
        }
    },
    soundsOnBegin = {
        {
            sound = GameSound.DISCO_BEAT,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.CHEERS_BOTTLE] = {
    name = "Cheers Bottle",
    animation = {
        hideItemInHand = true,
        type = AnimationType.CHEERS_BOTTLE,
        previewItems = { ItemType.SPARKLING_APPLE_JUICE }
    }
}
t1[EmoteType.SLOW_CLAP] = {
    name = "Slow Clap",
    animation = {
        looped = true,
        hideItemInHand = true,
        type = AnimationType.SLOW_CLAP
    }
}
t1[EmoteType.NIGHTMARE_SEASON_6] = {
    name = "Season 6 Nightmare",
    image = getEmoteAsset(EmoteType.NIGHTMARE_SEASON_6),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VICTORIOUS_CELEBRATION_SEASON_6] = {
    name = "Season 6 Victory",
    image = getEmoteAsset(EmoteType.VICTORIOUS_CELEBRATION_SEASON_6),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NIGHTMARE_DAVEY_FLEX] = {
    name = "Season 7 NM Flex",
    image = images.locker.emotes.nightmare_davey_flex_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NIGHTMARE_DAVEY_THINK] = {
    name = "Season 7 NM Think",
    image = images.locker.emotes.nightmare_davey_think_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NIGHTMARE_GRIM_REAPER] = {
    name = "Season 8 NM Grim Reaper",
    image = images.locker.emotes.nightmare_grim_reaper_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NIGHTMARE_LYLA] = {
    name = "Season 9 NM LYLA",
    image = getEmoteAsset(EmoteType.NIGHTMARE_LYLA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NIGHTMARE_ZENO] = {
    name = "Season 10 NM Zeno",
    image = getEmoteAsset(EmoteType.NIGHTMARE_ZENO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ALCHEMIST_EVIL] = {
    name = "Alchemist Evil",
    image = getEmoteAsset(EmoteType.ALCHEMIST_EVIL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ALL_GOOD] = {
    name = "All Good",
    image = getEmoteAsset(EmoteType.ALL_GOOD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BEEKEEPER_GIFT] = {
    name = "Beekeeper Gift",
    image = getEmoteAsset(EmoteType.BEEKEEPER_GIFT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CONQUEROR_FIREBALL] = {
    name = "Conqueror Fireball",
    image = getEmoteAsset(EmoteType.CONQUEROR_FIREBALL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_BRB] = {
    name = "Yuzi BRB",
    image = getEmoteAsset(EmoteType.YUZI_BRB),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HATS_OFF] = {
    name = "Hats Off",
    image = getEmoteAsset(EmoteType.HATS_OFF),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HMM_OK] = {
    name = "Hmm... ok",
    image = getEmoteAsset(EmoteType.HMM_OK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KALIYAH_PUMPED] = {
    name = "Kaliyah Pumped Up",
    image = getEmoteAsset(EmoteType.KALIYAH_PUMPED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STAR_COLLECTOR_CHOCOLATE_BUNNY] = {
    name = "Easter Star Collector Choco Bunny",
    image = getEmoteAsset(EmoteType.STAR_COLLECTOR_CHOCOLATE_BUNNY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AMY_EASTER_MURDER] = {
    name = "Easter Amy Murderous",
    image = getEmoteAsset(EmoteType.AMY_EASTER_MURDER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_BAKER] = {
    name = "2 Year Anniversary Baker",
    image = images.locker.emotes.two_year_baker_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_LUCIA] = {
    name = "2 Year Anniversary Lucia",
    image = images.locker.emotes.two_year_lucia_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_BARB] = {
    name = "2 Year Anniversary Barb",
    image = images.locker.emotes.two_year_barb_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_STAR_COLLECTOR] = {
    name = "2 Year Anniversary Star Collector",
    image = images.locker.emotes.two_year_star_collector_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_SPIRIT] = {
    name = "2 Year Anniversary Spirit",
    image = images.locker.emotes.two_year_spirit_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWO_YEAR_BEE] = {
    name = "2 Year Anniversary Bee",
    image = images.locker.emotes.two_year_bee_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAZOTSKY_KICK] = {
    name = "Kazotsky Kick",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.KAZOTSKY_KICK
    },
    soundsOnBegin = {
        {
            sound = sounds.locker.emotes.kazotsky_kick_sounds_on_begin_sound,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.LUXURY_CHAIR] = {
    name = "Luxury Chair",
    animation = {
        hideItemInHand = true,
        type = AnimationType.LUXURY_CHAIR,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/LuxuryChair",
                attachTo = "LowerTorso"
            },
            "Misc/TeaMug",
            "Misc/MageSpellbook"
        }
    }
}
t1[EmoteType.FACE_PALM] = {
    name = "Face Palm",
    animation = {
        type = AnimationType.FACE_PALM
    }
}
t1[EmoteType.AERY_HMPH] = {
    name = "Aery Hmph",
    image = getEmoteAsset(EmoteType.AERY_HMPH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AMY_HELLO] = {
    name = "Amy Hello",
    image = getEmoteAsset(EmoteType.AMY_HELLO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BEE_KEEPER_STARE] = {
    name = "Bee Keeper Stare",
    image = getEmoteAsset(EmoteType.BEE_KEEPER_STARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BLACKHOLE] = {
    name = "Blackhole",
    image = getEmoteAsset(EmoteType.BLACKHOLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAITLYN_ROCK] = {
    name = "Caitlyn Rock",
    image = getEmoteAsset(EmoteType.CAITLYN_ROCK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAUGHT_YOU] = {
    name = "Caught You",
    image = getEmoteAsset(EmoteType.CAUGHT_YOU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CLETUS_NERD] = {
    name = "Cletus Nerd",
    image = getEmoteAsset(EmoteType.CLETUS_NERD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CLETUS_PLUSHIE] = {
    name = "Cletus Plushie",
    image = getEmoteAsset(EmoteType.CLETUS_PLUSHIE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CRYPT_SKULL] = {
    name = "Crypt Skull",
    image = getEmoteAsset(EmoteType.CRYPT_SKULL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FLORA_ICON] = {
    name = "Flora Icon",
    image = getEmoteAsset(EmoteType.FLORA_ICON),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FLOWERS_FOR_YOU] = {
    name = "Flowers For You",
    image = getEmoteAsset(EmoteType.FLOWERS_FOR_YOU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GHOST_CELEBRATE] = {
    name = "Ghost Celebrate",
    image = getEmoteAsset(EmoteType.GHOST_CELEBRATE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GHOST_READY] = {
    name = "Ghost Ready",
    image = getEmoteAsset(EmoteType.GHOST_READY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HANNAH_ANGRY] = {
    name = "Hannah Angry",
    image = getEmoteAsset(EmoteType.HANNAH_ANGRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KILLER_AMY] = {
    name = "Killer Amy",
    image = getEmoteAsset(EmoteType.KILLER_AMY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUMEN_CONFUSED] = {
    name = "Lumen Confused",
    image = getEmoteAsset(EmoteType.LUMEN_CONFUSED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_NOTED] = {
    name = "Melody Noted",
    image = getEmoteAsset(EmoteType.MELODY_NOTED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SHEILA_SING] = {
    name = "Sheila Sing",
    image = getEmoteAsset(EmoteType.SHEILA_SING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MEAN_GIRLS] = {
    name = "Mean Girls",
    image = getEmoteAsset(EmoteType.MEAN_GIRLS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_BORED] = {
    name = "Stella Bored",
    image = getEmoteAsset(EmoteType.STELLA_BORED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_IDOL] = {
    name = "Stella Idol",
    image = getEmoteAsset(EmoteType.STELLA_IDOL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_OMG] = {
    name = "Stella OMG",
    image = getEmoteAsset(EmoteType.STELLA_OMG),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TABLET_KIDS] = {
    name = "Tablet Kids",
    image = getEmoteAsset(EmoteType.TABLET_KIDS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WASNT_ME] = {
    name = "Wasnt Me",
    image = getEmoteAsset(EmoteType.WASNT_ME),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ZEPHYR_STRESSED] = {
    name = "Zephyr Stressed",
    image = getEmoteAsset(EmoteType.ZEPHYR_STRESSED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ZEPHYR_WHAT] = {
    name = "Zephyr What",
    image = getEmoteAsset(EmoteType.ZEPHYR_WHAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KALIYAH_RAGE] = {
    name = "Kaliyah Rage",
    image = getEmoteAsset(EmoteType.KALIYAH_RAGE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.PYRO_CELEBRATE] = {
    name = "PYRO Celebrate",
    image = getEmoteAsset(EmoteType.PYRO_CELEBRATE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CARD] = {
    name = "Fortuna",
    image = getEmoteAsset(EmoteType.CARD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAGEBLADE_SWORDS] = {
    name = "Barbarian Rageblade Swords",
    image = getEmoteAsset(EmoteType.RAGEBLADE_SWORDS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BARBARIAN_ON_FIRE] = {
    name = "Barbarian On Fire",
    image = getEmoteAsset(EmoteType.BARBARIAN_ON_FIRE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BARBARIAN_RAGEBLADE_MASTER] = {
    name = "Barbarian Rageblade Master",
    animation = {
        hideItemInHand = true,
        type = AnimationType.BARBARIAN_RAGEBLADE_MASTER,
        previewItems = { ItemType.RAGEBLADE }
    },
    soundsOnBegin = {
        {
            sound = sounds.locker.emotes.barbarian_rageblade_master_sounds_on_begin_sound
        }
    }
}

local RAGE_BLADE = EmoteType.RAGE_BLADE
local t5 = {
    name = "Rage Blade"
}
local t6 = {
    type = AnimationType.SWORD_IDLE
}
local t7 = {
    path = "Misc/RageBladeEmote",
    attachTo = "Head"
}

t7.offset = CFrame.new(0, 3, 0) * CFrame.Angles(0, 0, 1.3089969389957472)
t6.previewReplicatedStorageAssets = { t7 }
t6.looped = true
t5.animation = t6
t1[RAGE_BLADE] = t5
t1[EmoteType.CORRUPTED_RAGE_BLADE] = {
    name = "Corrupted Rage Blade",
    image = getEmoteAsset(EmoteType.CORRUPTED_RAGE_BLADE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GOMPY_ROCK] = {
    name = "Gompy Rock",
    image = getEmoteAsset(EmoteType.GOMPY_ROCK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HW_YUZI_LAUGH] = {
    name = "Doll Yuzi Laugh",
    image = getEmoteAsset(EmoteType.HW_YUZI_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HW_YUZI_PIN] = {
    name = "Doll Yuzi Pin",
    image = getEmoteAsset(EmoteType.HW_YUZI_PIN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUCIA_CANDY] = {
    name = "Lucia Trick or Treat",
    image = getEmoteAsset(EmoteType.LUCIA_CANDY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.PUMPKIN_BOMB] = {
    name = "Pumpkin Bomb",
    image = getEmoteAsset(EmoteType.PUMPKIN_BOMB),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TWOYEAR_PENGUIN_CAKE] = {
    name = "2 Year Anniversay Cake",
    image = getEmoteAsset(EmoteType.TWOYEAR_PENGUIN_CAKE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DIAMOND_GUARDIAN] = {
    name = "Epilogue: Diamond Guardian Wave",
    image = getEmoteAsset(EmoteType.DIAMOND_GUARDIAN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BEE_KEEPER_PEACE] = {
    name = "Epilogue: Bee Keeper Peace",
    image = getEmoteAsset(EmoteType.BEE_KEEPER_PEACE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.POPCORN] = {
    name = "Eating Popcorn",
    animation = {
        hideItemInHand = true,
        type = AnimationType.EATING_POPCORN,
        previewReplicatedStorageAssets = { "Misc/PopcornEmote/PopcornBucket" }
    }
}
t1[EmoteType.CAMERA] = {
    name = "Caught in 4K",
    animation = {
        hideItemInHand = true,
        type = AnimationType.CAUGHT_IN_4K,
        previewReplicatedStorageAssets = { "Misc/Camera" }
    }
}
t1[EmoteType.STURDY] = {
    name = "Get Sturdy",
    soundsOnBegin = {
        {
            sound = sounds.locker.emotes.sturdy_sounds_on_begin_sound,
            config = {
                rollOffMaxDistance = 50
            }
        }
    },
    animation = {
        hideItemInHand = true,
        type = AnimationType.STURDY
    }
}
t1[EmoteType.CAT_AUTUMN] = {
    name = "Cat Autumn",
    image = getEmoteAsset(EmoteType.CAT_AUTUMN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAT_CUTE] = {
    name = "Cat Cute",
    image = getEmoteAsset(EmoteType.CAT_CUTE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAT_DEAL] = {
    name = "Cat Deal",
    image = getEmoteAsset(EmoteType.CAT_DEAL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAT_FRIEND] = {
    name = "Cat Friend",
    image = getEmoteAsset(EmoteType.CAT_FRIEND),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CAT_SWIPE] = {
    name = "Cat Swipe",
    image = getEmoteAsset(EmoteType.CAT_SWIPE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FREIYA_SALAD_MEME] = {
    name = "Freiya Salad Meme",
    image = getEmoteAsset(EmoteType.FREIYA_SALAD_MEME),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FREIYA_SUS] = {
    name = "Freiya Sus",
    image = getEmoteAsset(EmoteType.FREIYA_SUS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GOMPY_SCARY] = {
    name = "Gompy Scary",
    image = getEmoteAsset(EmoteType.GOMPY_SCARY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HEAL_SLIME_SAD] = {
    name = "Heal Slime Sad",
    image = getEmoteAsset(EmoteType.HEAL_SLIME_SAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KICKER_ANGRY] = {
    name = "Kicker Angry",
    image = getEmoteAsset(EmoteType.KICKER_ANGRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LYLA_POPCORN] = {
    name = "Lyla Popcorn",
    image = getEmoteAsset(EmoteType.LYLA_POPCORN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARCO_INSPECT] = {
    name = "Marco Inspect",
    image = getEmoteAsset(EmoteType.MARCO_INSPECT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_SURPRISED] = {
    name = "Melody Surprised",
    image = getEmoteAsset(EmoteType.MELODY_SURPRISED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_CRAZY] = {
    name = "Milo Crazy",
    image = getEmoteAsset(EmoteType.MILO_CRAZY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_SCARE] = {
    name = "Milo Scare",
    image = getEmoteAsset(EmoteType.MILO_SCARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_SLEEP] = {
    name = "Milo Sleep",
    image = getEmoteAsset(EmoteType.MILO_SLEEP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_SNACK] = {
    name = "Milo Snack",
    image = getEmoteAsset(EmoteType.MILO_SNACK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_CONFUSED] = {
    name = "Noelle Confused",
    image = getEmoteAsset(EmoteType.NOELLE_CONFUSED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_SLIMES] = {
    name = "Noelle Slimes",
    image = getEmoteAsset(EmoteType.NOELLE_SLIMES),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ROBO_SPARKLE] = {
    name = "Robo Sparkle",
    image = getEmoteAsset(EmoteType.ROBO_SPARKLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ROBO_WORK] = {
    name = "Robo Work",
    image = getEmoteAsset(EmoteType.ROBO_WORK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SMOKE_PEACE_OUT] = {
    name = "Smoke Peace Out",
    image = getEmoteAsset(EmoteType.SMOKE_PEACE_OUT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STAR_COLLECTOR_DAZED] = {
    name = "Star Collector Dazed",
    image = getEmoteAsset(EmoteType.STAR_COLLECTOR_DAZED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_SPARKLE] = {
    name = "Taliyah Sparkle",
    image = getEmoteAsset(EmoteType.TALIYAH_SPARKLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.UMBRA_VILLAIN] = {
    name = "Umbra Villain",
    image = getEmoteAsset(EmoteType.UMBRA_VILLAIN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_BEE_SWARM] = {
    name = "Yuzi Bee Swarm",
    image = getEmoteAsset(EmoteType.YUZI_BEE_SWARM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DODO_PLUMP] = {
    name = "Dodo Plump",
    image = getEmoteAsset(EmoteType.DODO_PLUMP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.METAL_DETECTOR_EGG] = {
    name = "Metal Detector Egg",
    image = getEmoteAsset(EmoteType.METAL_DETECTOR_EGG),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YAMINI_CAT_LOAF] = {
    name = "Yamini Cat Loaf",
    image = getEmoteAsset(EmoteType.YAMINI_CAT_LOAF),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NEW_YEARS_2024] = {
    name = "New Years 2024",
    image = images.locker.emotes.new_years_2024_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRINCH_MILO_2024] = {
    name = "Grinch Milo 2024",
    image = images.locker.emotes.grinch_milo_2024_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMON_SNOW] = {
    name = "Summon Snow",
    soundsOnBegin = {
        {
            sound = sounds.locker.emotes.summon_snow_sounds_on_begin_sound,
            config = {
                rollOffMaxDistance = 50
            }
        }
    },
    animation = {
        hideItemInHand = true,
        type = AnimationType.SUMMON_SNOW,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/ChristmasTreeOrb/Spirit",
                attachTo = "RightHand"
            }
        }
    }
}
t1[EmoteType.BAKER_HOLIDAY_EAT] = {
    name = "Baker Holiday Eat",
    image = getEmoteAsset(EmoteType.BAKER_HOLIDAY_EAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COZY_MELODY_SMILE] = {
    name = "Cozy Melody Smile",
    image = getEmoteAsset(EmoteType.COZY_MELODY_SMILE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FROSTY_BALLER] = {
    name = "Frosty Baller",
    image = getEmoteAsset(EmoteType.FROSTY_BALLER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GINGERBREAD_MAN_RAGE] = {
    name = "Gingerbread Man Rage",
    image = getEmoteAsset(EmoteType.GINGERBREAD_MAN_RAGE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KRAMPUS_EMBER] = {
    name = "Krampus Ember",
    image = getEmoteAsset(EmoteType.KRAMPUS_EMBER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YETI_GIFT] = {
    name = "Yeti Gift",
    image = getEmoteAsset(EmoteType.YETI_GIFT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_ASSASSIN_TOP_ASSASSIN] = {
    name = "Top Assassin",
    animation = {
        hideItemInHand = true,
        type = AnimationType.SPIRIT_ASSASSIN_SPIN_EMOTE,
        previewItems = { ItemType.SPIRIT_DAGGER }
    },
    soundsOnBegin = {
        {
            sound = GameSound.TOP_ASSASSIN_EMOTE
        }
    },
    preview = {
        disabled = true
    }
}
t1[EmoteType.SPIRIT_ASSASSIN_DAGGER] = {
    name = "Evelynn Dagger",
    image = getEmoteAsset(EmoteType.SPIRIT_ASSASSIN_DAGGER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_ASSASSIN_HEARTS] = {
    name = "Evelynn Hearts",
    image = getEmoteAsset(EmoteType.SPIRIT_ASSASSIN_HEARTS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KIT_MASTERY_EMOTE] = {
    name = "Kit Mastery Emote",
    image = getEmoteAsset(EmoteType.KIT_MASTERY_EMOTE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT,
    animation = {
        looped = false,
        type = AnimationType.KIT_MASTERY_EMOTE
    }
}
t1[EmoteType.YUZI_FIRECRACKERS] = {
    name = "Yuzi Firecrackers",
    image = getEmoteAsset(EmoteType.YUZI_FIRECRACKERS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRAGON_KIT_STARE] = {
    name = "Lian Stare",
    image = getEmoteAsset(EmoteType.DRAGON_KIT_STARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRAGON_KIT_BATTLE] = {
    name = "Lian Battle",
    image = getEmoteAsset(EmoteType.DRAGON_KIT_BATTLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUNAR_DRAGON_ARCHER] = {
    name = "Lunar Dragon Archer",
    image = getEmoteAsset(EmoteType.LUNAR_DRAGON_ARCHER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUNAR_XUROT_MEME] = {
    name = "Lunar Xu'rot Meme",
    image = getEmoteAsset(EmoteType.LUNAR_XUROT_MEME),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRAGON_KIT_DUEL] = {
    name = "Lian Duel",
    image = getEmoteAsset(EmoteType.DRAGON_KIT_DUEL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUNAR_FREIYA_CAT] = {
    name = "Lunar Freiya Cat",
    image = getEmoteAsset(EmoteType.LUNAR_FREIYA_CAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUNAR_FREIYA_CELEBRATION] = {
    name = "Lunar Freiya Celebration",
    image = getEmoteAsset(EmoteType.LUNAR_FREIYA_CELEBRATION),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COIN_FOUNTAIN] = {
    name = "Coin Fountain",
    animation = {
        looped = false,
        noAutoPlayAnimation = true,
        type = AnimationType.ENVELOPE_THROW,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/RedEnvelope",
                attachTo = "RightHand"
            }
        }
    }
}
t1[EmoteType.MAP_CONTEST_WINNER] = {
    name = "Contest Winner Celebration",
    animation = {
        looped = false,
        noAutoPlayAnimation = true,
        type = AnimationType.MAP_TROPHY_THROW,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/trophy",
                attachTo = "RightHand"
            }
        }
    }
}
t1[EmoteType.EASTER_TALIYAH] = {
    name = "Easter Taliyah",
    image = getEmoteAsset(EmoteType.EASTER_TALIYAH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_DAVEY] = {
    name = "Easter Davey",
    image = getEmoteAsset(EmoteType.EASTER_DAVEY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUNNY_TALIYAH] = {
    name = "Bunny Taliyah",
    image = getEmoteAsset(EmoteType.BUNNY_TALIYAH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EGG_HUNT_DANCE_EMOTE] = {
    name = "Golden Goose Dance",
    animation = {
        looped = true,
        type = AnimationType.EGG_HUNT_PLAYER_DANCE
    }
}
t1[EmoteType.CAT_GUN] = {
    name = "Cat Gun",
    image = getEmoteAsset(EmoteType.CAT_GUN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AERY_SOB] = {
    name = "Aery Sob",
    image = getEmoteAsset(EmoteType.AERY_SOB),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AGNI_ANGRY] = {
    name = "Agni Angry",
    image = getEmoteAsset(EmoteType.AGNI_ANGRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_SAD] = {
    name = "Baker Sad",
    image = getEmoteAsset(EmoteType.BAKER_SAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BARB_MENACING] = {
    name = "Barbarian Menacing",
    image = getEmoteAsset(EmoteType.BARB_MENACING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CLETUS_AEUGH] = {
    name = "Cletus Aeugh",
    image = getEmoteAsset(EmoteType.CLETUS_AEUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ELEKTRA_POWER_UP] = {
    name = "Elektra Power Up",
    image = getEmoteAsset(EmoteType.ELEKTRA_POWER_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EVELYNN_ADORE] = {
    name = "Evelynn Adore",
    image = getEmoteAsset(EmoteType.EVELYNN_ADORE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FREIYA_NYAN_CAT] = {
    name = "Freiya Nyan Cat",
    image = getEmoteAsset(EmoteType.FREIYA_NYAN_CAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GOMPY_CAUGHT_IN_4K] = {
    name = "Gompy Caught in 4K",
    image = getEmoteAsset(EmoteType.GOMPY_CAUGHT_IN_4K),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_BUG_SPRAY] = {
    name = "Milo Bug Spray",
    image = getEmoteAsset(EmoteType.MILO_BUG_SPRAY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_GOD] = {
    name = "Milo God",
    image = getEmoteAsset(EmoteType.MILO_GOD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_WELL_DONE] = {
    name = "Noelle Well Done",
    image = getEmoteAsset(EmoteType.NOELLE_WELL_DONE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NYX_ANGY] = {
    name = "Nyx Angy",
    image = getEmoteAsset(EmoteType.NYX_ANGY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NYX_BOBA] = {
    name = "Nyx Boba",
    image = getEmoteAsset(EmoteType.NYX_BOBA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SANDWICH_FARMER] = {
    name = "Sandwich Farmer",
    image = getEmoteAsset(EmoteType.SANDWICH_FARMER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STYX_RELAX] = {
    name = "Styx Relax",
    image = getEmoteAsset(EmoteType.STYX_RELAX),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STYX_SAD] = {
    name = "Styx Sad",
    image = getEmoteAsset(EmoteType.STYX_SAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRINITY_EAT_POPCORN] = {
    name = "Trinity Eat Popcorn",
    image = getEmoteAsset(EmoteType.TRINITY_EAT_POPCORN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRINITY_PUNCH] = {
    name = "Trinity Punch",
    image = getEmoteAsset(EmoteType.TRINITY_PUNCH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRINITY_THUMBS_UP] = {
    name = "Trinity Thumbs Up",
    image = getEmoteAsset(EmoteType.TRINITY_THUMBS_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRINITY_TOILET] = {
    name = "Trinity Toilet",
    image = getEmoteAsset(EmoteType.TRINITY_TOILET),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VOID_TERRA_THUMBS_UP] = {
    name = "Void Terra Thumbs Up",
    image = getEmoteAsset(EmoteType.VOID_TERRA_THUMBS_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_COPIUM] = {
    name = "Yuzi Copium",
    image = getEmoteAsset(EmoteType.YUZI_COPIUM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TINKER_AMAZING] = {
    name = "Hephaestus Amazing",
    image = getEmoteAsset(EmoteType.TINKER_AMAZING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DROPPED_THIS_CROWN] = {
    name = "You Dropped This Crown",
    image = getEmoteAsset(EmoteType.DROPPED_THIS_CROWN),
    animation = {
        type = AnimationType.DROPPED_THIS_KING_LONG,
        previewReplicatedStorageAssets = { "Misc/GoldCrown" }
    }
}
t1[EmoteType.PUSH_UP_GLASSSES] = {
    name = "Push Up Glasses",
    image = getEmoteAsset(EmoteType.PUSH_UP_GLASSSES),
    animation = {
        type = AnimationType.PUSH_UP_GLASSES,
        previewReplicatedStorageAssets = { "Misc/AnimeGlasses" }
    }
}
t1[EmoteType.SILLY_LEGS_DANCE] = {
    name = "Silly Legs Dance",
    joinable = true,
    image = getEmoteAsset(EmoteType.SILLY_LEGS_DANCE),
    animation = {
        looped = true,
        type = AnimationType.SILLY_LEGS_DANCE
    },
    soundsOnBegin = {
        {
            sound = GameSound.SILLY_LEGS_DANCE,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.CONGA_LINE] = {
    name = "Conga Line",
    joinable = true,
    allowMovement = true,
    image = getEmoteAsset(EmoteType.CONGA_LINE),
    animation = {
        looped = true,
        speed = 0.918,
        type = AnimationType.CONGA_DANCE
    },
    soundsOnBegin = {
        {
            sound = sounds.locker.emotes.conga_line,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.PENGUIN_SNIPER] = {
    name = "Penguin Sniper",
    image = images.locker.emotes.penguin_sniper_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_TALIYAH] = {
    name = "3 Year Anniversary Taliyah",
    image = getEmoteAsset(EmoteType.THREE_YEAR_TALIYAH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_BEKZAT] = {
    name = "3 Year Anniversary Bekzat",
    image = getEmoteAsset(EmoteType.THREE_YEAR_BEKZAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_BARBARIAN] = {
    name = "3 Year Anniversary Barbarian",
    image = getEmoteAsset(EmoteType.THREE_YEAR_BARBARIAN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_LYLA] = {
    name = "Lyla Party Time",
    image = getEmoteAsset(EmoteType.THREE_YEAR_LYLA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_CAKE_FACE] = {
    name = "Cake Face",
    image = getEmoteAsset(EmoteType.THREE_YEAR_CAKE_FACE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THREE_YEAR_BAKER] = {
    name = "Catch This",
    image = getEmoteAsset(EmoteType.THREE_YEAR_BAKER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DEAD_TO_ME] = {
    name = "Dead to Me",
    animation = {
        hideItemInHand = true,
        type = AnimationType.GRIM_REAPER_DEAD_TO_ME_EMOTE,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/Gravestone",
                offset = CFrame.new(0, -3, -3)
            }
        },
        previewItems = { ItemType.REAPER_SCYTHE }
    }
}
t1[EmoteType.GRIM_REAPER_SCYTHE] = {
    name = "Grim Reaper Scythe",
    image = getEmoteAsset(EmoteType.GRIM_REAPER_SCYTHE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRIM_REAPER_TAUNT] = {
    name = "Grim Reaper Taunt",
    image = getEmoteAsset(EmoteType.GRIM_REAPER_TAUNT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_EH] = {
    name = "Marina EH?",
    image = getEmoteAsset(EmoteType.MARINA_EH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_FLOATING] = {
    name = "Marina Floating",
    image = getEmoteAsset(EmoteType.MARINA_FLOATING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AMY_FLOATIE] = {
    name = "Amy Floatie",
    image = getEmoteAsset(EmoteType.AMY_FLOATIE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SURFER_HOT] = {
    name = "Surfer Heat Wave",
    image = getEmoteAsset(EmoteType.SURFER_HOT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ICE_CREAM_TRIO] = {
    name = "Ice Cream Trio",
    image = getEmoteAsset(EmoteType.ICE_CREAM_TRIO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SURFER_RIZZ] = {
    name = "Surfer Rizz",
    image = getEmoteAssetFromString("surfer_cool_guy"),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SURFER_COOL_GUY] = {
    name = "Surfer Rizz",
    image = getEmoteAssetFromString("surfer_cool_guy"),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SURFER_SURFS_UP] = {
    name = "Surf's Up!",
    image = getEmoteAsset(EmoteType.SURFER_SURFS_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_SANDCASTLE] = {
    name = "Milo Sandcastle",
    image = getEmoteAsset(EmoteType.MILO_SANDCASTLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VULCAN_ASK] = {
    name = "Vulcan Ask",
    image = images.locker.emotes.vulcan_ask_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VULCAN_BRAINFREEZE] = {
    name = "Vulcan Brainfreeze",
    image = images.locker.emotes.vulcan_brainfreeze_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_SPLASH] = {
    name = "Milo Splash",
    image = images.locker.emotes.milo_splash_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.INFERNAL_SURFER_WINK] = {
    name = "Infernal Surfer Wink",
    image = images.locker.emotes.infernal_surfer_wink_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SHEILA_VOLLEYBALL] = {
    name = "Sheila Volleyball",
    image = images.locker.emotes.sheila_volleyball_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CRAB_DANCE] = {
    name = "Crab Dance",
    joinable = true,
    image = getEmoteAsset(EmoteType.CRAB_DANCE),
    animation = {
        looped = true,
        type = AnimationType.CRAB_DANCE_EMOTE,
        previewReplicatedStorageAssets = { "Misc/Summer2024/CrabClawLeft", "Misc/Summer2024/CrabClawRight" }
    },
    soundsOnBegin = {
        {
            sound = GameSound.CRAB_DANCE_EMOTE,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.ICY_DELIGHT] = {
    name = "Icy Delight",
    animation = {
        hideItemInHand = true,
        type = AnimationType.ICY_DELIGHT,
        previewReplicatedStorageAssets = { "Misc/IcyDelight" }
    }
}
t1[EmoteType.AGNI_WARMING] = {
    name = "Agni Warming",
    image = getEmoteAsset(EmoteType.AGNI_WARMING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FARMER_CLETUS_WATER_GUN] = {
    name = "Farmer Cletus Water Gun",
    image = getEmoteAsset(EmoteType.FARMER_CLETUS_WATER_GUN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRIDDY] = {
    name = "Griddy",
    joinable = true,
    allowMovement = true,
    animation = {
        looped = true,
        type = AnimationType.GRIDDY
    },
    soundsOnBegin = {
        {
            sound = GameSound.GRIDDY_EMOTE,
            config = {
                volumeMultiplier = 1.25,
                looped = true
            }
        }
    }
}
t1[EmoteType.GOODNIGHT_DANCE] = {
    name = "Goodnight Dance",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.GOODNIGHT_DANCE
    },
    soundsOnBegin = {
        {
            sound = GameSound.GOODNIGHT_DANCE_MUSIC,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.FUNKY_DANCE] = {
    name = "Funky Dance",
    joinable = true,
    allowMovement = true,
    animation = {
        looped = true,
        type = AnimationType.FUNKY_DANCE
    },
    soundsOnBegin = {
        {
            sound = GameSound.FUNKY_DANCE_MUSIC,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.AGNI_BOOM] = {
    name = "Agni Boom",
    image = getEmoteAsset(EmoteType.AGNI_BOOM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUILDER_READY] = {
    name = "Builder Ready",
    image = getEmoteAsset(EmoteType.BUILDER_READY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DAVEY_WIN] = {
    name = "Davey Win",
    image = getEmoteAsset(EmoteType.DAVEY_WIN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRAGON_ROAR] = {
    name = "Dragon Roar",
    image = getEmoteAsset(EmoteType.DRAGON_ROAR),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ELDERTREE_FURY] = {
    name = "Elder Tree Fury",
    image = getEmoteAsset(EmoteType.ELDERTREE_FURY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FRIENDSHIP_SLIMES] = {
    name = "Friendship Slimes",
    image = getEmoteAsset(EmoteType.FRIENDSHIP_SLIMES),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_HEAL] = {
    name = "Lassy Heal",
    image = getEmoteAsset(EmoteType.LASSY_HEAL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_PANIC] = {
    name = "Marina Panic",
    image = getEmoteAsset(EmoteType.MARINA_PANIC),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MONK_MEDITATION] = {
    name = "Monk Meditation",
    image = getEmoteAsset(EmoteType.MONK_MEDITATION),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAVEN_HMM] = {
    name = "Raven Hmm",
    image = getEmoteAsset(EmoteType.RAVEN_HMM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAVEN_OK] = {
    name = "Raven Ok",
    image = getEmoteAsset(EmoteType.RAVEN_OK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SMOKE_RED_FLAG] = {
    name = "Smoke Red Flag",
    image = getEmoteAsset(EmoteType.SMOKE_RED_FLAG),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SORCERER_AURA] = {
    name = "Sorcerer Aura",
    image = getEmoteAsset(EmoteType.SORCERER_AURA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SORCERER_LAUGH] = {
    name = "Sorcerer Laugh",
    image = getEmoteAsset(EmoteType.SORCERER_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SORCERER_OOPS] = {
    name = "Sorcerer Oops",
    image = getEmoteAsset(EmoteType.SORCERER_OOPS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SORCERER_RAGE] = {
    name = "Sorcerer Rage",
    image = getEmoteAsset(EmoteType.SORCERER_RAGE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SORCERY_DUO] = {
    name = "Sorcery Duo",
    image = getEmoteAsset(EmoteType.SORCERY_DUO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMONER_DRAGON_BUDDY] = {
    name = "Summoner Dragon Buddy",
    image = getEmoteAsset(EmoteType.SUMMONER_DRAGON_BUDDY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMONER_SUMMON] = {
    name = "Summoner Summon",
    image = getEmoteAsset(EmoteType.SUMMONER_SUMMON),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TERRA_BUFF] = {
    name = "Terra Buff",
    image = getEmoteAsset(EmoteType.TERRA_BUFF),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRADER_DONATE] = {
    name = "Trader Donate",
    image = getEmoteAsset(EmoteType.TRADER_DONATE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRADER_HUH] = {
    name = "Trader Huh",
    image = getEmoteAsset(EmoteType.TRADER_HUH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRAPPER_PROUD] = {
    name = "Trapper Proud",
    image = getEmoteAsset(EmoteType.TRAPPER_PROUD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRAPPER_WARNING] = {
    name = "Trapper Warning",
    image = getEmoteAsset(EmoteType.TRAPPER_WARNING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YOURE_WANTED] = {
    name = "You're Wanted",
    image = getEmoteAsset(EmoteType.YOURE_WANTED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SWORD_TWIRL] = {
    name = "Assassin's Sword Twirl",
    animation = {
        hideItemInHand = true,
        type = AnimationType.SWORD_TWIRL,
        previewItems = { ItemType.IRON_DAGGER }
    },
    soundsOnBegin = {
        {
            sound = GameSound.SWORD_TWIRL
        }
    }
}
t1[EmoteType.ALCHEMIST_DIZZY] = {
    name = "Alchemist Dizzy",
    image = getEmoteAsset(EmoteType.ALCHEMIST_DIZZY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_SERIOUSLY] = {
    name = "Baker Seriously?",
    image = getEmoteAsset(EmoteType.BAKER_SERIOUSLY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KALIYAH_FIRED_UP] = {
    name = "Kaliyah Fired Up",
    image = getEmoteAsset(EmoteType.KALIYAH_FIRED_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_BUTTERFLY] = {
    name = "Noelle Mesmerized",
    image = getEmoteAsset(EmoteType.NOELLE_BUTTERFLY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.REBELLION_LEADER_DODO] = {
    name = "Silas Charge!!",
    image = getEmoteAsset(EmoteType.REBELLION_LEADER_DODO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRAPPER_POINT] = {
    name = "Trapper Point",
    image = getEmoteAsset(EmoteType.TRAPPER_POINT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ZEPHYR_YELLING] = {
    name = "Zephyr Yelling",
    image = getEmoteAsset(EmoteType.ZEPHYR_YELLING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TOURNAMENT_WINNER] = {
    name = "Tournament Winner",
    limited = true,
    animation = {
        looped = false,
        type = AnimationType.TOURNAMENT_WINNER,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/TourneyPodium",
                offset = CFrame.new(0, -1, 0)
            }
        }
    },
    soundsOnBegin = {
        {
            sound = GameSound.TOURNAMENT_WINNER_EMOTE,
            config = {
                looped = false,
                volumeMultiplier = 0.7,
                rollOffMaxDistance = 50
            }
        }
    }
}
t1[EmoteType.WITCH_NOM] = {
    name = "Witch Nom",
    image = getEmoteAsset(EmoteType.WITCH_NOM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WRENS_NIGHTMARE] = {
    name = "Wren's Nightmare",
    image = getEmoteAsset(EmoteType.WRENS_NIGHTMARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WITCHS_WRATH] = {
    name = "Witch's Wrath",
    image = getEmoteAsset(EmoteType.WITCHS_WRATH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WREN_LAUGH] = {
    name = "Wren Laugh",
    image = getEmoteAsset(EmoteType.WREN_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MUMMY] = {
    name = "Mummy",
    image = getEmoteAsset(EmoteType.MUMMY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CANDY_PLEASE] = {
    name = "Candy Please",
    image = getEmoteAsset(EmoteType.CANDY_PLEASE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WITCH_LAUGH] = {
    name = "Witch Laugh",
    image = getEmoteAsset(EmoteType.WITCH_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WITHERED_ELDERTREE] = {
    name = "Withered Eldertree",
    image = images.locker.emotes.withered_eldertree_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BLAH_BLAH_ANIMATED] = {
    name = "Blah Blah",
    spritesheet = {
        imageHeight = 256,
        imageWidth = 256,
        sprites = 2,
        rows = 2,
        columns = 2,
        image = images.locker.emotes.blah_blah_animated_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.RABBIT_HAT_TRICK] = {
    name = "Rabbit Hat Trick",
    animation = {
        looped = false,
        hideItemInHand = true,
        type = AnimationType.RABBIT_HAT_TRICK,
        previewReplicatedStorageAssets = { "Misc/TopHatHand", "Misc/RabbitHandAccessory" }
    }
}
t1[EmoteType.TAKE_SELFIE] = {
    name = "Take a Selfie",
    animation = {
        looped = false,
        hideItemInHand = true,
        type = AnimationType.TAKE_SELFIE,
        previewReplicatedStorageAssets = { "Misc/SelfiePhone" }
    }
}
t1[EmoteType.DUCK_WALK] = {
    name = "Duck Walk",
    joinable = true,
    allowMovement = true,
    animation = {
        looped = true,
        type = AnimationType.DUCK_WALK_EMOTE
    },
    soundsOnBegin = {
        {
            sound = GameSound.DUCK_WALK_EMOTE,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.VOID_MEDITATION] = {
    name = "Void Meditation",
    animation = {
        looped = false,
        noAutoPlayAnimation = true,
        type = AnimationType.KNEEL_DOWN
    }
}
t1[EmoteType.COGSWORTH_CHARMED] = {
    name = "Cogsworth Charmed",
    image = getEmoteAsset(EmoteType.COGSWORTH_CHARMED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRINITY_TWO_SIDES] = {
    name = "Trinity Two Sides",
    image = getEmoteAsset(EmoteType.TRINITY_TWO_SIDES),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TERRA_INTIMIDATION] = {
    name = "Terra Intimidation",
    image = getEmoteAsset(EmoteType.TERRA_INTIMIDATION),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COGSWORTH_SORRY] = {
    name = "Cogsworth Sorry",
    image = getEmoteAsset(EmoteType.COGSWORTH_SORRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CRITTER_WHATCHU_DOIN] = {
    name = "Spirit Critter Whatchu Doin",
    image = getEmoteAsset(EmoteType.SPIRIT_CRITTER_WHATCHU_DOIN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_GARDENER_TAKE_THEM_PLEASE] = {
    name = "Spirit Gardener Take Them Please",
    image = getEmoteAsset(EmoteType.SPIRIT_GARDENER_TAKE_THEM_PLEASE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_GARDENER_FLOWER_BASKET] = {
    name = "Spirit Gardener Flower Basket",
    image = getEmoteAsset(EmoteType.SPIRIT_GARDENER_FLOWER_BASKET),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CRITTER_WOW] = {
    name = "Spirit Critter Wow",
    image = getEmoteAsset(EmoteType.SPIRIT_CRITTER_WOW),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WHISPER_SPEECH] = {
    name = "Whisper Speech",
    image = getEmoteAsset(EmoteType.WHISPER_SPEECH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_HEART_HANDS] = {
    name = "Taliyah Heart Hands",
    image = getEmoteAsset(EmoteType.TALIYAH_HEART_HANDS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CRITTER_PLEASE] = {
    name = "Spirit Critter Please",
    image = getEmoteAsset(EmoteType.SPIRIT_CRITTER_PLEASE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VOID_KNIGHT_SWORD] = {
    name = "Void Knight Sword",
    image = getEmoteAsset(EmoteType.VOID_KNIGHT_SWORD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CATCHER_STARE] = {
    name = "Spirit Catcher Stare",
    image = getEmoteAsset(EmoteType.SPIRIT_CATCHER_STARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CRITTER_STARE] = {
    name = "Spirit Critter Stare",
    image = getEmoteAsset(EmoteType.SPIRIT_CRITTER_STARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KALIYAH_PUNCH] = {
    name = "Kaliyah Punch",
    image = getEmoteAsset(EmoteType.KALIYAH_PUNCH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.IGNIS_BRIDGE_SUMMON] = {
    name = "Ignis Bridge Summon",
    image = getEmoteAsset(EmoteType.IGNIS_BRIDGE_SUMMON),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EVELYNN_I_FEEL_AMAZING] = {
    name = "Evelynn I Feel Amazing",
    image = getEmoteAsset(EmoteType.EVELYNN_I_FEEL_AMAZING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.METAL_DETECTOR_LETS_GO_LOOTING] = {
    name = "Metal Detector Let's Go Looting",
    image = getEmoteAsset(EmoteType.METAL_DETECTOR_LETS_GO_LOOTING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FISHERMAN_ABSOLUTE_CINEMA] = {
    name = "Fisherman Absolute Cinema",
    image = getEmoteAsset(EmoteType.FISHERMAN_ABSOLUTE_CINEMA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WHISPER_UNAMUSED] = {
    name = "Whisper Unamused",
    image = getEmoteAsset(EmoteType.WHISPER_UNAMUSED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EVELYNN_SHOCK] = {
    name = "Evelynn Shock",
    image = getEmoteAsset(EmoteType.EVELYNN_SHOCK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_GARDENER_SOB] = {
    name = "Spirit Gardener Sob",
    image = getEmoteAsset(EmoteType.SPIRIT_GARDENER_SOB),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VOID_SLIME_PAT] = {
    name = "Void Slime Pat",
    image = getEmoteAsset(EmoteType.VOID_SLIME_PAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRIM_SKULL_EMOJI] = {
    name = "Grim Skull Emoji",
    image = images.locker.emotes.grim_skull_emoji_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRIM_SKULL_HARVESTER] = {
    name = "Grim Skull Harvester",
    image = images.locker.emotes.grim_skull_harvester_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TERRA_PING] = {
    name = "Terra Ping",
    spritesheet = {
        imageHeight = 260,
        imageWidth = 260,
        sprites = 4,
        rows = 2,
        columns = 2,
        image = images.locker.emotes.terra_ping_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.FARMER_CLETUS_FARM_SPAMMING] = {
    name = "Farmer Cletus Farm Spamming",
    spritesheet = {
        imageHeight = 130,
        imageWidth = 260,
        sprites = 2,
        rows = 1,
        columns = 2,
        image = images.locker.emotes.farmer_cletus_farm_spamming_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.SPIRIT_CATCHER_PHONE_SHOCK] = {
    name = "Spirit Catcher Phone Shock",
    spritesheet = {
        imageHeight = 130,
        imageWidth = 260,
        sprites = 2,
        rows = 1,
        columns = 2,
        image = images.locker.emotes.spirit_catcher_phone_shock_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.EVELYNN_STRESSED] = {
    name = "Evelynn Stressed",
    spritesheet = {
        imageHeight = 130,
        imageWidth = 260,
        sprites = 2,
        rows = 1,
        columns = 2,
        image = images.locker.emotes.evelynn_stressed_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.KAIDA_DOMAIN_EXPANSION] = {
    name = "Kaida Domain Expansion",
    spritesheet = {
        imageHeight = 130,
        imageWidth = 260,
        sprites = 2,
        rows = 1,
        columns = 2,
        image = images.locker.emotes.kaida_domain_expansion_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.GINGERBREADS_NIGHTMARE] = {
    name = "Gingerbread's Nightmare",
    image = images.locker.emotes.gingerbreads_nightmare_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUILDER_NUTCRACKER_LETHAL] = {
    name = "Lethal Nutcracker Builder",
    image = images.locker.emotes.builder_nutcracker_lethal_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NEW_YEARS_2025] = {
    name = "New Years 2025 (Wren)",
    image = images.locker.emotes.new_years_2025_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ADETUNDE_NEW_YEARS_2025] = {
    name = "New Years 2025 (Adetunde)",
    image = images.locker.emotes.adetunde_new_years_2025_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARSHMALLOW_ROAST] = {
    name = "Marshmallow Roast",
    animation = {
        looped = true,
        type = AnimationType.MARSHMALLOW_ROAST_LOOP,
        previewReplicatedStorageAssets = {
            "Misc/MarshmallowRoast/marshmallow",
            "Misc/MarshmallowRoast/stick",
            {
                path = "Misc/MarshmallowRoast/campfire",
                offset = CFrame.new(0, -3, -2)
            }
        }
    }
}
t1[EmoteType.ICE_SKATING] = {
    name = "Ice Skating",
    animation = {
        looped = true,
        type = AnimationType.SKATING_MEDIUIM
    }
}
t1[EmoteType.NIGHTMARE_TRITON] = {
    name = "Nightmare Triton",
    image = images.locker.emotes.nightmare_triton_image
}
t1[EmoteType.PAPER_LANTERN_RELEASE] = {
    name = "Paper Lantern Release",
    animation = {
        disableCleanupOnAnimationEnd = true,
        type = AnimationType.SUMMON_SNOW
    }
}
t1[EmoteType.BUILDER_LNY] = {
    name = "Builder LNY",
    image = getEmoteAsset(EmoteType.BUILDER_LNY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUILDER_RED_ENVELOPE] = {
    name = "Builder Red Envelope",
    image = getEmoteAsset(EmoteType.BUILDER_RED_ENVELOPE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LIAN_DUMPLING_EAT] = {
    name = "Lian Eat Dumpling",
    spritesheet = {
        imageHeight = 1024,
        imageWidth = 1024,
        sprites = 2,
        rows = 2,
        columns = 2,
        image = images.locker.emotes.lian_dumpling_eat_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.LIAN_LNY_CELEBRATE] = {
    name = "Lian LNY Celebrate",
    image = getEmoteAsset(EmoteType.LIAN_LNY_CELEBRATE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUNAR_HANNAH_FIREWORKS] = {
    name = "Lunar Hannah Fireworks",
    image = getEmoteAsset(EmoteType.LUNAR_HANNAH_FIREWORKS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_LNY_LANTERNS] = {
    name = "Yuzi LNY Lanterns",
    image = getEmoteAsset(EmoteType.YUZI_LNY_LANTERNS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_RED_ENVELOPE] = {
    name = "Yuzi Red Envelope",
    image = getEmoteAsset(EmoteType.YUZI_RED_ENVELOPE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_FLIP] = {
    name = "Yuzi Front Flip",
    animation = {
        noAutoPlayAnimation = true,
        hideItemInHand = true,
        type = AnimationType.FRONT_FLIP,
        previewReplicatedStorageAssets = { "Misc/emerald_dao_back" },
        previewItems = { ItemType.EMERALD_DAO }
    }
}
t1[EmoteType.YUZI_SNAKE_PET] = {
    name = "Yuzi Snake Pet",
    image = getEmoteAsset(EmoteType.YUZI_SNAKE_PET),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YUZI_LOVE_CHU] = {
    name = "Yuzi Love Chu",
    image = getEmoteAsset(EmoteType.YUZI_LOVE_CHU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRIXIE_CLOWN] = {
    name = "Trixie Clown",
    image = images.locker.emotes.trixie_clown_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRIXIE_PEEK] = {
    name = "Trixie Peek",
    image = images.locker.emotes.trixie_peek_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BRAIN_LOADING] = {
    name = "Brain Loading",
    spritesheet = {
        imageHeight = 1024,
        imageWidth = 1024,
        sprites = 2,
        rows = 2,
        columns = 2,
        image = images.locker.emotes.brain_loading_spritesheet_image,
        config = {
            framesPerSecond = 5
        }
    }
}
t1[EmoteType.BUNNY_TALIYAH_TNT] = {
    name = "Bunny Taliyah TNT",
    image = images.locker.emotes.bunny_taliyah_tnt_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRUMPY_BARBUNNY] = {
    name = "Grumpy Barbunny",
    image = images.locker.emotes.grumpy_barbunny_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUNNY_SIDE_TO_SIDE] = {
    name = "Bunny Side To Side",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.BUNNY_SIDE_TO_SIDE
    }
}
t1[EmoteType.THIRSTY] = {
    name = "Thirsty",
    animation = {
        hideItemInHand = true,
        type = AnimationType.THIRSTY_EMOTE,
        previewItems = { ItemType.FLASK }
    }
}
t1[EmoteType.BAKER_COOKING] = {
    name = "Baker Cooking",
    image = getEmoteAsset(EmoteType.BAKER_COOKING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUILDER_RAGE] = {
    name = "Builder Rage",
    image = getEmoteAsset(EmoteType.BUILDER_RAGE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CLETUS_BURNED_CROPS] = {
    name = "Cletus Burned Crops",
    image = getEmoteAsset(EmoteType.CLETUS_BURNED_CROPS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COBALT_LOW_BATTERY] = {
    name = "Cobalt Low Battery",
    image = getEmoteAsset(EmoteType.COBALT_LOW_BATTERY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.IM_OKAY] = {
    name = "I'm Okay",
    image = getEmoteAsset(EmoteType.IM_OKAY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KRYSTAL_BROKEN_HEART] = {
    name = "Krystal Broken Heart",
    image = getEmoteAsset(EmoteType.KRYSTAL_BROKEN_HEART),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_BROKE] = {
    name = "Melody Broke",
    image = getEmoteAsset(EmoteType.MELODY_BROKE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MERCHANT_MARCO_QUICK_SAND] = {
    name = "Merchant Marco Quick Sand",
    image = getEmoteAsset(EmoteType.MERCHANT_MARCO_QUICK_SAND),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.OASIS_L] = {
    name = "Oasis L",
    image = getEmoteAsset(EmoteType.OASIS_L),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.OASIS_RELAXED] = {
    name = "Oasis Relaxed",
    image = getEmoteAsset(EmoteType.OASIS_RELAXED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.OASIS_WATER_SPLASH] = {
    name = "Oasis Water Splash",
    image = getEmoteAsset(EmoteType.OASIS_WATER_SPLASH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SANDBENDER_PEACE] = {
    name = "Sandbender Peace",
    image = getEmoteAsset(EmoteType.SANDBENDER_PEACE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SANDBENDER_SAD] = {
    name = "Sandbender Sad",
    image = getEmoteAsset(EmoteType.SANDBENDER_SAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SKOLL_LET_ME_THINK] = {
    name = "Let Me Think",
    image = getEmoteAsset(EmoteType.SKOLL_LET_ME_THINK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SKOLL_WOLF_TREAT] = {
    name = "Skoll Wolf Treat",
    image = getEmoteAsset(EmoteType.SKOLL_WOLF_TREAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_NU_UH] = {
    name = "Stella NuUh",
    image = getEmoteAsset(EmoteType.STELLA_NU_UH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_EAT] = {
    name = "Taliyah Eat",
    image = getEmoteAsset(EmoteType.TALIYAH_EAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_MIZU5] = {
    name = "Taliyah Mizu5",
    image = getEmoteAsset(EmoteType.TALIYAH_MIZU5),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TOO_MUCH_YAPPING] = {
    name = "Too Much Yapping",
    image = getEmoteAsset(EmoteType.TOO_MUCH_YAPPING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRIXIE_HAHA] = {
    name = "Trixie Haha",
    image = getEmoteAsset(EmoteType.TRIXIE_HAHA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YAMINI_POINT] = {
    name = "Yamini Point",
    image = getEmoteAsset(EmoteType.YAMINI_POINT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WALK_LIKE_EGYPTIAN] = {
    name = "Walk Like A Hieroglpyh",
    joinable = true,
    allowMovement = true,
    animation = {
        looped = true,
        type = AnimationType.WALK_LIKE_EGYPTIAN
    },
    soundsOnBegin = {
        {
            sound = GameSound.WALK_LIKE_EGYPTIAN,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.SHEEP_HERDER_BIRTHDAY] = {
    name = "Sheep Herder Birthday",
    image = images.locker.emotes.sheep_herder_birthday_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_BIRTHDAY] = {
    name = "Star Collector Stella",
    image = images.locker.emotes.stella_birthday_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAIN_DANCE] = {
    name = "Rain Dance",
    animation = {
        looped = true,
        type = AnimationType.RAIN_DANCE
    },
    soundsOnBegin = {
        {
            sound = GameSound.RAIN_DANCE,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.DODO_EVELYNN_ANNIVERSARY] = {
    name = "Dodo Evelynn Aniversarry",
    image = images.locker.emotes.dodo_evelynn_anniversary_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LIFEGUARD_LASSY_WARNING] = {
    name = "Lifeguard Lassy Warning",
    image = getEmoteAsset(EmoteType.LIFEGUARD_LASSY_WARNING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARTIN_HYDRATE] = {
    name = "Martin Stay Hydrated",
    image = getEmoteAsset(EmoteType.MARTIN_HYDRATE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TIDAL_WREN_SHINY] = {
    name = "Tidal Wren Shiny!",
    image = getEmoteAsset(EmoteType.TIDAL_WREN_SHINY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LIFEGUARD_LASSY_CHILLING] = {
    name = "Lifeguard Lassy Chilling",
    image = getEmoteAsset(EmoteType.LIFEGUARD_LASSY_CHILLING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CRYPTWRECKED_SALUTE] = {
    name = "Crypt-Wrecked Salute",
    image = getEmoteAsset(EmoteType.CRYPTWRECKED_SALUTE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TIDAL_WREN_CHEERS] = {
    name = "Tidal Wren Cheers",
    image = getEmoteAsset(EmoteType.TIDAL_WREN_CHEERS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SPIRIT_CATACHER_TARGET_SHOT] = {
    name = "Spirit Catcher Target Spotted",
    image = images.locker.emotes.spirit_catacher_target_shot_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMER_INFERNAL_SHIELDER_CHEERS] = {
    name = "Summer Infernal Shielder Cheers",
    image = images.locker.emotes.Event.summer.summer_infernal_shielder_cheers_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ELDER_REEF] = {
    name = "Elder Reef",
    image = images.locker.emotes.elder_reef_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DESSERT_MARINA] = {
    name = "Dessert Marina Heart",
    image = images.locker.emotes.dessert_marina_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BEACH_VOLLEY_BALL] = {
    name = "Beach Volley Ball",
    animation = {
        looped = true,
        hideItemInHand = true,
        type = AnimationType.BEACH_VOLLEY_BALL_R15_CHARACTER,
        previewItems = { ItemType.BEACHBALL }
    }
}
t1[EmoteType.PIRATE_TREASURE] = {
    name = "Pirate Treasure",
    animation = {
        hideItemInHand = false,
        noAutoPlayAnimation = true,
        type = AnimationType.PIRATE_TREASURE_EMOTE_SITTING,
        previewReplicatedStorageAssets = {
            {
                path = "Effects/TreasurePile",
                offset = CFrame.new(0, -1.5, 3)
            }
        }
    }
}
t1[EmoteType.ZARRAH_SUMMER_RAD] = {
    name = "Summer Zarrah Rad",
    image = images.locker.emotes.zarrah_summer_rad_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.I_SEE_YOU] = {
    name = "I SEE YOU",
    image = getEmoteAsset(EmoteType.I_SEE_YOU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NALHA_PROWLER] = {
    name = "Nahla Prowler",
    image = getEmoteAsset(EmoteType.NALHA_PROWLER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.PILLOW_FIGHT] = {
    name = "Pillow Fight!",
    animation = {
        looped = false,
        hideItemInHand = true,
        type = AnimationType.PILLOW_FIGHT,
        previewItems = { ItemType.PILLOW }
    }
}
t1[EmoteType.YAWN] = {
    name = "Yawn",
    animation = {
        looped = false,
        hideItemInHand = false,
        type = AnimationType.YAWN
    }
}
t1[EmoteType.AFK] = {
    name = "AFK",
    image = images.locker.emotes.afk_emote_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BRB] = {
    name = "BRB",
    image = images.locker.emotes.brb_emote_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SLEEP] = {
    name = "Sleeping",
    image = images.locker.emotes.sleep_emote_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAMIL_ANGRY_KITTY] = {
    name = "Ramil Angry Kitty",
    image = getEmoteAsset(EmoteType.RAMIL_ANGRY_KITTY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAMIL_SANDBENDER] = {
    name = "Ramil Sandbender",
    image = getEmoteAsset(EmoteType.RAMIL_SANDBENDER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_BLOW_BUBBLES] = {
    name = "Marina Blow Bubbles",
    image = getEmoteAsset(EmoteType.MARINA_BLOW_BUBBLES),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_HAPPY] = {
    name = "Marina Happy",
    image = getEmoteAsset(EmoteType.MARINA_HAPPY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AERY_OUT_OF_BREATH] = {
    name = "Aery Out Of Breath",
    image = getEmoteAsset(EmoteType.AERY_OUT_OF_BREATH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.AERY_THINKING] = {
    name = "Aery Thinking",
    image = getEmoteAsset(EmoteType.AERY_THINKING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_SHOCKED] = {
    name = "Lassy Shocked",
    image = getEmoteAsset(EmoteType.LASSY_SHOCKED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_FAN] = {
    name = "Lassy Fan",
    image = getEmoteAsset(EmoteType.LASSY_FAN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WHISPER_CHICKEN] = {
    name = "Whisper Chicken",
    image = getEmoteAsset(EmoteType.WHISPER_CHICKEN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GOOD_WHISPER] = {
    name = "Good Whisper",
    image = getEmoteAsset(EmoteType.GOOD_WHISPER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_NOOO] = {
    name = "Baker Nooo",
    image = getEmoteAsset(EmoteType.BAKER_NOOO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_BAKING] = {
    name = "Baker Baking",
    image = getEmoteAsset(EmoteType.BAKER_BAKING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAIDA_LAUGH] = {
    name = "Kaida Laugh",
    image = getEmoteAsset(EmoteType.KAIDA_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAIDA_SERIOUS_SUMMON] = {
    name = "Kaida Serious Summon",
    image = getEmoteAsset(EmoteType.KAIDA_SERIOUS_SUMMON),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_HELLO] = {
    name = "Milo Hello",
    image = getEmoteAsset(EmoteType.MILO_HELLO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_YIPPEE] = {
    name = "Milo Yippee",
    image = getEmoteAsset(EmoteType.MILO_YIPPEE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ADETUNDE_COLD] = {
    name = "Adetunde Cold",
    image = getEmoteAsset(EmoteType.ADETUNDE_COLD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ADETUNDE_ANNOYED] = {
    name = "Adetunde Annoyed",
    image = getEmoteAsset(EmoteType.ADETUNDE_ANNOYED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ELEKTRA_WRATH] = {
    name = "Elektra Wrath",
    image = getEmoteAsset(EmoteType.ELEKTRA_WRATH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ELEKTRA_TP] = {
    name = "Elektra TP",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.ELEKTRA_TP
    }
}
t1[EmoteType.SPIRIT_OWL] = {
    name = "Spirit Owl",
    animation = {
        type = AnimationType.SPIRIT_OWL_EMOTE_CHARACTER,
        previewReplicatedStorageAssets = {
            {
                path = "Pets/Owl",
                attachTo = "RightLowerArm",
                offset = CFrame.new(-0.5, 0.5, 0)
            }
        }
    }
}
t1[EmoteType.INCARNATION_GRIM_REAPER] = {
    name = "Incarnation:The Envoy of Grim Reaper",
    allowMovement = false,
    animation = {
        noAutoPlayAnimation = true,
        disableCleanupOnAnimationEnd = true,
        type = AnimationType.HEAVENLY_SWORD_SWING
    }
}
t1[EmoteType.ALCHEMIST_YAP] = {
    name = "Alchemist Yap",
    image = getEmoteAsset(EmoteType.ALCHEMIST_YAP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ARACHNE_OHMY] = {
    name = "Arachne OhMy",
    image = getEmoteAsset(EmoteType.ARACHNE_OHMY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ARCHER_GLARE] = {
    name = "Archer Glare",
    image = getEmoteAsset(EmoteType.ARCHER_GLARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_SLY] = {
    name = "Baker Sly",
    image = getEmoteAsset(EmoteType.BAKER_SLY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BAKER_SUS_STEW] = {
    name = "Baker Sus Stew",
    image = getEmoteAsset(EmoteType.BAKER_SUS_STEW),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BOT_SCARED] = {
    name = "Bot Scared",
    image = getEmoteAsset(EmoteType.BOT_SCARED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUILDER_BLEH] = {
    name = "Builder Bleh",
    image = getEmoteAsset(EmoteType.BUILDER_BLEH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CHICKEN_ATTACK] = {
    name = "Chicken Attack",
    image = getEmoteAsset(EmoteType.CHICKEN_ATTACK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COGSWORTH_IGNORED] = {
    name = "Cogsworth Ignored",
    image = getEmoteAsset(EmoteType.COGSWORTH_IGNORED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CONQUEROR_SMIRK] = {
    name = "Conqueror Smirk",
    image = getEmoteAsset(EmoteType.CONQUEROR_SMIRK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRAGON_ANGRY] = {
    name = "Dragon Angry",
    image = getEmoteAsset(EmoteType.DRAGON_ANGRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FARMER_CLEAN] = {
    name = "Farmer Clean",
    image = getEmoteAsset(EmoteType.FARMER_CLEAN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FARMER_PUSHED] = {
    name = "Farmer Pushed",
    image = getEmoteAsset(EmoteType.FARMER_PUSHED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FARMER_SILENCED] = {
    name = "Farmer Silenced",
    image = getEmoteAsset(EmoteType.FARMER_SILENCED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FISHERMAN_DOZE] = {
    name = "Fisherman Doze",
    image = getEmoteAsset(EmoteType.FISHERMAN_DOZE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FISHERMAN_SMILE] = {
    name = "Fisherman Smile",
    image = getEmoteAsset(EmoteType.FISHERMAN_SMILE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FROSTY_SILLY] = {
    name = "Frosty Silly",
    image = getEmoteAsset(EmoteType.FROSTY_SILLY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ISABEL_STUNNED] = {
    name = "Isabel Stunned",
    image = getEmoteAsset(EmoteType.ISABEL_STUNNED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.JADE_LAUGH] = {
    name = "Jade Laugh",
    image = getEmoteAsset(EmoteType.JADE_LAUGH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAIDA_GLARE] = {
    name = "Kaida Glare",
    image = getEmoteAsset(EmoteType.KAIDA_GLARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAIDA_MOCK] = {
    name = "Kaida Mock",
    image = getEmoteAsset(EmoteType.KAIDA_MOCK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_APPROVE] = {
    name = "Lassy Approve",
    image = getEmoteAsset(EmoteType.LASSY_APPROVE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_CRY] = {
    name = "Lassy Cry",
    image = getEmoteAsset(EmoteType.LASSY_CRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LASSY_STOP] = {
    name = "Lassy Stop",
    image = getEmoteAsset(EmoteType.LASSY_STOP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LUCIA_THROW] = {
    name = "Lucia Sandal Throw",
    image = getEmoteAsset(EmoteType.LUCIA_THROW),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LYLA_FLOWERS] = {
    name = "Lyla Flowers",
    image = getEmoteAsset(EmoteType.LYLA_FLOWERS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LYLA_LETTER_READ] = {
    name = "Lyla Letter Read",
    image = getEmoteAsset(EmoteType.LYLA_LETTER_READ),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LYLA_SAD] = {
    name = "Lyla Sad",
    image = getEmoteAsset(EmoteType.LYLA_SAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LYLA_SUS] = {
    name = "Lyla Sus",
    image = getEmoteAsset(EmoteType.LYLA_SUS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARCEL_TIME] = {
    name = "Marcel Time",
    image = getEmoteAsset(EmoteType.MARCEL_TIME),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_ANGRY] = {
    name = "Marina Angry",
    image = getEmoteAsset(EmoteType.MARINA_ANGRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_HUH] = {
    name = "Marina Huh",
    image = getEmoteAsset(EmoteType.MARINA_HUH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_ICECREAM] = {
    name = "Marina Ice Cream",
    image = getEmoteAsset(EmoteType.MARINA_ICECREAM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARINA_SURPRISED] = {
    name = "Marina Surprised",
    image = getEmoteAsset(EmoteType.MARINA_SURPRISED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MARTIN_PLUSH] = {
    name = "Martin Plush",
    image = getEmoteAsset(EmoteType.MARTIN_PLUSH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_CHEER] = {
    name = "Melody Cheer",
    image = getEmoteAsset(EmoteType.MELODY_CHEER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_STOP] = {
    name = "Melody Stop",
    image = getEmoteAsset(EmoteType.MELODY_STOP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MILO_ICE_CREAM] = {
    name = "Milo Ice Cream",
    image = getEmoteAsset(EmoteType.MILO_ICE_CREAM),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MINER_SNORE] = {
    name = "Miner Snore",
    image = getEmoteAsset(EmoteType.MINER_SNORE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_DOLL] = {
    name = "Noelle Doll",
    image = getEmoteAsset(EmoteType.NOELLE_DOLL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOELLE_SURRENDER] = {
    name = "Noelle Surrender",
    image = getEmoteAsset(EmoteType.NOELLE_SURRENDER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.PYRO_EXHAUSTED] = {
    name = "Pyro Exhausted",
    image = getEmoteAsset(EmoteType.PYRO_EXHAUSTED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAMIL_PALM_OF_MY_HAND] = {
    name = "Ramil palm of my hand",
    image = getEmoteAsset(EmoteType.RAMIL_PALM_OF_MY_HAND),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RAVEN_PLAN] = {
    name = "Raven Plan",
    image = getEmoteAsset(EmoteType.RAVEN_PLAN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.RISE_UP] = {
    name = "Rise up",
    image = getEmoteAsset(EmoteType.RISE_UP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SILENCE] = {
    name = "Silence",
    image = getEmoteAsset(EmoteType.SILENCE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SKELETON_OMG] = {
    name = "Skeleton OMG",
    image = getEmoteAsset(EmoteType.SKELETON_OMG),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SMOKE_DISSAPOINTED] = {
    name = "Smoke Dissapointed",
    image = getEmoteAsset(EmoteType.SMOKE_DISSAPOINTED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SMOKE_VANISH] = {
    name = "Smoke Vanish",
    image = getEmoteAsset(EmoteType.SMOKE_VANISH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.STELLA_STAR_FOR_YOU] = {
    name = "Stella star for you",
    image = getEmoteAsset(EmoteType.STELLA_STAR_FOR_YOU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_FLUSHED] = {
    name = "Taliyah Flushed",
    image = getEmoteAsset(EmoteType.TALIYAH_FLUSHED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_RAINBOW] = {
    name = "Taliyah Rainbow",
    image = getEmoteAsset(EmoteType.TALIYAH_RAINBOW),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TERRA_POWERUP] = {
    name = "Terra Powerup",
    image = getEmoteAsset(EmoteType.TERRA_POWERUP),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TRIXIE_MOCK] = {
    name = "Trixie Mock",
    image = getEmoteAsset(EmoteType.TRIXIE_MOCK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WHIM_READING] = {
    name = "Whim Reading",
    image = getEmoteAsset(EmoteType.WHIM_READING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.XUROT_DISSAPOINTED] = {
    name = "Xurot Dissapointed",
    image = getEmoteAsset(EmoteType.XUROT_DISSAPOINTED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.YAMINI_SLY] = {
    name = "Yamini Sly",
    image = getEmoteAsset(EmoteType.YAMINI_SLY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ZARRAH_LOVE] = {
    name = "Zarrah Love",
    image = getEmoteAsset(EmoteType.ZARRAH_LOVE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.THRILLER] = {
    name = "Thriller",
    joinable = true,
    animation = {
        looped = true,
        type = AnimationType.THRILLER
    },
    soundsOnBegin = {
        {
            sound = GameSound.THRILLER_DANCE_MUSIC,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.HEADS_OFF] = {
    name = "Heads Off",
    animation = {
        looped = false,
        type = AnimationType.HEADS_OFF
    }
}
t1[EmoteType.GOMPY_SCARED] = {
    name = "Gompy Saw a Ghost",
    image = getEmoteAsset(EmoteType.GOMPY_SCARED),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ALCHEMIST_PUMPKIN_STEW] = {
    name = "Alchemist Pumpkin Stew",
    image = getEmoteAsset(EmoteType.ALCHEMIST_PUMPKIN_STEW),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WREN_TRICK_OR_TREAT] = {
    name = "Wren Trick or Treat",
    image = getEmoteAsset(EmoteType.WREN_TRICK_OR_TREAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.KAIDA_WITCH_APPLE] = {
    name = "Kaida Golden Apple",
    image = getEmoteAsset(EmoteType.KAIDA_WITCH_APPLE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WREN_COFFIN] = {
    name = "Wren Coffin",
    image = getEmoteAsset(EmoteType.WREN_COFFIN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.COOKIE_TREE] = {
    name = "Cookie ElderTree",
    image = getEmoteAsset(EmoteType.COOKIE_TREE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.FROSTY_FURY] = {
    name = "Frosty Fury",
    image = getEmoteAsset(EmoteType.FROSTY_FURY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.GRINCH_MILO] = {
    name = "Grinch Milo",
    image = getEmoteAsset(EmoteType.GRINCH_MILO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.INJURED_GINGERBREAD] = {
    name = "Injured Gingerbread",
    image = getEmoteAsset(EmoteType.INJURED_GINGERBREAD),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NUTCRACKER_BUILDER_PANIC] = {
    name = "Nutcracker Builder Panic",
    image = getEmoteAsset(EmoteType.NUTCRACKER_BUILDER_PANIC),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.REINDEER_LASSY] = {
    name = "Reindeer Lassy Wrangle",
    image = getEmoteAsset(EmoteType.REINDEER_LASSY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.WRENS_GIFT] = {
    name = "Wren's Christmas Gift",
    image = getEmoteAsset(EmoteType.WRENS_GIFT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MOAI_YETI] = {
    name = "Moai Yeti",
    image = getEmoteAsset(EmoteType.MOAI_YETI),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NOGIFT_LASSY] = {
    name = "No Gift lassy",
    image = getEmoteAsset(EmoteType.NOGIFT_LASSY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HOLIDAY_SHEEPHERDER_BELL] = {
    name = "Holiday Sheepherder Bell",
    image = getEmoteAsset(EmoteType.HOLIDAY_SHEEPHERDER_BELL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.NEW_YEARS_2026] = {
    name = "New Years 2026",
    image = images.locker.emotes.new_years_2026_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SOPHIA_BRO] = {
    name = "Bro...",
    image = getEmoteAsset(EmoteType.SOPHIA_BRO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.HAPPY_SOPHIA] = {
    name = "Happy Sophia",
    image = getEmoteAsset(EmoteType.HAPPY_SOPHIA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.CHRISTMAS_CAROL] = {
    name = "Christmas Carol",
    joinable = true,
    allowMovement = true,
    animation = {
        hideItemInHand = true,
        noAutoPlayAnimation = true,
        looped = true,
        type = AnimationType.BOOK_OPEN,
        previewReplicatedStorageAssets = {
            {
                path = "Effects/Book",
                offset = CFrame.new(0, 0, -1.5)
            }
        }
    },
    soundsOnBegin = {
        {
            sound = GameSound.CHRISMAS_CAROL,
            config = {
                looped = true
            }
        }
    }
}
t1[EmoteType.BUILDER_CRY] = {
    name = "Builder Cry",
    image = getEmoteAsset(EmoteType.BUILDER_CRY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EVELYNN_DENIAL] = {
    name = "Evelynn Cry",
    image = getEmoteAsset(EmoteType.EVELYNN_DENIAL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EVELYNN_HEARTBREAK] = {
    name = "Evelynn Heartbreak",
    image = getEmoteAsset(EmoteType.EVELYNN_HEARTBREAK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MELODY_FLOWERS_FOR_YOU] = {
    name = "Melody Flowers For You",
    image = getEmoteAsset(EmoteType.MELODY_FLOWERS_FOR_YOU),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.LOVE_STRUCK_VANESSA] = {
    name = "Love Struck Vanessa",
    image = getEmoteAsset(EmoteType.LOVE_STRUCK_VANESSA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VALENTINE_AERY_LOVE] = {
    name = "Valentine Aery Love",
    image = getEmoteAsset(EmoteType.VALENTINE_AERY_LOVE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VALENTINE_AERY_QUEEN] = {
    name = "Valentine Aery Queen",
    image = getEmoteAsset(EmoteType.VALENTINE_AERY_QUEEN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.MISCHIEF_VALENTINES_EVELYNN] = {
    name = "Mischief Valentines Evelynn",
    image = getEmoteAsset(EmoteType.MISCHIEF_VALENTINES_EVELYNN),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VOID_HUNTER_ABSORB] = {
    name = "Void Knight Devour",
    animation = {
        looped = false,
        hideItemInHand = true,
        disableCleanupOnAnimationEnd = true,
        type = AnimationType.WINTER_BOSS_RAISE_AXE,
        previewItems = { ItemType.NOCTIUM_BLADE_4 }
    }
}
t1[EmoteType.VOID_KNIGHT] = {
    name = "Void Knight",
    image = images.locker.emotes.void_knight_image,
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ROTTEN_EGG] = {
    name = "Rotten Egg",
    animation = {
        looped = false,
        type = AnimationType.ROTTEN_EGG_EMOTE,
        previewReplicatedStorageAssets = {
            {
                path = "Misc/RottenEgg",
                attachTo = "LeftHand",
                offset = CFrame.new(0, 0, -0.75)
            }
        }
    }
}
t1[EmoteType.EASTER_FREIYA_DANGER] = {
    name = "Easter Freiya Danger",
    image = getEmoteAsset(EmoteType.EASTER_FREIYA_DANGER),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_FREIYA_OMG] = {
    name = "Easter Freiya OMG",
    image = getEmoteAsset(EmoteType.EASTER_FREIYA_OMG),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_GRIM_LAUGHING] = {
    name = "Easter Grim Laughing",
    image = getEmoteAsset(EmoteType.EASTER_GRIM_LAUGHING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_GRIM_QUIET] = {
    name = "Easter Grim Quiet",
    image = getEmoteAsset(EmoteType.EASTER_GRIM_QUIET),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_GROVE_AWE] = {
    name = "Easter Grove Awe",
    image = getEmoteAsset(EmoteType.EASTER_GROVE_AWE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_UMA_HAPPY] = {
    name = "Easter UMA Happy",
    image = getEmoteAsset(EmoteType.EASTER_UMA_HAPPY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.EASTER_UMA_LOVE] = {
    name = "Easter UMA Love",
    image = getEmoteAsset(EmoteType.EASTER_UMA_LOVE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.TALIYAH_MISCHIEVOUS] = {
    name = "Taliyah Mischievous",
    image = getEmoteAsset(EmoteType.TALIYAH_MISCHIEVOUS),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BUNNY_BARBARIAN_QUESTION] = {
    name = "Bunny Barb Question",
    image = getEmoteAsset(EmoteType.BUNNY_BARBARIAN_QUESTION),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMER_MINER_BE_COOL] = {
    name = "Be Cool",
    image = getEmoteAsset(EmoteType.SUMMER_MINER_BE_COOL),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMER_BEEKEEPER_CATCH] = {
    name = "Caught One",
    image = getEmoteAsset(EmoteType.SUMMER_BEEKEEPER_CATCH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_SCARE] = {
    name = "Fish Scare",
    image = getEmoteAsset(EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_SCARE),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_FIH] = {
    name = "Big Catch",
    image = getEmoteAsset(EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_FIH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SWIMMING_EMOTE] = {
    name = "Swimming",
    animation = {
        looped = true,
        type = AnimationType.SWIMMING_EMOTE
    },
    soundsOnBegin = {
        {
            sound = GameSound.WAND_BUBBLE_SPAWN
        }
    }
}
t1[EmoteType.MARROW_WHAT] = {
    name = "Marrow WHAT?!",
    image = getEmoteAsset(EmoteType.MARROW_WHAT),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SAD_WITCH] = {
    name = "Sad Witch",
    image = getEmoteAsset(EmoteType.SAD_WITCH),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.VAMPIRE_MILO_CHARMING] = {
    name = "Charming Vampire Milo",
    image = getEmoteAsset(EmoteType.VAMPIRE_MILO_CHARMING),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DECAYED_FORTUNA_HURR] = {
    name = "Decayed Fortuna Hurr",
    image = getEmoteAsset(EmoteType.DECAYED_FORTUNA_HURR),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SUS_DRINK] = {
    name = "Suspicious Sip",
    image = getEmoteAsset(EmoteType.SUS_DRINK),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.DRACULA_MILO] = {
    name = "Dracula Milo",
    image = getEmoteAsset(EmoteType.DRACULA_MILO),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.BREWING_KAIDA] = {
    name = "Brewing Kaida",
    image = getEmoteAsset(EmoteType.BREWING_KAIDA),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.SCARECROW_MELODY] = {
    name = "Scarecrow Melody",
    image = getEmoteAsset(EmoteType.SCARECROW_MELODY),
    emoteDisplayType = EmoteDisplayType.IMAGE_DEFAULT
}
t1[EmoteType.ZOMBIE_WALK] = {
    name = "Zombie Walk",
    allowMovement = true,
    image = getEmoteAsset(EmoteType.ZOMBIE_BARBARIAN),
    animation = {
        looped = true,
        type = AnimationType.ZOMBIE_WALK_EMOTE_IDLE
    }
}
t1[EmoteType.CHAINSAW] = {
    name = "Chainsaw",
    hideImageDisplay = true,
    animation = {
        looped = false,
        type = AnimationType.CHAINSAW_EMOTE
    }
}

return {
    EmoteMeta = t1
}
