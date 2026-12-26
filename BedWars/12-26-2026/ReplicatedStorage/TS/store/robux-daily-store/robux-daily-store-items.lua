-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local t1 = {
    DevProduct.DAILY_STORE_ITEM_69,
    DevProduct.DAILY_STORE_ITEM_99,
    DevProduct.DAILY_STORE_ITEM_149,
    DevProduct.DAILY_STORE_ITEM_199,
    DevProduct.DAILY_STORE_ITEM_249,
    DevProduct.DAILY_STORE_ITEM_299,
    DevProduct.DAILY_STORE_ITEM_399,
    DevProduct.DAILY_STORE_ITEM_549
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})
local DAILY_STORE_ITEM_69 = DevProduct.DAILY_STORE_ITEM_69

self.DAILY_STORE_ITEM_69 = DAILY_STORE_ITEM_69
t2[DAILY_STORE_ITEM_69] = "DAILY_STORE_ITEM_69"

local DAILY_STORE_ITEM_99 = DevProduct.DAILY_STORE_ITEM_99

self.DAILY_STORE_ITEM_99 = DAILY_STORE_ITEM_99
t2[DAILY_STORE_ITEM_99] = "DAILY_STORE_ITEM_99"

local DAILY_STORE_ITEM_149 = DevProduct.DAILY_STORE_ITEM_149

self.DAILY_STORE_ITEM_149 = DAILY_STORE_ITEM_149
t2[DAILY_STORE_ITEM_149] = "DAILY_STORE_ITEM_149"

local DAILY_STORE_ITEM_199 = DevProduct.DAILY_STORE_ITEM_199

self.DAILY_STORE_ITEM_199 = DAILY_STORE_ITEM_199
t2[DAILY_STORE_ITEM_199] = "DAILY_STORE_ITEM_199"

local DAILY_STORE_ITEM_249 = DevProduct.DAILY_STORE_ITEM_249

self.DAILY_STORE_ITEM_249 = DAILY_STORE_ITEM_249
t2[DAILY_STORE_ITEM_249] = "DAILY_STORE_ITEM_249"

local DAILY_STORE_ITEM_299 = DevProduct.DAILY_STORE_ITEM_299

self.DAILY_STORE_ITEM_299 = DAILY_STORE_ITEM_299
t2[DAILY_STORE_ITEM_299] = "DAILY_STORE_ITEM_299"

local DAILY_STORE_ITEM_399 = DevProduct.DAILY_STORE_ITEM_399

self.DAILY_STORE_ITEM_399 = DAILY_STORE_ITEM_399
t2[DAILY_STORE_ITEM_399] = "DAILY_STORE_ITEM_399"

local DAILY_STORE_ITEM_549 = DevProduct.DAILY_STORE_ITEM_549

self.DAILY_STORE_ITEM_549 = DAILY_STORE_ITEM_549
t2[DAILY_STORE_ITEM_549] = "DAILY_STORE_ITEM_549"

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.BEDCOIN_100 = "BEDCOIN_100"
t5.BEDCOIN_100 = "BEDCOIN_100"
self2.LUCKY_CRATE = "lucky_crate"
t5.lucky_crate = "LUCKY_CRATE"
self2.BANANA_WOOD_SWORD = "banana_wood_sword"
t5.banana_wood_sword = "BANANA_WOOD_SWORD"
self2.BANANA_STONE_SWORD = "banana_stone_sword"
t5.banana_stone_sword = "BANANA_STONE_SWORD"
self2.BANANA_IRON_SWORD = "banana_iron_sword"
t5.banana_iron_sword = "BANANA_IRON_SWORD"
self2.BANANA_DIAMOND_SWORD = "banana_diamond_sword"
t5.banana_diamond_sword = "BANANA_DIAMOND_SWORD"
self2.BANANA_EMERALD_SWORD = "banana_emerald_sword"
t5.banana_emerald_sword = "BANANA_EMERALD_SWORD"
self2.BALLOON_WOOD_SWORD = "balloon_wood_sword"
t5.balloon_wood_sword = "BALLOON_WOOD_SWORD"
self2.BALLOON_STONE_SWORD = "balloon_stone_sword"
t5.balloon_stone_sword = "BALLOON_STONE_SWORD"
self2.BALLOON_IRON_SWORD = "balloon_iron_sword"
t5.balloon_iron_sword = "BALLOON_IRON_SWORD"
self2.BALLOON_DIAMOND_SWORD = "balloon_diamond_sword"
t5.balloon_diamond_sword = "BALLOON_DIAMOND_SWORD"
self2.BALLOON_EMERALD_SWORD = "balloon_emerald_sword"
t5.balloon_emerald_sword = "BALLOON_EMERALD_SWORD"
self2.GINGERBREAD_WOOD_SWORD = "gingerbread_wood_sword"
t5.gingerbread_wood_sword = "GINGERBREAD_WOOD_SWORD"
self2.GINGERBREAD_STONE_SWORD = "gingerbread_stone_sword"
t5.gingerbread_stone_sword = "GINGERBREAD_STONE_SWORD"
self2.GINGERBREAD_IRON_SWORD = "gingerbread_iron_sword"
t5.gingerbread_iron_sword = "GINGERBREAD_IRON_SWORD"
self2.GINGERBREAD_DIAMOND_SWORD = "gingerbread_diamond_sword"
t5.gingerbread_diamond_sword = "GINGERBREAD_DIAMOND_SWORD"
self2.GINGERBREAD_EMERALD_SWORD = "gingerbread_emerald_sword"
t5.gingerbread_emerald_sword = "GINGERBREAD_EMERALD_SWORD"
self2.GINGERBREAD_WOOD_PICKAXE = "gingerbread_wood_pickaxe"
t5.gingerbread_wood_pickaxe = "GINGERBREAD_WOOD_PICKAXE"
self2.GINGERBREAD_STONE_PICKAXE = "gingerbread_stone_pickaxe"
t5.gingerbread_stone_pickaxe = "GINGERBREAD_STONE_PICKAXE"
self2.GINGERBREAD_IRON_PICKAXE = "gingerbread_iron_pickaxe"
t5.gingerbread_iron_pickaxe = "GINGERBREAD_IRON_PICKAXE"
self2.GINGERBREAD_DIAMOND_PICKAXE = "gingerbread_diamond_pickaxe"
t5.gingerbread_diamond_pickaxe = "GINGERBREAD_DIAMOND_PICKAXE"
self2.BEDBREAK_CONNFETTI = "BEDBREAK_CONNFETTI"
t5.BEDBREAK_CONNFETTI = "BEDBREAK_CONNFETTI"
self2.BEDBREAK_GHOSTFIY = "BEDBREAK_GHOSTFIY"
t5.BEDBREAK_GHOSTFIY = "BEDBREAK_GHOSTFIY"
self2.ANIMEMOTE_BEACHBALL = "ANIMEMOTE_BEACHBALL"
t5.ANIMEMOTE_BEACHBALL = "ANIMEMOTE_BEACHBALL"
self2.ANIMEMOTE_PIRATETREASURE = "ANIMEMOTE_PIRATETREASURE"
t5.ANIMEMOTE_PIRATETREASURE = "ANIMEMOTE_PIRATETREASURE"
self2.ANIMEMOTE_ICYDELIGHT = "ANIMEMOTE_ICYDELIGHT"
t5.ANIMEMOTE_ICYDELIGHT = "ANIMEMOTE_ICYDELIGHT"
self2.ANIMEMOTE_CRABDANCE = "ANIMEMOTE_CRABDANCE"
t5.ANIMEMOTE_CRABDANCE = "ANIMEMOTE_CRABDANCE"
self2.ANIMEMOTE_COINFOUNTAIN = "ANIMEMOTE_COINFOUNTAIN"
t5.ANIMEMOTE_COINFOUNTAIN = "ANIMEMOTE_COINFOUNTAIN"
self2.KILLEFFECT_SHARKBITE = "KILLEFFECT_SHARKBITE"
t5.KILLEFFECT_SHARKBITE = "KILLEFFECT_SHARKBITE"
self2.KILLEFFECT_FLOATAWAY = "KILLEFFECT_FLOATAWAY"
t5.KILLEFFECT_FLOATAWAY = "KILLEFFECT_FLOATAWAY"
self2.KILLEFFECT_LUNARDRAGON = "KILLEFFECT_LUNARDRAGON"
t5.KILLEFFECT_LUNARDRAGON = "KILLEFFECT_LUNARDRAGON"
self2.KILLEFFECT_PENGUINCRUSH = "KILLEFFECT_PENGUINCRUSH"
t5.KILLEFFECT_PENGUINCRUSH = "KILLEFFECT_PENGUINCRUSH"
self2.KILLEFFECT_SOULLEAVE = "KILLEFFECT_SOULLEAVE"
t5.KILLEFFECT_SOULLEAVE = "KILLEFFECT_SOULLEAVE"
self2.KILLEFFECT_SKELETON = "KILLEFFECT_SKELETON"
t5.KILLEFFECT_SKELETON = "KILLEFFECT_SKELETON"
self2.KILLEFFECT_WEBBEDUP = "KILLEFFECT_WEBBEDUP"
t5.KILLEFFECT_WEBBEDUP = "KILLEFFECT_WEBBEDUP"
self2.KILLEFFECT_SNOWBALL = "KILLEFFECT_SNOWBALL"
t5.KILLEFFECT_SNOWBALL = "KILLEFFECT_SNOWBALL"
self2.KILLEFFECT_GRAVESTONE = "KILLEFFECT_GRAVESTONE"
t5.KILLEFFECT_GRAVESTONE = "KILLEFFECT_GRAVESTONE"
self2.KILLEFFECT_PIRATEGHOST = "KILLEFFECT_PIRATEGHOST"
t5.KILLEFFECT_PIRATEGHOST = "KILLEFFECT_PIRATEGHOST"
self2.KILLEFFECT_PIRATEATTACK = "KILLEFFECT_PIRATEATTACK"
t5.KILLEFFECT_PIRATEATTACK = "KILLEFFECT_PIRATEATTACK"
self2.LOBBYGADGET_WATERGUN = "LOBBYGADGET_WATERGUN"
t5.LOBBYGADGET_WATERGUN = "LOBBYGADGET_WATERGUN"
self2.LOBBYGADGET_GOLDENSNAKEPET = "LOBBYGADGET_GOLDENSNAKEPET"
t5.LOBBYGADGET_GOLDENSNAKEPET = "LOBBYGADGET_GOLDENSNAKEPET"
self2.LOBBYGADGET_BEACHBALL = "LOBBYGADGET_BEACHBALL"
t5.LOBBYGADGET_BEACHBALL = "LOBBYGADGET_BEACHBALL"
self2.LOBBYGADGET_PARTYHATLAUNCHER = "LOBBYGADGET_PARTYHATLAUNCHER"
t5.LOBBYGADGET_PARTYHATLAUNCHER = "LOBBYGADGET_PARTYHATLAUNCHER"
self2.LOBBYGADGET_PARTYBALLOONS = "LOBBYGADGET_PARTYBALLOONS"
t5.LOBBYGADGET_PARTYBALLOONS = "LOBBYGADGET_PARTYBALLOONS"
self2.LOBBYGADGET_SNOWBALLLAUNCHER = "LOBBYGADGET_SNOWBALLLAUNCHER"
t5.LOBBYGADGET_SNOWBALLLAUNCHER = "LOBBYGADGET_SNOWBALLLAUNCHER"
self2.LOBBYGADGET_SPIDERQUEENPET = "LOBBYGADGET_SPIDERQUEENPET"
t5.LOBBYGADGET_SPIDERQUEENPET = "LOBBYGADGET_SPIDERQUEENPET"
self2.LOBBYGADGET_FROSTYHAMMER = "LOBBYGADGET_FROSTYHAMMER"
t5.LOBBYGADGET_FROSTYHAMMER = "LOBBYGADGET_FROSTYHAMMER"
self2.LOBBYGADGET_CRYPTSTAFF = "LOBBYGADGET_CRYPTSTAFF"
t5.LOBBYGADGET_CRYPTSTAFF = "LOBBYGADGET_CRYPTSTAFF"
self2.LOBBYGADGET_BLUNDERBUSS = "LOBBYGADGET_BLUNDERBUSS"
t5.LOBBYGADGET_BLUNDERBUSS = "LOBBYGADGET_BLUNDERBUSS"
self2.LOBBYGADGET_CHICKEN_PET = "LOBBYGADGET_CHICKEN_PET"
t5.LOBBYGADGET_CHICKEN_PET = "LOBBYGADGET_CHICKEN_PET"
self2.EMOTE_ALCHEMIST_YAP = "emote_alchemist_yap"
t5.emote_alchemist_yap = "EMOTE_ALCHEMIST_YAP"
self2.EMOTE_ARACHNE_OHMY = "emote_arachne_ohmy"
t5.emote_arachne_ohmy = "EMOTE_ARACHNE_OHMY"
self2.EMOTE_ARCHER_GLARE = "emote_archer_glare"
t5.emote_archer_glare = "EMOTE_ARCHER_GLARE"
self2.EMOTE_BAKER_SLY = "emote_baker_sly"
t5.emote_baker_sly = "EMOTE_BAKER_SLY"
self2.EMOTE_BAKER_SUS_STEW = "emote_baker_sus_stew"
t5.emote_baker_sus_stew = "EMOTE_BAKER_SUS_STEW"
self2.EMOTE_BOT_SCARED = "emote_bot_scared"
t5.emote_bot_scared = "EMOTE_BOT_SCARED"
self2.EMOTE_BUILDER_BLEH = "emote_builder_bleh"
t5.emote_builder_bleh = "EMOTE_BUILDER_BLEH"
self2.EMOTE_CHICKEN_ATTACK = "emote_chicken_attack"
t5.emote_chicken_attack = "EMOTE_CHICKEN_ATTACK"
self2.EMOTE_COGSWORTH_IGNORED = "emote_cogsworth_ignored"
t5.emote_cogsworth_ignored = "EMOTE_COGSWORTH_IGNORED"
self2.EMOTE_CONQUEROR_SMIRK = "emote_conqueror_smirk"
t5.emote_conqueror_smirk = "EMOTE_CONQUEROR_SMIRK"
self2.EMOTE_DRAGON_ANGRY = "emote_dragon_angry"
t5.emote_dragon_angry = "EMOTE_DRAGON_ANGRY"
self2.EMOTE_FARMER_CLEAN = "emote_farmer_clean"
t5.emote_farmer_clean = "EMOTE_FARMER_CLEAN"
self2.EMOTE_FARMER_PUSHED = "emote_farmer_pushed"
t5.emote_farmer_pushed = "EMOTE_FARMER_PUSHED"
self2.EMOTE_FARMER_SILENCED = "emote_farmer_silenced"
t5.emote_farmer_silenced = "EMOTE_FARMER_SILENCED"
self2.EMOTE_FISHERMAN_DOZE = "emote_fisherman_doze"
t5.emote_fisherman_doze = "EMOTE_FISHERMAN_DOZE"
self2.EMOTE_FISHERMAN_SMILE = "emote_fisherman_smile"
t5.emote_fisherman_smile = "EMOTE_FISHERMAN_SMILE"
self2.EMOTE_FROSTY_SILLY = "emote_frosty_silly"
t5.emote_frosty_silly = "EMOTE_FROSTY_SILLY"
self2.EMOTE_ISABEL_STUNNED = "emote_isabel_stunned"
t5.emote_isabel_stunned = "EMOTE_ISABEL_STUNNED"
self2.EMOTE_JADE_LAUGH = "emote_jade_laugh"
t5.emote_jade_laugh = "EMOTE_JADE_LAUGH"
self2.EMOTE_KAIDA_GLARE = "emote_kaida_glare"
t5.emote_kaida_glare = "EMOTE_KAIDA_GLARE"
self2.EMOTE_KAIDA_MOCK = "emote_kaida_mock"
t5.emote_kaida_mock = "EMOTE_KAIDA_MOCK"
self2.EMOTE_LASSY_APPROVE = "emote_lassy_approve"
t5.emote_lassy_approve = "EMOTE_LASSY_APPROVE"
self2.EMOTE_LASSY_CRY = "emote_lassy_cry"
t5.emote_lassy_cry = "EMOTE_LASSY_CRY"
self2.EMOTE_LASSY_STOP = "emote_lassy_stop"
t5.emote_lassy_stop = "EMOTE_LASSY_STOP"
self2.EMOTE_LUCIA_THROW = "emote_lucia_throw"
t5.emote_lucia_throw = "EMOTE_LUCIA_THROW"
self2.EMOTE_LYLA_FLOWERS = "emote_lyla_flowers"
t5.emote_lyla_flowers = "EMOTE_LYLA_FLOWERS"
self2.EMOTE_LYLA_LETTER_READ = "emote_lyla_letter_read"
t5.emote_lyla_letter_read = "EMOTE_LYLA_LETTER_READ"
self2.EMOTE_LYLA_SAD = "emote_lyla_sad"
t5.emote_lyla_sad = "EMOTE_LYLA_SAD"
self2.EMOTE_LYLA_SUS = "emote_lyla_sus"
t5.emote_lyla_sus = "EMOTE_LYLA_SUS"
self2.EMOTE_MARCEL_TIME = "emote_marcel_time"
t5.emote_marcel_time = "EMOTE_MARCEL_TIME"
self2.EMOTE_MARINA_ANGRY = "emote_marina_angry"
t5.emote_marina_angry = "EMOTE_MARINA_ANGRY"
self2.EMOTE_MARINA_HUH = "emote_marina_huh"
t5.emote_marina_huh = "EMOTE_MARINA_HUH"
self2.EMOTE_MARINA_ICECREAM = "emote_marina_icecream"
t5.emote_marina_icecream = "EMOTE_MARINA_ICECREAM"
self2.EMOTE_MARINA_SURPRISED = "emote_marina_surprised"
t5.emote_marina_surprised = "EMOTE_MARINA_SURPRISED"
self2.EMOTE_MARTIN_PLUSH = "emote_martin_plush"
t5.emote_martin_plush = "EMOTE_MARTIN_PLUSH"
self2.EMOTE_MELODY_CHEER = "emote_melody_cheer"
t5.emote_melody_cheer = "EMOTE_MELODY_CHEER"
self2.EMOTE_MELODY_STOP = "emote_melody_stop"
t5.emote_melody_stop = "EMOTE_MELODY_STOP"
self2.EMOTE_MILO_ICE_CREAM = "emote_milo_ice_cream"
t5.emote_milo_ice_cream = "EMOTE_MILO_ICE_CREAM"
self2.EMOTE_MINER_SNORE = "emote_miner_snore"
t5.emote_miner_snore = "EMOTE_MINER_SNORE"
self2.EMOTE_NOELLE_DOLL = "emote_noelle_doll"
t5.emote_noelle_doll = "EMOTE_NOELLE_DOLL"
self2.EMOTE_NOELLE_SURRENDER = "emote_noelle_surrender"
t5.emote_noelle_surrender = "EMOTE_NOELLE_SURRENDER"
self2.EMOTE_PYRO_EXHAUSTED = "emote_pyro_exhausted"
t5.emote_pyro_exhausted = "EMOTE_PYRO_EXHAUSTED"
self2.EMOTE_RAMIL_PALM_OF_MY_HAND = "emote_ramil_palm_of_my_hand"
t5.emote_ramil_palm_of_my_hand = "EMOTE_RAMIL_PALM_OF_MY_HAND"
self2.EMOTE_RAVEN_PLAN = "emote_raven_plan"
t5.emote_raven_plan = "EMOTE_RAVEN_PLAN"
self2.EMOTE_RISE_UP = "emote_rise_up"
t5.emote_rise_up = "EMOTE_RISE_UP"
self2.EMOTE_SILENCE = "emote_silence"
t5.emote_silence = "EMOTE_SILENCE"
self2.EMOTE_SKELETON_OMG = "emote_skeleton_omg"
t5.emote_skeleton_omg = "EMOTE_SKELETON_OMG"
self2.EMOTE_SMOKE_DISSAPOINTED = "emote_smoke_dissapointed"
t5.emote_smoke_dissapointed = "EMOTE_SMOKE_DISSAPOINTED"
self2.EMOTE_SMOKE_VANISH = "emote_smoke_vanish"
t5.emote_smoke_vanish = "EMOTE_SMOKE_VANISH"
self2.EMOTE_STELLA_STAR_FOR_YOU = "emote_stella_star_for_you"
t5.emote_stella_star_for_you = "EMOTE_STELLA_STAR_FOR_YOU"
self2.EMOTE_TALIYAH_FLUSHED = "emote_taliyah_flushed"
t5.emote_taliyah_flushed = "EMOTE_TALIYAH_FLUSHED"
self2.EMOTE_TALIYAH_RAINBOW = "emote_taliyah_rainbow"
t5.emote_taliyah_rainbow = "EMOTE_TALIYAH_RAINBOW"
self2.EMOTE_TERRA_POWERUP = "emote_terra_powerup"
t5.emote_terra_powerup = "EMOTE_TERRA_POWERUP"
self2.EMOTE_TRIXIE_MOCK = "emote_trixie_mock"
t5.emote_trixie_mock = "EMOTE_TRIXIE_MOCK"
self2.EMOTE_WHIM_READING = "emote_whim_reading"
t5.emote_whim_reading = "EMOTE_WHIM_READING"
self2.EMOTE_XUROT_DISSAPOINTED = "emote_xurot_dissapointed"
t5.emote_xurot_dissapointed = "EMOTE_XUROT_DISSAPOINTED"
self2.EMOTE_YAMINI_SLY = "emote_yamini_sly"
t5.emote_yamini_sly = "EMOTE_YAMINI_SLY"
self2.EMOTE_ZARRAH_LOVE = "emote_zarrah_love"
t5.emote_zarrah_love = "EMOTE_ZARRAH_LOVE"
self2.BEDSKIN_RACECAR = "bedskin_racecar"
t5.bedskin_racecar = "BEDSKIN_RACECAR"
self2.BEDSKIN_GOTHIC = "bedskin_gothic"
t5.bedskin_gothic = "BEDSKIN_GOTHIC"
self2.BEDSKIN_SKETCH = "bedskin_sketch"
t5.bedskin_sketch = "BEDSKIN_SKETCH"
self2.BEDSKIN_COFFIN = "bedskin_coffin"
t5.bedskin_coffin = "BEDSKIN_COFFIN"
self2.BEDSKIN_BALLOON = "bedskin_balloon"
t5.bedskin_balloon = "BEDSKIN_BALLOON"
self2.BEDSKIN_CRACKED_EGG = "bedskin_cracked_egg"
t5.bedskin_cracked_egg = "BEDSKIN_CRACKED_EGG"
self2.BED_OVERGROWN = "bedskin_overgrown"
t5.bedskin_overgrown = "BED_OVERGROWN"
self2.BED_PIRATE = "bedskin_pirate"
t5.bedskin_pirate = "BED_PIRATE"
self2.BED_SPIRIT = "bedskin_spirit"
t5.bedskin_spirit = "BED_SPIRIT"
self2.BED_WIZARD = "bedskin_wizard"
t5.bedskin_wizard = "BED_WIZARD"
self2.BED_VOID = "bedskin_void"
t5.bedskin_void = "BED_VOID"
self2.BED_SNOWMAN = "bedskin_snowman"
t5.bedskin_snowman = "BED_SNOWMAN"
self2.WINEFFECT_SNOWBALL_RIDER = "wineffect_snowball_rider"
t5.wineffect_snowball_rider = "WINEFFECT_SNOWBALL_RIDER"

local t8 = {
    self2.BEDCOIN_100,
    self2.LUCKY_CRATE
}
local t9 = {
    [self2.BEDCOIN_100] = {
        freeItem = true,
        reward = {
            bedCoins = 100
        }
    },
    [self2.LUCKY_CRATE] = {
        reward = {
            consumable = {
                amount = 1,
                consumableType = ConsumableType.LEVEL_UP_CRATE
            }
        },
        bedcoinProduct = {
            bedcoinProductId = 78
        }
    },
    [self2.BANANA_WOOD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BANANA_WOOD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BANANA_STONE_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BANANA_STONE_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BANANA_IRON_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BANANA_IRON_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BANANA_DIAMOND_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BANANA_DIAMOND_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BANANA_EMERALD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BANANA_EMERALD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BALLOON_WOOD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BALLOON_WOOD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BALLOON_STONE_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BALLOON_STONE_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BALLOON_IRON_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BALLOON_IRON_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BALLOON_DIAMOND_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BALLOON_DIAMOND_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BALLOON_EMERALD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.BALLOON_EMERALD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_WOOD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_WOOD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_STONE_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_STONE_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_IRON_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_IRON_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_DIAMOND_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_DIAMOND_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_EMERALD_SWORD] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_EMERALD_SWORD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_WOOD_PICKAXE] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_WOOD_PICKAXE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_STONE_PICKAXE] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_STONE_PICKAXE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_IRON_PICKAXE] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_IRON_PICKAXE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.GINGERBREAD_DIAMOND_PICKAXE] = {
        reward = {
            itemSkin = ItemSkinType.GINGERBREAD_DIAMOND_PICKAXE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 79
        }
    },
    [self2.BEDBREAK_CONNFETTI] = {
        reward = {
            bedBreakEffect = BedBreakEffectType.CONFETTI
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BEDBREAK_GHOSTFIY] = {
        reward = {
            bedBreakEffect = BedBreakEffectType.GHOSTIFY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 62
        }
    },
    [self2.KILLEFFECT_SHARKBITE] = {
        reward = {
            killEffect = KillEffectType.SHARK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    },
    [self2.KILLEFFECT_FLOATAWAY] = {
        reward = {
            killEffect = KillEffectType.FLOAT_AWAY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.KILLEFFECT_LUNARDRAGON] = {
        reward = {
            killEffect = KillEffectType.LUNAR_DRAGON
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    },
    [self2.KILLEFFECT_PENGUINCRUSH] = {
        reward = {
            killEffect = KillEffectType.PENGUIN_CRUSH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_SOULLEAVE] = {
        reward = {
            killEffect = KillEffectType.SOUL_LEAVE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_SKELETON] = {
        reward = {
            killEffect = KillEffectType.SKELETON
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_WEBBEDUP] = {
        reward = {
            killEffect = KillEffectType.WEBBED_UP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_SNOWBALL] = {
        reward = {
            killEffect = KillEffectType.SNOWBALL
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.KILLEFFECT_GRAVESTONE] = {
        reward = {
            killEffect = KillEffectType.GRAVESTONE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_PIRATEGHOST] = {
        reward = {
            killEffect = KillEffectType.GHOST
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 63
        }
    },
    [self2.KILLEFFECT_PIRATEATTACK] = {
        reward = {
            killEffect = KillEffectType.PIRATE_SHIP_ATTACK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    },
    [self2.ANIMEMOTE_BEACHBALL] = {
        reward = {
            emote = EmoteType.BEACH_VOLLEY_BALL
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_149
        },
        bedcoinProduct = {
            bedcoinProductId = 61
        }
    },
    [self2.ANIMEMOTE_PIRATETREASURE] = {
        reward = {
            emote = EmoteType.PIRATE_TREASURE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.ANIMEMOTE_ICYDELIGHT] = {
        reward = {
            emote = EmoteType.ICY_DELIGHT
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_149
        },
        bedcoinProduct = {
            bedcoinProductId = 61
        }
    },
    [self2.ANIMEMOTE_CRABDANCE] = {
        reward = {
            emote = EmoteType.CRAB_DANCE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.ANIMEMOTE_COINFOUNTAIN] = {
        reward = {
            emote = EmoteType.COIN_FOUNTAIN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.LOBBYGADGET_WATERGUN] = {
        reward = {
            lobbyGadget = LobbyGadgetType.WATER_GUN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_GOLDENSNAKEPET] = {
        reward = {
            lobbyGadget = LobbyGadgetType.LNY_2025_GOLDEN_SNAKE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_149
        }
    },
    [self2.LOBBYGADGET_BEACHBALL] = {
        reward = {
            lobbyGadget = LobbyGadgetType.BEACHBALL
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_PARTYHATLAUNCHER] = {
        reward = {
            lobbyGadget = LobbyGadgetType.PARTY_HAT_LAUNCHER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_149
        }
    },
    [self2.LOBBYGADGET_PARTYBALLOONS] = {
        reward = {
            lobbyGadget = LobbyGadgetType.ANNIVERSARY_BALLOONS
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_SNOWBALLLAUNCHER] = {
        reward = {
            lobbyGadget = LobbyGadgetType.SNOWBALL_LAUNCHER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_SPIDERQUEENPET] = {
        reward = {
            lobbyGadget = LobbyGadgetType.HALLOWEEN_2024_SPIDER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.LOBBYGADGET_FROSTYHAMMER] = {
        reward = {
            lobbyGadget = LobbyGadgetType.FROSTY_HAMMER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_CRYPTSTAFF] = {
        reward = {
            lobbyGadget = LobbyGadgetType.NECROMANCER_STAFF
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        }
    },
    [self2.LOBBYGADGET_BLUNDERBUSS] = {
        reward = {
            lobbyGadget = LobbyGadgetType.BLUNDERBUSS
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_99
        },
        bedcoinProduct = {
            bedcoinProductId = 60
        }
    },
    [self2.LOBBYGADGET_CHICKEN_PET] = {
        reward = {
            lobbyGadget = LobbyGadgetType.CHICKEN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_249
        }
    },
    [self2.EMOTE_ALCHEMIST_YAP] = {
        reward = {
            emote = EmoteType.ALCHEMIST_YAP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARINA_ANGRY] = {
        reward = {
            emote = EmoteType.MARINA_ANGRY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_ARACHNE_OHMY] = {
        reward = {
            emote = EmoteType.ARACHNE_OHMY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_ARCHER_GLARE] = {
        reward = {
            emote = EmoteType.ARCHER_GLARE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_BAKER_SLY] = {
        reward = {
            emote = EmoteType.BAKER_SLY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_BAKER_SUS_STEW] = {
        reward = {
            emote = EmoteType.BAKER_SUS_STEW
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_BOT_SCARED] = {
        reward = {
            emote = EmoteType.BOT_SCARED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_BUILDER_BLEH] = {
        reward = {
            emote = EmoteType.BUILDER_BLEH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_CHICKEN_ATTACK] = {
        reward = {
            emote = EmoteType.CHICKEN_ATTACK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_COGSWORTH_IGNORED] = {
        reward = {
            emote = EmoteType.COGSWORTH_IGNORED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_CONQUEROR_SMIRK] = {
        reward = {
            emote = EmoteType.CONQUEROR_SMIRK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_DRAGON_ANGRY] = {
        reward = {
            emote = EmoteType.DRAGON_ANGRY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FARMER_CLEAN] = {
        reward = {
            emote = EmoteType.FARMER_CLEAN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FARMER_PUSHED] = {
        reward = {
            emote = EmoteType.FARMER_PUSHED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FARMER_SILENCED] = {
        reward = {
            emote = EmoteType.FARMER_SILENCED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FISHERMAN_SMILE] = {
        reward = {
            emote = EmoteType.FISHERMAN_SMILE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FISHERMAN_DOZE] = {
        reward = {
            emote = EmoteType.FISHERMAN_DOZE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_FROSTY_SILLY] = {
        reward = {
            emote = EmoteType.FROSTY_SILLY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_ISABEL_STUNNED] = {
        reward = {
            emote = EmoteType.ISABEL_STUNNED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_JADE_LAUGH] = {
        reward = {
            emote = EmoteType.JADE_LAUGH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_KAIDA_GLARE] = {
        reward = {
            emote = EmoteType.KAIDA_GLARE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_KAIDA_MOCK] = {
        reward = {
            emote = EmoteType.KAIDA_MOCK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LASSY_APPROVE] = {
        reward = {
            emote = EmoteType.LASSY_APPROVE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LASSY_CRY] = {
        reward = {
            emote = EmoteType.LASSY_CRY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LASSY_STOP] = {
        reward = {
            emote = EmoteType.LASSY_STOP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LUCIA_THROW] = {
        reward = {
            emote = EmoteType.LUCIA_THROW
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LYLA_FLOWERS] = {
        reward = {
            emote = EmoteType.LYLA_FLOWERS
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LYLA_LETTER_READ] = {
        reward = {
            emote = EmoteType.LYLA_LETTER_READ
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LYLA_SAD] = {
        reward = {
            emote = EmoteType.LYLA_SAD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_LYLA_SUS] = {
        reward = {
            emote = EmoteType.LYLA_SUS
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARCEL_TIME] = {
        reward = {
            emote = EmoteType.MARCEL_TIME
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARINA_HUH] = {
        reward = {
            emote = EmoteType.MARINA_HUH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARINA_ICECREAM] = {
        reward = {
            emote = EmoteType.MARINA_ICECREAM
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARINA_SURPRISED] = {
        reward = {
            emote = EmoteType.MARINA_SURPRISED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MARTIN_PLUSH] = {
        reward = {
            emote = EmoteType.MARTIN_PLUSH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MELODY_CHEER] = {
        reward = {
            emote = EmoteType.MELODY_CHEER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MELODY_STOP] = {
        reward = {
            emote = EmoteType.MELODY_STOP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MILO_ICE_CREAM] = {
        reward = {
            emote = EmoteType.MILO_ICE_CREAM
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_MINER_SNORE] = {
        reward = {
            emote = EmoteType.MINER_SNORE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_NOELLE_DOLL] = {
        reward = {
            emote = EmoteType.NOELLE_DOLL
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_NOELLE_SURRENDER] = {
        reward = {
            emote = EmoteType.NOELLE_SURRENDER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_PYRO_EXHAUSTED] = {
        reward = {
            emote = EmoteType.PYRO_EXHAUSTED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_RAMIL_PALM_OF_MY_HAND] = {
        reward = {
            emote = EmoteType.RAMIL_PALM_OF_MY_HAND
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_RAVEN_PLAN] = {
        reward = {
            emote = EmoteType.RAVEN_PLAN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_RISE_UP] = {
        reward = {
            emote = EmoteType.RISE_UP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_SILENCE] = {
        reward = {
            emote = EmoteType.SILENCE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_SKELETON_OMG] = {
        reward = {
            emote = EmoteType.SKELETON_OMG
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_SMOKE_DISSAPOINTED] = {
        reward = {
            emote = EmoteType.SMOKE_DISSAPOINTED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_SMOKE_VANISH] = {
        reward = {
            emote = EmoteType.SMOKE_VANISH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_STELLA_STAR_FOR_YOU] = {
        reward = {
            emote = EmoteType.STELLA_STAR_FOR_YOU
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_TALIYAH_FLUSHED] = {
        reward = {
            emote = EmoteType.TALIYAH_FLUSHED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_TALIYAH_RAINBOW] = {
        reward = {
            emote = EmoteType.TALIYAH_RAINBOW
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_TERRA_POWERUP] = {
        reward = {
            emote = EmoteType.TERRA_POWERUP
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_TRIXIE_MOCK] = {
        reward = {
            emote = EmoteType.TRIXIE_MOCK
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_WHIM_READING] = {
        reward = {
            emote = EmoteType.WHIM_READING
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_XUROT_DISSAPOINTED] = {
        reward = {
            emote = EmoteType.XUROT_DISSAPOINTED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_YAMINI_SLY] = {
        reward = {
            emote = EmoteType.YAMINI_SLY
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.EMOTE_ZARRAH_LOVE] = {
        reward = {
            emote = EmoteType.ZARRAH_LOVE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_69
        },
        bedcoinProduct = {
            bedcoinProductId = 59
        }
    },
    [self2.BEDSKIN_BALLOON] = {
        reward = {
            bedSkin = ItemSkinType.BED_BALLOON
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 65
        }
    },
    [self2.BEDSKIN_CRACKED_EGG] = {
        reward = {
            bedSkin = ItemSkinType.BED_CRACKED_EGG
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BEDSKIN_SKETCH] = {
        reward = {
            bedSkin = ItemSkinType.BED_SKETCH
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_199
        },
        bedcoinProduct = {
            bedcoinProductId = 65
        }
    },
    [self2.BEDSKIN_RACECAR] = {
        reward = {
            bedSkin = ItemSkinType.RACECAR_BED
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BEDSKIN_GOTHIC] = {
        reward = {
            bedSkin = ItemSkinType.BED_GOTHIC
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BEDSKIN_COFFIN] = {
        reward = {
            bedSkin = ItemSkinType.BED_COFFIN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BED_OVERGROWN] = {
        reward = {
            bedSkin = ItemSkinType.BED_OVERGROWN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BED_PIRATE] = {
        reward = {
            bedSkin = ItemSkinType.BED_PIRATE
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    },
    [self2.BED_SPIRIT] = {
        reward = {
            bedSkin = ItemSkinType.BED_SPIRIT
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BED_WIZARD] = {
        reward = {
            bedSkin = ItemSkinType.BED_WIZARD
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    },
    [self2.BED_SNOWMAN] = {
        reward = {
            bedSkin = ItemSkinType.BED_SNOWMAN
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.BED_VOID] = {
        reward = {
            bedSkin = ItemSkinType.BED_VOID
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_299
        }
    },
    [self2.WINEFFECT_SNOWBALL_RIDER] = {
        reward = {
            winEffect = WinEffectType.SNOW_BALL_RIDER
        },
        robuxProduct = {
            productId = self.DAILY_STORE_ITEM_399
        }
    }
}

return {
    RobuxDailyStoreDevProducts = t1,
    RobuxDailyStoreDevProduct = self,
    DailyStoreItem = self2,
    FixedDailyStoreItems = t8,
    DailyStoreItemMeta = t9,
    getDailyStoreItemMetadata = function(p1) -- line: 1546
        -- upvalues: t9 (copy)
        return t9[p1]
    end
}
