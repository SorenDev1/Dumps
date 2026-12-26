-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local ProjectileSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-type").ProjectileSkin
local getRankColor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").getRankColor
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SurvivalMonsterDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-monster-definitions").SurvivalMonsterDefinitions
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RankedGold = 1
t1[1] = "RankedGold"
self.RankedPlatinum = 2
t1[2] = "RankedPlatinum"
self.RankedDiamond = 3
t1[3] = "RankedDiamond"
self.RankedEmerald = 4
t1[4] = "RankedEmerald"
self.RankedNightmare = 5
t1[5] = "RankedNightmare"

local t4 = {
    [BedwarsKitSkin.DEFAULT] = {
        name = "",
        kit = nil,
        renderImage = ""
    },
    [BedwarsKitSkin.BARBARIAN_DEEP_VOID] = {
        name = "Deep Void Barbarian",
        kit = BedwarsKit.BARBARIAN,
        itemSkins = { ItemSkinType.RAGEBLADE_DEEP_VOID },
        renderImage = images.kits.barbarian.skins.kit_skin_barbarian_deep_void_render
    },
    [BedwarsKitSkin.BARBARIAN_VICTORIOUS] = {
        name = "Victorious Barbarian",
        kit = BedwarsKit.BARBARIAN,
        itemSkins = { ItemSkinType.RAGEBLADE_VICTORIOUS },
        renderImage = images.kits.barbarian.skins.kit_skin_barbarian_victorious_render
    },
    [BedwarsKitSkin.AXOLOTL_REINDEER] = {
        name = "Reindeer Trainer Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_axolotl_reindeer_render
    },
    [BedwarsKitSkin.TRIPLE_SHOT_DEMON_EMPRESS] = {
        name = "Demon Empress Vanessa",
        kit = BedwarsKit.TRIPLE_SHOT,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.TRIPLE_SHOT_DEMON_EMPRESS
        },
        itemSkins = {
            ItemSkinType.FEATHER_BOW_DEMON_EMPRESS_VANESSA,
            ItemSkinType.WOOD_BOW_DEMON_EMPRESS_VANESSA,
            ItemSkinType.WOOD_CROSSBOW_DEMON_EMPRESS_VANESSA,
            ItemSkinType.HEADHUNTER_DEMON_EMPRESS
        },
        renderImage = images.kits.triple_shot.skins.kit_skin_triple_shot_demon_empress_render
    },
    [BedwarsKitSkin.TRIPLE_SHOT_VALENTINE] = {
        name = "Valentine Vanessa",
        kit = BedwarsKit.TRIPLE_SHOT,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VALENTINE_VANESSA_KITSKIN
        },
        itemSkins = {
            ItemSkinType.WOOD_BOW_VALENTINE_VANESSA,
            ItemSkinType.WOOD_CROSSBOW_VALENTINE_VANESSA,
            ItemSkinType.HEADHUNTER_VALENTINE_VANESSA
        },
        multishot = {
            progressBarColor = Color3.fromRGB(255, 117, 179)
        },
        renderImage = images.kits.triple_shot.skins.kit_skin_triple_shot_valentine_render
    },
    [BedwarsKitSkin.VULCAN_LUNAR] = {
        name = "Lunar Vulcan",
        kit = BedwarsKit.VULCAN,
        itemSkins = {
            ItemSkinType.TABLET_LUNAR,
            ItemSkinType.CAMERA_TURRET_LUNAR
        },
        renderImage = images.kits.vulcan.skins.kit_skin_vulcan_lunar_render
    },
    [BedwarsKitSkin.FREIYA_TIGER_BRAWLER] = {
        name = "Tiger Brawler Freiya",
        kit = BedwarsKit.ICE_QUEEN,
        itemSkins = { ItemSkinType.ICE_SWORD_TIGER_BRAWLER },
        renderImage = images.kits.ice_queen.skins.kit_skin_freiya_tiger_brawler_render
    },
    [BedwarsKitSkin.DASHER_TIGER] = {
        name = "Year of the Tiger Yuzi",
        kit = BedwarsKit.DASHER,
        itemSkins = {
            ItemSkinType.WOOD_DAO_TIGER,
            ItemSkinType.STONE_DAO_TIGER,
            ItemSkinType.IRON_DAO_TIGER,
            ItemSkinType.DIAMOND_DAO_TIGER,
            ItemSkinType.EMERALD_DAO_TIGER
        },
        renderImage = images.kits.dasher.skins.kit_skin_dasher_tiger_render
    },
    [BedwarsKitSkin.MINER_SPACE] = {
        name = "Space Miner",
        kit = BedwarsKit.MINER,
        itemSkins = { ItemSkinType.MINER_PICKAXE_SPACE },
        renderImage = images.kits.miner.skins.kit_skin_miner_space_render,
        miner = {
            pickaxeSkinName = "MinerPickaxeSpace"
        }
    },
    [BedwarsKitSkin.MINER_SUMMER] = {
        name = "Beachday Miner",
        kit = BedwarsKit.MINER,
        itemSkins = { ItemSkinType.MINER_SHOVEL_SUMMER },
        renderImage = images.kits.miner.skins.kit_skin_miner_summer_render,
        miner = {
            pickaxeSkinName = "MinerShovelSummer",
            petrifyStatueColor = Color3.fromRGB(237, 207, 105),
            petrifyStatueMaterial = {
                materialVariant = "SandPixel"
            },
            pickaxeHitSounds = {
                GameSound.SAND_HIT_1,
                GameSound.SAND_HIT_2,
                GameSound.SAND_HIT_3,
                GameSound.SAND_HIT_4
            },
            statueBreakSound = GameSound.SAND_FALLING,
            hitParticleColor = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(237, 207, 105)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(179, 176, 171))
            })
        }
    },
    [BedwarsKitSkin.AERY_ACADEMY] = {
        name = "Academy Aery",
        kit = BedwarsKit.AERY,
        renderImage = images.kits.aery.skins.kit_skin_aery_academy_render,
        aery = {
            butterflyEffect = ReplicatedStorage.Assets.Effects.AeryButterflyPurple:Clone()
        }
    },
    [BedwarsKitSkin.MELODY_ROCKSTAR] = {
        name = "Rockstar Melody",
        kit = BedwarsKit.MELODY,
        renderImage = images.kits.melody.skins.kit_skin_melody_rockstar_render,
        itemSkins = { ItemSkinType.GUITAR_ROCKSTAR },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.ROCKSTAR_MELODY
        },
        melody = {
            guitarLoopSound = GameSound.GUITAR_LOOP_ROCKSTAR,
            guitarHealSound = GameSound.GUITAR_HEAL_1_ROCKSTAR
        }
    },
    [BedwarsKitSkin.BAKER_SPIRIT] = {
        name = "Spirit Baker",
        kit = BedwarsKit.BAKER,
        renderImage = images.kits.baker.skins.kit_skin_baker_spirit_render,
        itemSkins = {
            ItemSkinType.APPLE_SPIRIT,
            ItemSkinType.PIE_SPIRIT
        }
    },
    [BedwarsKitSkin.BAKER_VALENTINE] = {
        name = "Loveseeker Baker",
        kit = BedwarsKit.BAKER,
        renderImage = images.kits.baker.skins.kit_skin_baker_valentine_render,
        itemSkins = {
            ItemSkinType.APPLE_VALENTINE,
            ItemSkinType.PIE_VALENTINE,
            ItemSkinType.GOLDEN_APPLE_VALENTINE
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.LOVESEEKER_BAKER
        }
    },
    [BedwarsKitSkin.FARMER_CLETUS_VALENTINE] = {
        name = "Loveseeker Cletus",
        kit = BedwarsKit.FARMER_CLETUS,
        renderImage = images.kits.farmer_cletus.skins.kit_skin_farmer_cletus_valentine_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.LOVESEEKER_CLETUS
        }
    },
    [BedwarsKitSkin.AXOLOTL_EASTER_BUNNY] = {
        name = "Easter Bunny Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_axolotl_easter_bunny_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.EASTER_BUNNY_AMY
        }
    },
    [BedwarsKitSkin.FARMER_CLETUS_SPIRIT] = {
        name = "Spirit Farmer Cletus",
        kit = BedwarsKit.FARMER_CLETUS,
        renderImage = images.kits.farmer_cletus.skins.kit_skin_farmer_cletus_spirit_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.FARMER_CLETUS_SPIRIT_SKIN
        }
    },
    [BedwarsKitSkin.CYBER_DJ] = {
        name = "DJ Cyber",
        kit = BedwarsKit.CYBER,
        renderImage = images.kits.cyber.skins.kit_skin_cyber_dj_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.CYBER_DJ
        },
        cyber = {
            droneModelName = "cyber_dj_drone"
        }
    },
    [BedwarsKitSkin.SLEIGH_CONDUCTOR_CYBER] = {
        name = "Sleigh Conductor Cyber",
        releaseTime = 1796425200,
        kit = BedwarsKit.CYBER,
        renderImage = images.kits.cyber.skins.cyber_christmas,
        itemSkins = { ItemSkinType.TABLET_CHRISMAS },
        cyber = {
            droneModelName = "chrismas_drone",
            explodeSound = GameSound.CHRISMAS_DRONE_EXPLOSION,
            deploySound = GameSound.CHRISMAS_DRONE_DEPLOY,
            onHitSound = GameSound.CHRISMAS_DRONE_DAMAGE,
            loopSound = GameSound.CHRISMAS_DRONE_LOOP
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SLEIGH_CONDUCTOR_CYBER_KIT_SKIN
        }
    },
    [BedwarsKitSkin.YUZI_VICTORIOUS] = {
        name = "Victorious Yuzi",
        kit = BedwarsKit.DASHER,
        renderImage = images.kits.dasher.skins.kit_skin_yuzi_victorious_render,
        itemSkins = {
            ItemSkinType.WOOD_DAO_VICTORIOUS,
            ItemSkinType.STONE_DAO_VICTORIOUS,
            ItemSkinType.IRON_DAO_VICTORIOUS,
            ItemSkinType.DIAMOND_DAO_VICTORIOUS,
            ItemSkinType.EMERALD_DAO_VICTORIOUS
        }
    },
    [BedwarsKitSkin.SPIRIT_ASSASSIN_PRISMATIC] = {
        name = "Prismatic Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_spirit_assassin_prismatic_render
    },
    [BedwarsKitSkin.HANNAH_GHOST] = {
        name = "Ghost Hannah",
        kit = BedwarsKit.HANNAH,
        renderImage = images.kits.hannah.skins.kit_skin_hannah_ghost_render
    },
    [BedwarsKitSkin.BIGMAN_SPIRIT] = {
        name = "Spirit Eldertree",
        kit = BedwarsKit.BIGMAN,
        renderImage = images.kits.bigman.skins.kit_skin_bigman_spirit_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SPIRIT_ELDER_TREE
        }
    },
    [BedwarsKitSkin.DAVEY_GHOST] = {
        name = "Ghost Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_davey_ghost_render,
        itemSkins = { ItemSkinType.CANNON_GHOST }
    },
    [BedwarsKitSkin.DAVEY_DEEPSEA] = {
        name = "Deep Sea Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_davey_deepsea_render,
        itemSkins = { ItemSkinType.CANNON_DEEPSEA },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DEEP_SEA_PIRATE_DAVEY_KIT_SKIN
        }
    },
    [BedwarsKitSkin.HANNAH_VICTORIOUS] = {
        name = "Victorious Hannah",
        kit = BedwarsKit.HANNAH,
        renderImage = BedwarsImageId.HANNAH_VICTORIOUS_RENDER
    },
    [BedwarsKitSkin.COWGIRL_MUMMY] = {
        name = "Mummy Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.kit_skin_cowgirl_mummy_render,
        itemSkins = { ItemSkinType.LASSO_MUMMY },
        projectileSkins = { ProjectileSkin.MUMMY_LASSO },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.MUMMY_LASSY_SKIN
        }
    },
    [BedwarsKitSkin.VULCAN_VAMPIRE] = {
        name = "Vampire Vulcan",
        kit = BedwarsKit.VULCAN,
        renderImage = images.kits.vulcan.skins.kit_skin_vulcan_vampire_render,
        itemSkins = {
            ItemSkinType.TABLET_VAMPIRE,
            ItemSkinType.CAMERA_TURRET_VAMPIRE
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VAMPIRE_VULCAN_SKIN
        }
    },
    [BedwarsKitSkin.VULCAN_CREAM_SODA] = {
        name = "Cream Soda Vulcan",
        kit = BedwarsKit.VULCAN,
        renderImage = images.kits.vulcan.skins.kit_skin_vulcan_cream_soda_render,
        itemSkins = {
            ItemSkinType.TABLET_CREAM_SODA,
            ItemSkinType.CAMERA_TURRET_CREAM_SODA
        },
        vulcan = {
            projectileColor = Color3.new(0.45, 0.94, 0.38)
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.CREAM_SODA_VULCAN_KIT_SKIN
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_BLOOD_HARVEST] = {
        name = "Blood Harvest Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_blood_harvest_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.BLOOD_HARVEST_GRIM_REAPER
        },
        grimReaper = {
            soulModelName = "GrimReaperBloodHarvestSoul",
            consumeSound = GameSound.BLOOD_HARVEST_GRIM_REAPER_CONSUME,
            channelSound = GameSound.BLOOD_HARVEST_GRIM_REAPER_CHANNEL,
            beamColor = ColorSequence.new(Theme.mcRed)
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_EASTER] = {
        name = "Easter Rabbit Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_easter_render,
        grimReaper = {
            soulModelName = "GrimBunny_Egg",
            consumeSound = GameSound.EASTER_GRIM_REAPER_CONSUME,
            channelSound = GameSound.EASTER_GRIM_REAPER_CHANNEL,
            beamColor = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(227, 97, 209)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(102, 176, 235))
            })
        }
    },
    [BedwarsKitSkin.NECROMANCER_CHRISTMAS] = {
        name = "Cryptmas",
        kit = BedwarsKit.NECROMANCER,
        renderImage = images.kits.necromancer.skins.kit_skin_necromancer_christmas_render,
        itemSkins = { ItemSkinType.NECROMANCER_STAFF_CHRISTMAS },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.CRYPTMAS_KITSKIN
        }
    },
    [BedwarsKitSkin.CRYPTWRECKED] = {
        name = "Crypt-Wrecked",
        kit = BedwarsKit.NECROMANCER,
        renderImage = images.kits.necromancer.skins.kit_skin_cryptwrecked_render,
        itemSkins = { ItemSkinType.NECROMANCER_STAFF_WRECKED },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.CRYPT_WRECKED_KITSKIN
        }
    },
    [BedwarsKitSkin.SILENT_NIGHT_SPIRIT_ASSASSIN] = {
        name = "Silent Night Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_silent_night_spirit_assassin_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SILENT_NIGHT_EVELYNN_KIT_SKIN
        },
        spiritAssassin = {
            spinEffect = "silentnight_DaggerSpin",
            orbModelName = "silentnight_SpiritOrb",
            spiritDaggerIndicator = "silentnight_SpiritDagger",
            dagger = ItemSkinType.SILENTNIGHT_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.SILENTNIGHT_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.SILENTNIGHT_DAGGER_SLASH,
            daggerChargeSound = GameSound.SILENTNIGHT_DAGGER_CHARGE,
            arcColor = ColorUtil.hexColor(13759999)
        }
    },
    [BedwarsKitSkin.BIGMAN_CHRISTMAS] = {
        name = "Christmas Eldertree",
        kit = BedwarsKit.BIGMAN,
        renderImage = images.kits.bigman.skins.kit_skin_bigman_christmas_render
    },
    [BedwarsKitSkin.MINER_WINTER] = {
        name = "Winter Miner",
        kit = BedwarsKit.MINER,
        renderImage = images.kits.miner.skins.kit_skin_miner_winter_render,
        itemSkins = { ItemSkinType.MINER_PICKAXE_WINTER },
        miner = {
            pickaxeSkinName = "MinerPickaxeWinter",
            petrifyStatueColor = Color3.fromRGB(33, 245, 255),
            petrifyStatueMaterial = {
                material = Enum.Material.Ice
            },
            pickaxeHitSounds = {
                GameSound.MINER_STONE_HIT_1,
                GameSound.MINER_STONE_HIT_2,
                GameSound.MINER_STONE_HIT_3
            },
            statueBreakSound = GameSound.MINER_STONE_BREAK,
            hitParticleColor = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 232, 253)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(51, 199, 252))
            })
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN] = {
        name = "Victorious Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_gold_victorious_spirit_assassin_render,
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        },
        spiritAssassin = {
            spinEffect = "gold_victorious_DaggerSpin",
            orbModelName = "gold_victorious_SpiritOrb",
            spiritDaggerIndicator = "gold_victorious_SpiritDagger",
            dagger = ItemSkinType.GOLD_VICTORIOUS_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.GOLD_VICTORIOUS_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.GOLD_SPIRIT_DAGGER_SLASH,
            daggerChargeSound = GameSound.GOLD_SPIRIT_DAGGER_CHARGE,
            arcColor = ColorUtil.hexColor(16753692)
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_SPIRIT_ASSASSIN] = {
        name = "Victorious Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_platinum_victorious_spirit_assassin_render,
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        },
        spiritAssassin = {
            spinEffect = "platinum_victorious_DaggerSpin",
            orbModelName = "platinum_victorious_SpiritOrb",
            spiritDaggerIndicator = "platinum_victorious_SpiritDagger",
            dagger = ItemSkinType.PLATINUM_VICTORIOUS_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.PLATINUM_VICTORIOUS_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.PLAT_SPIRIT_DAGGER_SLASH,
            daggerChargeSound = GameSound.PLAT_SPIRIT_DAGGER_CHARGE,
            arcColor = ColorUtil.hexColor(63208)
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_SPIRIT_ASSASSIN] = {
        name = "Victorious Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_diamond_victorious_spirit_assassin_render,
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        },
        spiritAssassin = {
            spinEffect = "diamond_victorious_DaggerSpin",
            orbModelName = "diamond_victorious_SpiritOrb",
            spiritDaggerIndicator = "diamond_victorious_SpiritDagger",
            dagger = ItemSkinType.DIAMOND_VICTORIOUS_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.DIAMOND_VICTORIOUS_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.DIAMOND_SPIRIT_DAGGER_SLASH,
            daggerChargeSound = GameSound.DIAMOND_SPIRIT_DAGGER_CHARGE,
            arcColor = ColorUtil.hexColor(1391357)
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_SPIRIT_ASSASSIN] = {
        name = "Victorious Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = images.kits.spirit_assassin.skins.kit_skin_nightmare_victorious_spirit_assassin_render,
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        },
        spiritAssassin = {
            spinEffect = "nightmare_victorious_DaggerSpin",
            orbModelName = "nightmare_victorious_SpiritOrb",
            spiritDaggerIndicator = "nightmare_victorious_SpiritDagger",
            dagger = ItemSkinType.NIGHTMARE_VICTORIOUS_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.NIGHTMARE_VICTORIOUS_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.NIGHTMARE_SPIRIT_DAGGER_SLASH,
            daggerChargeSound = GameSound.NIGHTMARE_SPIRIT_DAGGER_CHARGE,
            arcColor = ColorUtil.hexColor(14890495)
        }
    },
    [BedwarsKitSkin.HANNAH_BUNNY] = {
        name = "Exeggutor Hannah",
        kit = BedwarsKit.HANNAH,
        renderImage = images.kits.hannah.skins.kit_skin_hannah_bunny_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.EXEGGCUTOR_HANNAH_KITSKIN
        }
    },
    [BedwarsKitSkin.BARBARIAN_BUNNY] = {
        name = "Barbunny",
        kit = BedwarsKit.BARBARIAN,
        renderImage = images.kits.barbarian.skins.kit_skin_barbarian_bunny_render,
        itemSkins = { ItemSkinType.RAGEBLADE_BUNNY },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.BARBUNNY_KITSKIN
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY] = {
        name = "Victorious Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_gold_victorious_davey_render,
        itemSkins = { ItemSkinType.GOLD_VICTORIOUS_CANNON },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_DAVEY] = {
        name = "Victorious Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_platinum_victorious_davey_render,
        itemSkins = { ItemSkinType.PLATINUM_VICTORIOUS_CANNON },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_DAVEY] = {
        name = "Victorious Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_diamond_victorious_davey_render,
        itemSkins = { ItemSkinType.DIAMOND_VICTORIOUS_CANNON },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        }
    },
    [BedwarsKitSkin.EMERALD_VICTORIOUS_DAVEY] = {
        name = "Victorious Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_emerald_victorious_davey_render,
        itemSkins = { ItemSkinType.EMERALD_VICTORIOUS_CANNON },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_DAVEY] = {
        name = "Victorious Davey",
        kit = BedwarsKit.DAVEY,
        renderImage = images.kits.davey.skins.kit_skin_nightmare_victorious_davey_render,
        itemSkins = { ItemSkinType.NIGHTMARE_VICTORIOUS_CANNON },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        }
    },
    [BedwarsKitSkin.BARBARIAN_CORRUPTED] = {
        name = "Corrupted Barbarian",
        kit = BedwarsKit.BARBARIAN,
        renderImage = images.kits.barbarian.skins.kit_skin_barbarian_corrupted_render,
        itemSkins = { ItemSkinType.RAGEBLADE_CORRUPTED }
    },
    [BedwarsKitSkin.DASHER_CURSED] = {
        name = "Hexed Yuzi",
        kit = BedwarsKit.DASHER,
        renderImage = images.kits.dasher.skins.kit_skin_dasher_cursed_render,
        itemSkins = {
            ItemSkinType.WOOD_DAO_CURSED,
            ItemSkinType.STONE_DAO_CURSED,
            ItemSkinType.IRON_DAO_CURSED,
            ItemSkinType.DIAMOND_DAO_CURSED,
            ItemSkinType.EMERALD_DAO_CURSED
        },
        yuzi = {
            cursedYuziSkin = true,
            dashChargingSound = GameSound.DAO_CURSED_CHARGING,
            dashSound = {
                GameSound.DAO_CURSED_DASH_1,
                GameSound.DAO_CURSED_DASH_2,
                GameSound.DAO_CURSED_DASH_3
            }
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD] = {
        name = "Victorious Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_victorious_gold_render,
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        },
        grimReaper = {
            soulModelName = "GrimReaperSoulGold",
            consumeSound = GameSound.GRIM_REAPER_VICTORIOUS_GOLD_START,
            channelSound = GameSound.GRIM_REAPER_VICTORIOUS_GOLD_LOOP,
            beamColor = ColorSequence.new(ColorUtil.hexColor(16753692))
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_PLATINUM] = {
        name = "Victorious Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_victorious_platinum_render,
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        },
        grimReaper = {
            soulModelName = "GrimReaperSoulPlatinum",
            consumeSound = GameSound.GRIM_REAPER_VICTORIOUS_PLAT_START,
            channelSound = GameSound.GRIM_REAPER_VICTORIOUS_PLAT_LOOP,
            beamColor = ColorSequence.new(ColorUtil.hexColor(63208))
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_DIAMOND] = {
        name = "Victorious Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_victorious_diamond_render,
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        },
        grimReaper = {
            soulModelName = "GrimReaperSoulDiamond",
            consumeSound = GameSound.GRIM_REAPER_VICTORIOUS_DIAMOND_START,
            channelSound = GameSound.GRIM_REAPER_VICTORIOUS_DIAMOND_LOOP,
            beamColor = ColorSequence.new(ColorUtil.hexColor(1391357))
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_EMERALD] = {
        name = "Victorious Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_victorious_emerald_render,
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        },
        grimReaper = {
            soulModelName = "GrimReaperSoulEmerald",
            consumeSound = GameSound.GRIM_REAPER_VICTORIOUS_EMERALD_START,
            channelSound = GameSound.GRIM_REAPER_VICTORIOUS_EMERALD_LOOP,
            beamColor = ColorSequence.new(getRankColor(RankTier.EMERALD))
        }
    },
    [BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_NIGHTMARE] = {
        name = "Victorious Grim Reaper",
        kit = BedwarsKit.GRIM_REAPER,
        renderImage = images.kits.grim_reaper.skins.kit_skin_grim_reaper_victorious_nightmare_render,
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        },
        grimReaper = {
            soulModelName = "GrimReaperSoulNightmare",
            consumeSound = GameSound.GRIM_REAPER_VICTORIOUS_NIGHTMARE_START,
            channelSound = GameSound.GRIM_REAPER_VICTORIOUS_NIGHTMARE_LOOP,
            beamColor = ColorSequence.new(ColorUtil.hexColor(14890495))
        }
    },
    [BedwarsKitSkin.FISHERMAN_CHROMA] = {
        name = "Chroma Fisherman",
        kit = BedwarsKit.FISHERMAN,
        renderImage = images.kits.fisherman.chroma_fisher,
        itemSkins = {
            ItemSkinType.FISHING_ROD_1_CHROMA,
            ItemSkinType.FISHING_ROD_2_CHROMA,
            ItemSkinType.FISHING_ROD_3_CHROMA
        },
        fisherman = {
            tier_one_pond = ReplicatedStorage.Assets.Effects.FishPondOneChroma,
            tier_two_pond = ReplicatedStorage.Assets.Effects.FishPondTwoChroma
        }
    },
    [BedwarsKitSkin.FISHERMAN_SPIRIT] = {
        name = "Spirit Fisherman",
        kit = BedwarsKit.FISHERMAN,
        renderImage = images.kits.fisherman.spirit_fisher,
        itemSkins = {
            ItemSkinType.FISHING_ROD_1_SPIRIT,
            ItemSkinType.FISHING_ROD_2_SPIRIT,
            ItemSkinType.FISHING_ROD_3_SPIRIT
        },
        fisherman = {
            tier_one_pond = ReplicatedStorage.Assets.Effects.FishPondOneSpirit,
            tier_two_pond = ReplicatedStorage.Assets.Effects.FishPondTwoSpirit,
            mini_game_start_sound = GameSound.SPIRIT_FISHER_GAME_START,
            cast_rod_sound = GameSound.SPIRIT_FISHER_CAST_ROD,
            minigame_progress_sound = GameSound.SPIRIT_FISHER_PROGRESS,
            splash_sound = GameSound.SPIRIT_FISHER_SPLASH,
            minigame_pull_sound = GameSound.SPIRIT_FISHER_PULL
        }
    },
    [BedwarsKitSkin.WARLOCK_CHRISTMAS_SPIRIT] = {
        name = "Christmas Spirit Warlock",
        kit = BedwarsKit.WARLOCK,
        renderImage = images.kits.warlock.skins.kit_skin_warlock_christmas_spirit_render,
        itemSkins = { ItemSkinType.WARLOCK_STAFF_CHRISTMAS_SPIRIT },
        eldric = {
            drainCastSound = GameSound.ELDRIC_CHRISTMAS_DRAIN_CAST,
            drainLoopSound = GameSound.ELDRIC_CHRISTMAS_DRAIN_LOOP,
            staffIcon = images.kits.warlock.skins.staff_icon
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.CHRISTMAS_SPIRIT_WARLOCK
        }
    },
    [BedwarsKitSkin.MILO_GRINCH] = {
        name = "Grinch Milo",
        kit = BedwarsKit.MIMIC,
        renderImage = images.kits.mimic.skins.kit_skin_milo_grinch_render,
        milo = {
            revealSound = GameSound.GRINCH_MILO_REVEAL,
            disguiseSound = GameSound.GRINCH_MILO_DISGUISE
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.GRINCH_MILO_KIT_SKIN
        }
    },
    [BedwarsKitSkin.MELODY_HOLIDAY_COZY] = {
        name = "Holiday Cozy Melody",
        kit = BedwarsKit.MELODY,
        renderImage = images.kits.melody.skins.kit_skin_melody_holiday_cozy_render,
        itemSkins = { ItemSkinType.GUITAR_HOLIDAY_COZY },
        melody = {
            guitarLoopSound = GameSound.GUITAR_LOOP_HOLIDAY_COZY,
            guitarHealSound = GameSound.GUITAR_HEAL_1_HOLIDAY_COZY,
            particleColor = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 20, 60)),
                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(34, 139, 34)),
                ColorSequenceKeypoint.new(0.66, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 215, 0))
            })
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.HOLIDAY_COZY_MELODY_KIT_SKIN
        }
    },
    [BedwarsKitSkin.MELODY_SIREN] = {
        name = "Siren Melody",
        kit = BedwarsKit.MELODY,
        renderImage = images.kits.melody.skins.kit_skin_melody_siren_render,
        itemSkins = { ItemSkinType.GUITAR_SIREN },
        melody = {
            guitarLoopSound = GameSound.GUITAR_LOOP_SIREN,
            guitarHealSound = GameSound.GUITAR_HEAL_1_SIREN,
            particleColor = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(227, 255, 255)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(33, 255, 237)),
                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(28, 148, 168)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 33, 46))
            })
        }
    },
    [BedwarsKitSkin.EMBER_KRAMPUS] = {
        name = "Krampus Ember",
        kit = BedwarsKit.EMBER,
        renderImage = images.kits.ember.skins.kit_skin_ember_krampus_render,
        itemSkins = { ItemSkinType.INFERNAL_SABER_KRAMPUS },
        ember = {
            swordChargeSound = GameSound.KRAMPUS_EMBER_SWORD_CHARGE,
            swordAttackSound = GameSound.KRAMPUS_EMBER_SWORD_ATTACK,
            spinEffectColors = {
                ring1 = Color3.fromRGB(255, 89, 89),
                ring2 = Color3.fromRGB(124, 156, 107),
                ring3 = Color3.fromRGB(253, 234, 141)
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.EMBER_CHRISTMAS_KIT_SKIN
        }
    },
    [BedwarsKitSkin.LYLA_FROST_QUEEN] = {
        name = "Frost Queen Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_lyla_frost_queen_render,
        itemSkins = {
            ItemSkinType.FLOWER_BOW_FROST_QUEEN,
            ItemSkinType.FLOWER_CROSSBOW_FROST_QUEEN,
            ItemSkinType.FLOWER_HEADHUNTER_FROST_QUEEN
        },
        lyla = {
            customFlowerName = "Flower_Frost_Queen",
            angryBeesSound = GameSound.FROSTQUEEN_LYLA_ANGRYBEES,
            flowerPlantSounds = {
                GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_1,
                GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_2,
                GameSound.FROSTQUEEN_LYLA_FLOWERPLANT_3
            },
            flowerBloomSound = GameSound.FLOWER_BLOOM
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.FROST_QUEEN_LYLA
        }
    },
    [BedwarsKitSkin.DRAGON_SWORD_LUNAR] = {
        name = "Dragon Sword Lian",
        kit = BedwarsKit.DRAGON_SWORD,
        renderImage = images.kits.dragon_sword.skins.kit_skin_dragon_sword_lunar_render,
        dragon_sword = {
            swordModel = ReplicatedStorage.Assets.Effects.DragonSwordLunar,
            swordDragonTransparentModel = ReplicatedStorage.Assets.Effects.DragonSwordLunarDragonTransparent,
            swordIcon = BedwarsImageId.CROSSED_SWORDS
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DRAGON_SWORD_LIAN_KITSKIN
        }
    },
    [BedwarsKitSkin.ARCHER_LUNAR_DRAGON] = {
        name = "Lunar Dragon Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_lunar_dragon_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_LUNAR_DRAGON,
            ItemSkinType.TACTICAL_CROSSBOW_LUNAR_DRAGON,
            ItemSkinType.TACTICAL_HEADHUNTER_LUNAR_DRAGON
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.LUNAR_DRAGON_ARCHER_KITSKIN
        }
    },
    [BedwarsKitSkin.BLOCK_KICKER_VOID] = {
        name = "Void Terra",
        kit = BedwarsKit.BLOCK_KICKER,
        renderImage = images.kits.block_kicker.skins.kit_skin_block_kicker_void_render,
        terra = {
            blockTransparency = 0.5,
            customBlock = ReplicatedStorage.Assets.Effects.Terra.VoidBlock,
            customBlockImpactEffect = ReplicatedStorage.Assets.Effects.Terra.VoidBlockImpactExplosion,
            blockKickSounds = {
                GameSound.TERRA_VOID_BLOCK_KICK,
                GameSound.TERRA_VOID_BLOCK_KICK_2,
                GameSound.TERRA_VOID_BLOCK_KICK_3,
                GameSound.TERRA_VOID_BLOCK_KICK_4
            },
            stompSound = GameSound.TERRA_VOID_STOMP
        }
    },
    [BedwarsKitSkin.OWL_FIRE] = {
        name = "Infernal Whisper",
        kit = BedwarsKit.OWL,
        renderImage = images.kits.owl.skins.kit_skin_owl_fire_render,
        itemSkins = { ItemSkinType.OWL_ORB_FIRE },
        owl = {
            owlModel = ReplicatedStorage.Assets.Effects.FireOwlShooter,
            projectileModel = ReplicatedStorage.Assets.Projectiles.fire_owl_projectile,
            owlCuteSound = {
                GameSound.FIRE_OWL_CUTE_1,
                GameSound.FIRE_OWL_CUTE_2
            },
            owlFlySound = GameSound.FIRE_OWL_FLY,
            owlShootSound = {
                GameSound.FIRE_OWL_SHOOT_1,
                GameSound.FIRE_OWL_SHOOT_2,
                GameSound.FIRE_OWL_SHOOT_3
            },
            owlHootSound = {
                GameSound.FIRE_OWL_HOOT_1,
                GameSound.FIRE_OWL_HOOT_2,
                GameSound.FIRE_OWL_HOOT_3,
                GameSound.FIRE_OWL_HOOT_4
            }
        }
    },
    [BedwarsKitSkin.TALIYAH_EASTER] = {
        name = "Easter Taliyah",
        kit = BedwarsKit.TALIYAH,
        renderImage = images.kits.taliyah.skins.kit_skin_taliyah_easter_render,
        taliyah = {
            entity = {
                helmetSkins = {
                    [ItemType.LEATHER_HELMET] = "leather_bunny_helmet",
                    [ItemType.IRON_HELMET] = "iron_bunny_helmet",
                    [ItemType.DIAMOND_HELMET] = "diamond_bunny_helmet",
                    [ItemType.EMERALD_HELMET] = "emerald_bunny_helmet",
                    [ItemType.VOID_HELMET] = "void_bunny_helmet"
                }
            }
        }
    },
    [BedwarsKitSkin.FREIYA_BUNNY] = {
        name = "Bunny Freiya",
        kit = BedwarsKit.ICE_QUEEN,
        renderImage = images.kits.ice_queen.skins.kit_skin_freiya_bunny_render,
        itemSkins = { ItemSkinType.ICE_SWORD_BUNNY },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.BUNNY_FREIYA_KITSKIN
        },
        freiya = {
            iceShardGradient = ColorSequence.new(Color3.fromRGB(166, 0, 201), Color3.fromRGB(247, 186, 255)),
            stackIndicatorColor = Color3.fromRGB(247, 186, 255),
            explodeSound = GameSound.BUNNY_FREIYA_EXPLODE,
            stackSound = GameSound.BUNNY_FREIYA_STACK,
            shardImages = {
                shard1 = images.effects.shards.carrot.shard_frame_1,
                shard2 = images.effects.shards.carrot.shard_frame_2,
                shard3 = images.effects.shards.carrot.shard_frame_3,
                shard4 = images.effects.shards.carrot.shard_frame_4,
                shardsOutline = images.effects.shards.carrot.shard_outline
            },
            effects = {
                idle = ReplicatedStorage.Assets.Effects.Freiya.BunnyKitSkin.FrostBiteIdle,
                explode = ReplicatedStorage.Assets.Effects.Freiya.BunnyKitSkin.FrostBiteExplode,
                maxStacks = ReplicatedStorage.Assets.Effects.Freiya.BunnyKitSkin.FrostBiteMaxStacks
            }
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_LYLA] = {
        name = "Victorious Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_gold_victorious_lyla_render,
        itemSkins = {
            ItemSkinType.GOLD_VICTORIOUS_FLOWER_BOW,
            ItemSkinType.GOLD_VICTORIOUS_FLOWER_CROSSBOW,
            ItemSkinType.GOLD_VICTORIOUS_FLOWER_HEADHUNTER
        },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        },
        lyla = {
            customFlowerName = "Flower_Gold_Victorious",
            angryBeesSound = GameSound.VICTORIOUS_LYLA_GOLD_ANGRYBEES,
            flowerPlantSounds = { GameSound.VICTORIOUS_LYLA_GOLD_FLOWERPLANT },
            flowerBloomSound = GameSound.VICTORIOUS_LYLA_GOLD_FLOWERBLOOM
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_LYLA] = {
        name = "Victorious Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_platinum_victorious_lyla_render,
        itemSkins = {
            ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_BOW,
            ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_CROSSBOW,
            ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_HEADHUNTER
        },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        },
        lyla = {
            customFlowerName = "Flower_Platinum_Victorious",
            angryBeesSound = GameSound.VICTORIOUS_LYLA_PLATINUM_ANGRYBEES,
            flowerPlantSounds = { GameSound.VICTORIOUS_LYLA_PLATINUM_FLOWERPLANT },
            flowerBloomSound = GameSound.VICTORIOUS_LYLA_PLATINUM_FLOWERBLOOM
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_LYLA] = {
        name = "Victorious Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_diamond_victorious_lyla_render,
        itemSkins = {
            ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_BOW,
            ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_CROSSBOW,
            ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_HEADHUNTER
        },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        },
        lyla = {
            customFlowerName = "Flower_Diamond_Victorious",
            angryBeesSound = GameSound.VICTORIOUS_LYLA_DIAMOND_ANGRYBEES,
            flowerPlantSounds = { GameSound.VICTORIOUS_LYLA_DIAMOND_FLOWERPLANT },
            flowerBloomSound = GameSound.VICTORIOUS_LYLA_DIAMOND_FLOWERBLOOM
        }
    },
    [BedwarsKitSkin.EMERALD_VICTORIOUS_LYLA] = {
        name = "Victorious Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_emerald_victorious_lyla_render,
        itemSkins = {
            ItemSkinType.EMERALD_VICTORIOUS_FLOWER_BOW,
            ItemSkinType.EMERALD_VICTORIOUS_FLOWER_CROSSBOW,
            ItemSkinType.EMERALD_VICTORIOUS_FLOWER_HEADHUNTER
        },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        },
        lyla = {
            customFlowerName = "Flower_Emerald_Victorious",
            angryBeesSound = GameSound.VICTORIOUS_LYLA_EMERALD_ANGRYBEES,
            flowerPlantSounds = { GameSound.VICTORIOUS_LYLA_EMERALD_FLOWERPLANT },
            flowerBloomSound = GameSound.VICTORIOUS_LYLA_EMERALD_FLOWERBLOOM
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_LYLA] = {
        name = "Victorious Lyla",
        kit = BedwarsKit.LYLA,
        renderImage = images.kits.lyla.skins.kit_skin_nightmare_victorious_lyla_render,
        itemSkins = {
            ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_BOW,
            ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_CROSSBOW,
            ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_HEADHUNTER
        },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        },
        lyla = {
            customFlowerName = "Flower_Nightmare_Victorious",
            angryBeesSound = GameSound.VICTORIOUS_LYLA_NIGHTMARE_ANGRYBEES,
            flowerPlantSounds = { GameSound.VICTORIOUS_LYLA_NIGHTMARE_FLOWERPLANT },
            flowerBloomSound = GameSound.VICTORIOUS_LYLA_NIGHTMARE_FLOWERBLOOM
        }
    },
    [BedwarsKitSkin.WIZARD_ANNIVERSARY] = {
        name = "Anniversary Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_wizard_anniversary_render,
        itemSkins = {
            ItemSkinType.WIZARD_STAFF_ANNIVERSARY,
            ItemSkinType.WIZARD_STAFF_2_ANNIVERSARY,
            ItemSkinType.WIZARD_STAFF_3_ANNIVERSARY
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(212, 135, 212), Color3.fromRGB(172, 117, 171)),
            shockwaveColor = ColorSequence.new(Color3.fromRGB(212, 135, 212), Color3.fromRGB(172, 117, 171))
        }
    },
    [BedwarsKitSkin.SHIELDER_SUMMER] = {
        name = "Infernal Surfer",
        kit = BedwarsKit.SHIELDER,
        renderImage = images.kits.shielder.skins.kit_skin_shielder_summer_render,
        itemSkins = { ItemSkinType.INFERNAL_SHIELD_SUMMER },
        shielder = {
            bubbleColor = Color3.fromRGB(158, 240, 255),
            effectColor = Color3.fromRGB(26, 99, 247),
            sound = {
                landingSound = GameSound.INFERNAL_SURFER_LAND,
                leapSound = GameSound.INFERNAL_SURFER_LEAP,
                launchSound = GameSound.INFERNAL_SURFER_CHARGE
            },
            effect = ReplicatedStorage.Assets.Effects.SummerShielderLanding
        }
    },
    [BedwarsKitSkin.JELLYFISH_PRISMATIC] = {
        name = "Prismatic Marina",
        kit = BedwarsKit.JELLYFISH,
        renderImage = images.kits.jellyfish.skins.kit_skin_jellyfish_prismatic_render
    },
    [BedwarsKitSkin.JELLYFISH_DESSERT] = {
        name = "Summertime Dessert Marina",
        kit = BedwarsKit.JELLYFISH,
        renderImage = images.kits.jellyfish.skins.kit_skin_jellyfish_dessert_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SUMMERTIME_DESSERT_MARINA
        }
    },
    [BedwarsKitSkin.MILO_AQUATIC] = {
        name = "Aquatic Milo",
        kit = BedwarsKit.MIMIC,
        renderImage = images.kits.mimic.skins.kit_skin_milo_aquatic_render,
        milo = {
            revealSound = GameSound.AQUATIC_MILO_REVEAL,
            disguiseSound = GameSound.AQUATIC_MILO_DISGUISE,
            blockEffect = ReplicatedStorage.Assets.Effects.AquaticMimicBlockEffect
        }
    },
    [BedwarsKitSkin.MILO_VAMPIRE] = {
        name = "Vampire Milo",
        kit = BedwarsKit.MIMIC,
        renderImage = images.kits.mimic.skins.kit_skin_milo_vampire_render,
        milo = {
            revealSound = GameSound.MILO_VAMPIRE_REVEAL,
            disguiseSound = GameSound.MILO_VAMPIRE_DISGUISE,
            pickpocketSounds = {
                GameSound.MILO_VAMPIRE_PICKPOCKET_1,
                GameSound.MILO_VAMPIRE_PICKPOCKET_2,
                GameSound.MILO_VAMPIRE_PICKPOCKET_3
            },
            blockEffect = ReplicatedStorage.Assets.Effects.VampireMiloBlockEffect
        }
    },
    [BedwarsKitSkin.SORCERER_ICE_QUEEN] = {
        name = "Frost Adder",
        kit = BedwarsKit.SORCERER,
        renderImage = images.kits.sorcerer.skins.kit_skin_sorcerer_ice_queen_render,
        sorcerer = {
            sound = {
                chargingLoop = GameSound.SORCERER_ICE_CHARGE_LOOP,
                chargeUpgrade1 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_1,
                chargeUpgrade2 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_2,
                chargeUpgrade3 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_3,
                projectileShot = GameSound.SORCERER_ICE_PROJECTILE_SHOT,
                projectileHit = GameSound.SORCERER_ICE_PROJECTILE_HIT
            }
        }
    },
    [BedwarsKitSkin.FISH_TANK_TINKER] = {
        name = "Fish Tank Hephaestus",
        kit = BedwarsKit.TINKER,
        renderImage = images.kits.tinker.skins.kit_skin_fish_tank_tinker_render,
        itemSkins = {
            ItemSkinType.FISH_TANK_WOOD_CHAINSAW,
            ItemSkinType.FISH_TANK_IRON_CHAINSAW,
            ItemSkinType.FISH_TANK_DIAMOND_CHAINSAW,
            ItemSkinType.FISH_TANK_EMERALD_CHAINSAW,
            ItemSkinType.FISH_TANK_VOID_CHAINSAW
        },
        tinker = {
            models = {
                MountType.FISH_TANK_TINKER,
                MountType.FISH_TANK_IRON_TINKER,
                MountType.FISH_TANK_DIAMOND_TINKER,
                MountType.FISH_TANK_EMERALD_TINKER,
                MountType.FISH_TANK_VOID_TINKER
            },
            sound = {
                footsteps = {
                    GameSound.FISH_TANK_TINKER_FOOTSTEP_1,
                    GameSound.FISH_TANK_TINKER_FOOTSTEP_2,
                    GameSound.FISH_TANK_TINKER_FOOTSTEP_3,
                    GameSound.FISH_TANK_TINKER_FOOTSTEP_4
                },
                explosion = GameSound.FISH_TANK_TINKER_EXPLODE,
                exit = GameSound.FISH_TANK_TINKER_EXIT,
                spawn = GameSound.FISH_TANK_TINKER_SPAWN,
                attack = GameSound.FISH_TANK_TINKER_ATTACK,
                spin = GameSound.FISH_TANK_TINKER_SPIN
            }
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD] = {
        name = "Victorious Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_gold_victorious_wizard_render,
        itemSkins = {
            ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF,
            ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF_2,
            ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF_3
        },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(233, 191, 21)),
            shockwaveSound = GameSound.GOLD_VICTORIOUS_WIZARD_SHOCKWAVE,
            shockwaveEffect = ReplicatedStorage.Assets.Effects.WizardShockwaveGold,
            lightningImpactEffect = ReplicatedStorage.Assets.Effects.WizardImpactGold,
            lightningStrikeCastSound = GameSound.VICTORIOUS_WIZARD_CAST,
            lightningStrikeOverlay = GameSound.GOLD_VICTORIOUS_WIZARD_LIGHTNING_OVERLAY
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_WIZARD] = {
        name = "Victorious Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_platinum_victorious_wizard_render,
        itemSkins = {
            ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF,
            ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF_2,
            ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF_3
        },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(98, 247, 230)),
            shockwaveSound = GameSound.PLATINUM_VICTORIOUS_WIZARD_SHOCKWAVE,
            shockwaveEffect = ReplicatedStorage.Assets.Effects.WizardShockwavePlatinum,
            lightningImpactEffect = ReplicatedStorage.Assets.Effects.WizardImpactPlatinum,
            lightningStrikeCastSound = GameSound.VICTORIOUS_WIZARD_CAST,
            lightningStrikeOverlay = GameSound.PLATINUM_VICTORIOUS_WIZARD_LIGHTNING_OVERLAY,
            lightningStrikeStaticOverlay = GameSound.PLATINUM_VICTORIOUS_WIZARD_STATIC_OVERLAY
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_WIZARD] = {
        name = "Victorious Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_diamond_victorious_wizard_render,
        itemSkins = {
            ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF,
            ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF_2,
            ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF_3
        },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(143, 218, 239)),
            shockwaveSound = GameSound.DIAMOND_VICTORIOUS_WIZARD_SHOCKWAVE,
            shockwaveEffect = ReplicatedStorage.Assets.Effects.WizardShockwaveDiamond,
            lightningImpactEffect = ReplicatedStorage.Assets.Effects.WizardImpactDiamond,
            lightningStrikeCastSound = GameSound.VICTORIOUS_WIZARD_CAST,
            lightningStrikeOverlay = GameSound.DIAMOND_VICTORIOUS_WIZARD_LIGHTNING_OVERLAY,
            lightningStrikeStaticOverlay = GameSound.DIAMOND_VICTORIOUS_WIZARD_STATIC_OVERLAY
        }
    },
    [BedwarsKitSkin.EMERALD_VICTORIOUS_WIZARD] = {
        name = "Victorious Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_emerald_victorious_wizard_render,
        itemSkins = {
            ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF,
            ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF_2,
            ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF_3
        },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(104, 250, 128), Color3.fromRGB(246, 246, 122)),
            shockwaveSound = GameSound.EMERALD_VICTORIOUS_WIZARD_SHOCKWAVE,
            shockwaveEffect = ReplicatedStorage.Assets.Effects.WizardShockwaveEmerald,
            lightningImpactEffect = ReplicatedStorage.Assets.Effects.WizardImpactEmerald,
            lightningStrikeCastSound = GameSound.VICTORIOUS_WIZARD_CAST,
            lightningStrikeOverlay = GameSound.EMERALD_VICTORIOUS_WIZARD_LIGHTNING_OVERLAY,
            lightningStrikeStaticOverlay = GameSound.EMERALD_VICTORIOUS_WIZARD_STATIC_OVERLAY
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_WIZARD] = {
        name = "Victorious Zeno",
        kit = BedwarsKit.WIZARD,
        renderImage = images.kits.wizard.skins.kit_skin_nightmare_victorious_wizard_render,
        itemSkins = {
            ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF,
            ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF_2,
            ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF_3
        },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        },
        wizard = {
            lightingStrikeColor = ColorSequence.new(Color3.fromRGB(209, 123, 210), Color3.fromRGB(132, 184, 206)),
            shockwaveSound = GameSound.NIGHTMARE_VICTORIOUS_WIZARD_SHOCKWAVE,
            shockwaveEffect = ReplicatedStorage.Assets.Effects.WizardShockwaveNightmare,
            lightningImpactEffect = ReplicatedStorage.Assets.Effects.WizardImpactNightmare,
            lightningStrikeCastSound = GameSound.VICTORIOUS_WIZARD_CAST,
            lightningStrikeOverlay = GameSound.NIGHTMARE_VICTORIOUS_WIZARD_LIGHTNING_OVERLAY,
            lightningStrikeStaticOverlay = GameSound.NIGHTMARE_VICTORIOUS_WIZARD_STATIC_OVERLAY
        }
    },
    [BedwarsKitSkin.GREAT_WOLF_SILAS] = {
        name = "Great Wolf Silas",
        kit = BedwarsKit.REBELLION_LEADER,
        renderImage = images.kits.rebellion_leader.skins.kit_skin_great_wolf_silas_render,
        rebellion_leader = {
            sound = {
                heal = GameSound.WOLF_REBELLION_HEAL,
                attack = GameSound.WOLF_REBELLION_ATTACK,
                shield = GameSound.WOLF_REBELLION_SHIELD,
                gainStack = GameSound.WOLF_REBELLION_GAIN_STACK
            },
            flagModel = ReplicatedStorage.Assets.Effects.GreatWolfRebellionFlag,
            auraEffect = {
                damageAura = ReplicatedStorage.Assets.Effects.RebellionDamageAuraHalloween,
                healingAura = ReplicatedStorage.Assets.Effects.RebellionHealingAuraHalloween
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.WOLF_SILAS_KIT_SKIN
        }
    },
    [BedwarsKitSkin.MUMMY_NAZAR] = {
        name = "Mummy Nazar",
        kit = BedwarsKit.NAZAR,
        renderImage = images.kits.nazar.skins.kit_skin_mummy_nazar_render,
        itemSkins = {
            ItemSkinType.LIFE_BOW_MUMMY,
            ItemSkinType.LIFE_CROSSBOW_MUMMY,
            ItemSkinType.LIFE_HEADHUNTER_MUMMY
        },
        nazar = {
            sound = {
                empowerEnable = GameSound.MUMMY_EMPOWER_ENABLE,
                empowerDisable = GameSound.MUMMY_EMPOWER_DISABLE,
                consume = GameSound.MUMMY_CONSUME_ACTIVATE
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.MUMMY_NAZAR_KIT_SKIN
        }
    },
    [BedwarsKitSkin.HALLOWEEN_WREN] = {
        name = "Halloween Wren",
        kit = BedwarsKit.BLACK_MARKET_TRADER,
        renderImage = images.kits.black_market_trader.skins.kit_skin_halloween_wren_render,
        itemSkins = { ItemSkinType.HALLOWEEN_BLACK_MARKET_SHOP },
        wren = {
            summonEffect = ReplicatedStorage.Assets.Effects.WrenHalloweenSummon
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.HALLOWEEN_WREN_KIT_SKIN
        }
    },
    [BedwarsKitSkin.BIGMAN_WITHERED] = {
        name = "Withered Eldertree",
        kit = BedwarsKit.BIGMAN,
        renderImage = images.kits.bigman.skins.kit_skin_bigman_withered_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.WITHERED_ELDERTREE_KIT_SKIN
        }
    },
    [BedwarsKitSkin.SNOWANGEL_KAIDA] = {
        name = "Snow Angel Kaida",
        releaseTime = 1767049200,
        kit = BedwarsKit.SUMMONER,
        renderImage = images.kits.summoner.skins.kit_skin_snowangel_kaida_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SNOW_ANGEL_KAIDA_KIT_SKIN
        },
        kaida = {
            dragon_head = ReplicatedStorage.Assets.Misc.Kaida.SnowAngel_Summoner_DragonHead,
            dragon_claw = ReplicatedStorage.Assets.Misc.Kaida.SnowAngel_Summoner_DragonClaw,
            summon_circle = ReplicatedStorage.Assets.Misc.Kaida.SnowAngel_Summoner_SummonCircle,
            clawAttackSounds = {
                GameSound.SNOWANGEL_SUMMONER_CLAW_ATTACK_1,
                GameSound.SNOWANGEL_SUMMONER_CLAW_ATTACK_2,
                GameSound.SNOWANGEL_SUMMONER_CLAW_ATTACK_3,
                GameSound.SNOWANGEL_SUMMONER_CLAW_ATTACK_4
            },
            summonChannelLoopSound = GameSound.SNOWANGEL_SUMMONER_SUMMON_CHANNEL_LOOP,
            summonFinishSound = GameSound.SNOWANGEL_SUMMONER_SUMMON_FINISH
        }
    },
    [BedwarsKitSkin.WITCH_KAIDA] = {
        name = "Witch Kaida",
        kit = BedwarsKit.SUMMONER,
        renderImage = images.kits.summoner.skins.kit_skin_witch_kaida_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.WITCH_KAIDA_KIT_SKIN
        },
        kaida = {
            dragon_head = ReplicatedStorage.Assets.Misc.Kaida.Witch_Summoner_DragonHead,
            dragon_claw = ReplicatedStorage.Assets.Misc.Kaida.Witch_Summoner_DragonClaw,
            summon_circle = ReplicatedStorage.Assets.Misc.Kaida.Witch_Summoner_SummonCircle
        }
    },
    [BedwarsKitSkin.PRISMATIC_KAIDA] = {
        name = "Prismatic Kaida",
        kit = BedwarsKit.SUMMONER,
        renderImage = images.kits.summoner.skins.kit_skin_prismatic_kaida_render
    },
    [BedwarsKitSkin.JELLYFISH_HOLIDAY] = {
        name = "Merry Marina",
        kit = BedwarsKit.JELLYFISH,
        renderImage = images.kits.jellyfish.skins.kit_skin_jellyfish_holiday_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.MERRY_MARINA_KIT_SKIN
        }
    },
    [BedwarsKitSkin.FESTIVE_LUMEN] = {
        name = "Festive Lumen",
        kit = BedwarsKit.LUMEN,
        renderImage = images.kits.lumen.skins.kit_skin_festive_lumen_render,
        itemSkins = { ItemSkinType.HEAVENLY_SWORD_FESTIVE_LUMEN },
        lumen = {
            swordAttackSound = GameSound.FESTIVE_LUMEN_SWORD_ATTACK,
            swordChargeSound = GameSound.FESTIVE_LUMEN_SWORD_CHARGE,
            heavenlySwordEffect = ReplicatedStorage.Assets.Effects.FestiveHeavenlySwordEffect,
            heavenlySwordWave = ItemType.FESTIVE_SWORD_WAVE,
            heavenlySwordWave1 = ItemType.FESTIVE_SWORD_WAVE1
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL] = {
        name = "Victorious Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.gold_lassy,
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
            variantIconColor = getRankColor(RankTier.GOLD),
            variantValue = self.RankedGold
        },
        itemSkins = { ItemSkinType.LASSO_GOLD_VICTORIOUS_COWGIRL },
        projectileSkins = { ProjectileSkin.LASSO_GOLD_VICTORIOUS_COWGIRL },
        lassy = {
            lassoSwingSound = GameSound.VICTORIOUS_LASSO_CHARGE_LOOP,
            lassoThrowSound = GameSound.VICTORIOUS_LASSO_THROW,
            lassoHitSound = GameSound.VICTORIOUS_LASSO_GRAB_GOLD
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_COWGIRL] = {
        name = "Victorious Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.plat_lassy,
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
            variantIconColor = getRankColor(RankTier.PLATINUM),
            variantValue = self.RankedPlatinum
        },
        itemSkins = { ItemSkinType.LASSO_PLATINUM_VICTORIOUS_COWGIRL },
        projectileSkins = { ProjectileSkin.LASSO_PLATINUM_VICTORIOUS_COWGIRL },
        lassy = {
            lassoSwingSound = GameSound.VICTORIOUS_LASSO_CHARGE_LOOP,
            lassoThrowSound = GameSound.VICTORIOUS_LASSO_THROW,
            lassoHitSound = GameSound.VICTORIOUS_LASSO_GRAB_PLATINUM
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_COWGIRL] = {
        name = "Victorious Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.diamond_lassy,
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
            variantIconColor = getRankColor(RankTier.DIAMOND),
            variantValue = self.RankedDiamond
        },
        itemSkins = { ItemSkinType.LASSO_DIAMOND_VICTORIOUS_COWGIRL },
        projectileSkins = { ProjectileSkin.LASSO_DIAMOND_VICTORIOUS_COWGIRL },
        lassy = {
            lassoSwingSound = GameSound.VICTORIOUS_LASSO_CHARGE_LOOP,
            lassoThrowSound = GameSound.VICTORIOUS_LASSO_THROW,
            lassoHitSound = GameSound.VICTORIOUS_LASSO_GRAB_DIAMOND
        }
    },
    [BedwarsKitSkin.EMERALD_VICTORIOUS_COWGIRL] = {
        name = "Victorious Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.emerald_lassy,
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        },
        itemSkins = { ItemSkinType.LASSO_EMERALD_VICTORIOUS_COWGIRL },
        projectileSkins = { ProjectileSkin.LASSO_EMERALD_VICTORIOUS_COWGIRL },
        lassy = {
            lassoSwingSound = GameSound.VICTORIOUS_LASSO_CHARGE_LOOP,
            lassoThrowSound = GameSound.VICTORIOUS_LASSO_THROW,
            lassoHitSound = GameSound.VICTORIOUS_LASSO_GRAB_EMERALD
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_COWGIRL] = {
        name = "Victorious Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.nightmare_lasssy,
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
            variantIconColor = getRankColor(RankTier.NIGHTMARE),
            variantValue = self.RankedNightmare
        },
        itemSkins = { ItemSkinType.LASSO_NIGHTMARE_VICTORIOUS_COWGIRL },
        projectileSkins = { ProjectileSkin.LASSO_NIGHTMARE_VICTORIOUS_COWGIRL },
        lassy = {
            lassoSwingSound = GameSound.VICTORIOUS_LASSO_CHARGE_LOOP,
            lassoThrowSound = GameSound.VICTORIOUS_LASSO_THROW,
            lassoHitSound = GameSound.VICTORIOUS_LASSO_GRAB_NIGHTMARE
        }
    },
    [BedwarsKitSkin.WRANGLER_REINDEER_LASSY] = {
        name = "Wrangler Reindeer Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = images.kits.cowgirl.skins.kit_skin_wrangler_reindeer_lassy_render,
        itemSkins = { ItemSkinType.LASSO_WRANGLER_REINDEER_LASSY },
        projectileSkins = { ProjectileSkin.WRANGLER_REINDEER_LASSO },
        lassy = {
            lassoSwingSound = GameSound.WRANGLER_REINDEER_LASSO_CHARGE,
            lassoThrowSound = GameSound.WRANGLER_REINDEER_LASSO_THROW,
            lassoHitSound = GameSound.WRANGLER_REINDEER_LASSO_HIT
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.REINDEER_WRANGLER_LASSY
        }
    },
    [BedwarsKitSkin.HOLIDAY_WREN] = {
        name = "Jovial Wren",
        kit = BedwarsKit.BLACK_MARKET_TRADER,
        renderImage = images.kits.black_market_trader.skins.kit_skin_holiday_wren_render,
        itemSkins = { ItemSkinType.HOLIDAY_BLACK_MARKET_SHOP },
        wren = {
            summonEffect = ReplicatedStorage.Assets.Effects.WrenHolidaySummon
        }
    },
    [BedwarsKitSkin.NUTCRACKER_BUILDER] = {
        name = "Nutcracker Builder",
        kit = BedwarsKit.BUILDER,
        renderImage = images.kits.builder.skins.kit_skin_nutcracker_builder_render,
        itemSkins = {
            ItemSkinType.NUTCRACKER_HAMMER,
            ItemSkinType.CHRISTMAS_DRAWBRIDGE,
            ItemSkinType.CHRISTMAS_SCAFFOLD
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.NUTCRACKER_BUILDER
        }
    },
    [BedwarsKitSkin.DASHER_SNOW_RABBIT] = {
        name = "Snow Rabbit Yuzi",
        kit = BedwarsKit.DASHER,
        renderImage = images.kits.dasher.skins.kit_skin_dasher_snow_rabbit_render,
        itemSkins = {
            ItemSkinType.WOOD_DAO_SNOW_RABBIT,
            ItemSkinType.STONE_DAO_SNOW_RABBIT,
            ItemSkinType.IRON_DAO_SNOW_RABBIT,
            ItemSkinType.DIAMOND_DAO_SNOW_RABBIT,
            ItemSkinType.EMERALD_DAO_SNOW_RABBIT
        },
        yuzi = {
            soundVolume = 0.6,
            dashChargingSound = GameSound.DAO_SNOW_RABBIT_CHARGING,
            dashSound = {
                GameSound.DAO_SNOW_RABBIT_DASH_1,
                GameSound.DAO_SNOW_RABBIT_DASH_2,
                GameSound.DAO_SNOW_RABBIT_DASH_3
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.SNOW_RABBIT_YUZI_KIT_SKIN
        }
    },
    [BedwarsKitSkin.GOLD_VICTORIOUS_TRITON] = {
        name = "Victorious Triton",
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_gold_victorious_triton_render,
        itemSkins = { ItemSkinType.GOLD_VICTORIOUS_TRITON },
        projectileSkins = { ProjectileSkin.GOLD_VICTORIOUS_TRITON },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        },
        triton = {
            leapSound = GameSound.VICTORIOUS_TRITON_GOLD_LEAP,
            throwSound = GameSound.VICTORIOUS_TRITON_GOLD_THROW
        }
    },
    [BedwarsKitSkin.PLATINUM_VICTORIOUS_TRITON] = {
        name = "Victorious Triton",
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_platinum_victorious_triton_render,
        itemSkins = { ItemSkinType.PLATINUM_VICTORIOUS_TRITON },
        projectileSkins = { ProjectileSkin.PLATINUM_VICTORIOUS_TRITON },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        },
        triton = {
            leapSound = GameSound.VICTORIOUS_TRITON_PLATINUM_LEAP,
            throwSound = GameSound.VICTORIOUS_TRITON_PLATINUM_THROW
        }
    },
    [BedwarsKitSkin.DIAMOND_VICTORIOUS_TRITON] = {
        name = "Victorious Triton",
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_diamond_victorious_triton_render,
        itemSkins = { ItemSkinType.DIAMOND_VICTORIOUS_TRITON },
        projectileSkins = { ProjectileSkin.DIAMOND_VICTORIOUS_TRITON },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        },
        triton = {
            leapSound = GameSound.VICTORIOUS_TRITON_DIAMOND_LEAP,
            throwSound = GameSound.VICTORIOUS_TRITON_DIAMOND_THROW
        }
    },
    [BedwarsKitSkin.EMERALD_VICTORIOUS_TRITON] = {
        name = "Victorious Triton",
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_emerald_victorious_triton_render,
        itemSkins = { ItemSkinType.EMERALD_VICTORIOUS_TRITON },
        projectileSkins = { ProjectileSkin.EMERALD_VICTORIOUS_TRITON },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        },
        triton = {
            leapSound = GameSound.VICTORIOUS_TRITON_EMERALD_LEAP,
            throwSound = GameSound.VICTORIOUS_TRITON_EMERALD_THROW
        }
    },
    [BedwarsKitSkin.NIGHTMARE_VICTORIOUS_TRITON] = {
        name = "Victorious Triton",
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_nightmare_victorious_triton_render,
        itemSkins = { ItemSkinType.NIGHTMARE_VICTORIOUS_TRITON },
        projectileSkins = { ProjectileSkin.NIGHTMARE_VICTORIOUS_TRITON },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        },
        triton = {
            leapSound = GameSound.VICTORIOUS_TRITON_NIGHTMARE_LEAP,
            throwSound = GameSound.VICTORIOUS_TRITON_NIGHTMARE_THROW
        }
    },
    [BedwarsKitSkin.DEMON_TRITON] = {
        name = "Demon Triton",
        releaseTime = 1762293445,
        kit = BedwarsKit.HARPOON,
        renderImage = images.kits.harpoon.skins.kit_skin_demon_triton_render,
        itemSkins = { ItemSkinType.DEMON_TRITON },
        projectileSkins = { ProjectileSkin.DEMON_TRITON },
        triton = {
            leapSound = GameSound.DEMON_TRITON_LEAP,
            throwSound = GameSound.DEMON_TRITON_THROW,
            hitPartSound = GameSound.DEMON_TRITON_HIT_PART,
            hitEnemySound = GameSound.DEMON_TRITON_HIT_ENEMY
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DEMON_TRITON_KIT_SKIN
        }
    },
    [BedwarsKitSkin.HANNAH_LUNAR] = {
        name = "Lunar Hannah",
        kit = BedwarsKit.HANNAH,
        renderImage = images.kits.hannah.skins.kit_skin_hannah_lunar_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.LUNAR_HANNAH_KIT_SKIN
        }
    },
    [BedwarsKitSkin.VOID_WALKER_HARLEQUIN] = {
        name = "Harlequin Trixie",
        kit = BedwarsKit.VOID_WALKER,
        renderImage = BedwarsImageId.VOID_WALKER_HARLEQUIN_RENDER,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VOID_WALKER_HARLEQUIN
        }
    },
    [BedwarsKitSkin.BONE_SKOLL] = {
        name = "NecroSoul Skoll",
        kit = BedwarsKit.VOID_HUNTER,
        renderImage = images.kits.void_hunter.skins.kit_skin_bone_skoll_render,
        skoll = {
            wolfModel = ReplicatedStorage.Assets.Misc.Skoll.VoidHunter_BoneWolfProjectile,
            hitEffectColor = Color3.fromRGB(208, 255, 108),
            detonateEffectColor = Color3.fromRGB(208, 255, 108),
            markEffectColor = Color3.fromRGB(208, 255, 108),
            detonateSounds = {
                GameSound.VOID_HUNTER_BONE_DETONATE_1,
                GameSound.VOID_HUNTER_BONE_DETONATE_2
            },
            projectileFireSounds = {
                GameSound.VOID_HUNTER_BONE_PROJECTILE_FIRE_1,
                GameSound.VOID_HUNTER_BONE_PROJECTILE_FIRE_2,
                GameSound.VOID_HUNTER_BONE_PROJECTILE_FIRE_3
            },
            projectileHitSounds = {
                GameSound.VOID_HUNTER_BONE_PROJECTILE_HIT_1,
                GameSound.VOID_HUNTER_BONE_PROJECTILE_HIT_2,
                GameSound.VOID_HUNTER_BONE_PROJECTILE_HIT_3
            },
            chasingLoopSound = GameSound.VOID_HUNTER_BONE_CHASING_LOOP
        }
    },
    [BedwarsKitSkin.VOID_KNIGHT_ICE] = {
        name = "Winterforged Void Knight",
        kit = BedwarsKit.VOID_KNIGHT,
        renderImage = BedwarsImageId.VOID_KNIGHT_ICE_RENDER,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VOID_KNIGHT_ICE
        },
        itemSkins = {
            ItemSkinType.NOCTIUM_BLADE_ICE,
            ItemSkinType.NOCTIUM_BLADE_2_ICE,
            ItemSkinType.NOCTIUM_BLADE_3_ICE,
            ItemSkinType.NOCTIUM_BLADE_4_ICE
        },
        void_knight = {
            ascendSound = GameSound.VOID_KNIGHT_ASCEND_ICE,
            consumeSound = GameSound.VOID_KNIGHT_CONSUME_ICE,
            levelUpSounds = {
                GameSound.VOID_KNIGHT_LEVEL_UP_1_ICE,
                GameSound.VOID_KNIGHT_LEVEL_UP_2_ICE,
                GameSound.VOID_KNIGHT_LEVEL_UP_3_ICE,
                GameSound.VOID_KNIGHT_LEVEL_UP_4_ICE
            },
            shieldBreakSound = GameSound.VOID_KNIGHT_SHIELD_BREAK_ICE,
            shieldDamageSounds = {
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_1_ICE,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_2_ICE,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_3_ICE,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_4_ICE
            }
        }
    },
    [BedwarsKitSkin.VOID_KNIGHT_PUMPKIN] = {
        name = "Pumpkin Void Knight",
        releaseTime = 1762293445,
        kit = BedwarsKit.VOID_KNIGHT,
        renderImage = BedwarsImageId.VOID_KNIGHT_PUMPKIN_RENDER,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VOID_KNIGHT_PUMPKIN_KIT_SKIN
        },
        itemSkins = {
            ItemSkinType.NOCTIUM_BLADE_PUMPKIN,
            ItemSkinType.NOCTIUM_BLADE_2_PUMPKIN,
            ItemSkinType.NOCTIUM_BLADE_3_PUMPKIN,
            ItemSkinType.NOCTIUM_BLADE_4_PUMPKIN
        },
        void_knight = {
            ascendSound = GameSound.VOID_KNIGHT_ASCEND_PUMPKIN,
            consumeSound = GameSound.VOID_KNIGHT_CONSUME_PUMPKIN,
            levelUpSounds = {
                GameSound.VOID_KNIGHT_LEVEL_UP_1_PUMPKIN,
                GameSound.VOID_KNIGHT_LEVEL_UP_2_PUMPKIN,
                GameSound.VOID_KNIGHT_LEVEL_UP_3_PUMPKIN,
                GameSound.VOID_KNIGHT_LEVEL_UP_4_PUMPKIN
            },
            shieldBreakSound = GameSound.VOID_KNIGHT_SHIELD_BREAK_PUMPKIN,
            shieldDamageSounds = {
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_1_PUMPKIN,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_2_PUMPKIN,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_3_PUMPKIN,
                GameSound.VOID_KNIGHT_SHIELD_DAMAGE_4_PUMPKIN
            }
        }
    },
    [BedwarsKitSkin.UMA_EASTER_BUNNY] = {
        name = "Bunny Uma",
        kit = BedwarsKit.SPIRIT_SUMMONER,
        renderImage = BedwarsImageId.UMA_EASTER_SKIN_RENDER,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.UMA_EASTER_KIT_SKIN
        },
        uma = {
            attackSpirit = ReplicatedStorage.Assets.Misc.AttackSpiritEaster,
            healSpirit = ReplicatedStorage.Assets.Misc.HealSpiritEaster,
            healSpiritAppearSound = GameSound.HEAL_SPIRIT_EASTER_APPEAR,
            attackSpiritAppearSound = GameSound.ATTACK_SPIRIT_EASTER_APPEAR,
            spiritSummonedSound = GameSound.SPIRIT_EASTER_SUMMON,
            attackSpiritThrowSound = GameSound.ATTACK_SPIRIT_EASTER_THROW,
            healSpiritThrowSound = GameSound.HEAL_SPIRIT_EASTER_THROW
        },
        itemSkins = { ItemSkinType.SPIRIT_STAFF_EASTER },
        projectileSkins = {
            ProjectileSkin.UMA_EASTER_ATTACK_SPIRIT,
            ProjectileSkin.UMA_EASTER_HEAL_SPIRIT
        }
    },
    [BedwarsKitSkin.EASTER_GROVE] = {
        name = "Easter Egg Grove",
        kit = BedwarsKit.SPIRIT_GARDENER,
        renderImage = images.kits.spirit_gardener.skins.kit_skin_easter_grove_render,
        itemSkins = {
            ItemSkinType.TEARBLOOM_FLOWER_EASTER,
            ItemSkinType.CRYSTALHEART_FLOWER_EASTER,
            ItemSkinType.SOULVINE_FLOWER_EASTER
        },
        grove = {
            channelEffect = ReplicatedStorage.Assets.Effects.SpiritGardenerChannelEffectEaster,
            buffEffect = ReplicatedStorage.Assets.Effects.SoulvineBuffEffectEaster,
            buffAppliedSound = GameSound.GROVE_EASTER_BUFF,
            collectStartSound = GameSound.GROVE_EASTER_COLLECT_START,
            collectedSound = GameSound.GROVE_EASTER_COLLECTED,
            channelLoopSound = GameSound.GROVE_EASTER_CHANNEL_LOOP,
            indicatorRingColor = Color3.fromRGB(34, 112, 134),
            indicatorPreviewTint = Color3.fromRGB(128, 187, 219)
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.GROVE_EASTER_EGG_KIT_SKIN
        }
    },
    [BedwarsKitSkin.AMY_VICTORIOUS_GOLD] = {
        name = "Victorious Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_amy_victorious_gold_render,
        amy = {
            applyVariantAxolotlTextures = true,
            buffSound = GameSound.AMY_VICTORIOUS_BUFF_GOLD,
            breakAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_gold,
            damageAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_gold,
            shieldAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_gold,
            healthRegenAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_gold
        },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(16753692),
            variantValue = self.RankedGold
        }
    },
    [BedwarsKitSkin.AMY_VICTORIOUS_PLATINUM] = {
        name = "Victorious Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_amy_victorious_platinum_render,
        amy = {
            applyVariantAxolotlTextures = true,
            buffSound = GameSound.AMY_VICTORIOUS_BUFF_PLATINUM,
            breakAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_platinum,
            damageAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_platinum,
            shieldAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_platinum,
            healthRegenAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_platinum
        },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(63208),
            variantValue = self.RankedPlatinum
        }
    },
    [BedwarsKitSkin.AMY_VICTORIOUS_DIAMOND] = {
        name = "Victorious Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_amy_victorious_diamond_render,
        amy = {
            applyVariantAxolotlTextures = true,
            buffSound = GameSound.AMY_VICTORIOUS_BUFF_DIAMOND,
            breakAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_diamond,
            damageAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_diamond,
            shieldAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_diamond,
            healthRegenAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_diamond
        },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(1391357),
            variantValue = self.RankedDiamond
        }
    },
    [BedwarsKitSkin.AMY_VICTORIOUS_EMERALD] = {
        name = "Victorious Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_amy_victorious_emerald_render,
        amy = {
            applyVariantAxolotlTextures = true,
            buffSound = GameSound.AMY_VICTORIOUS_BUFF_EMERALD,
            breakAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_emerald,
            damageAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_emerald,
            shieldAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_emerald,
            healthRegenAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_emerald
        },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        }
    },
    [BedwarsKitSkin.AMY_VICTORIOUS_NIGHTMARE] = {
        name = "Victorious Amy",
        kit = BedwarsKit.AXOLOTL,
        renderImage = images.kits.axolotl.skins.kit_skin_amy_victorious_nightmare_render,
        amy = {
            applyVariantAxolotlTextures = true,
            buffSound = GameSound.AMY_VICTORIOUS_BUFF_NIGHTMARE,
            breakAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_nightmare,
            damageAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_nightmare,
            shieldAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_nightmare,
            healthRegenAxolotl = ReplicatedStorage.Assets.Misc.VictoriousAxolotl.axolotl_nightmare
        },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
            variantIconColor = ColorUtil.hexColor(14890495),
            variantValue = self.RankedNightmare
        }
    },
    [BedwarsKitSkin.SPIRIT_AGNI] = {
        name = "Spirit Agni",
        kit = BedwarsKit.AGNI,
        renderImage = images.kits.agni.skins.kit_skin_spirit_agni_render,
        itemSkins = { ItemSkinType.SPIRIT_GRENADE },
        agni = {
            clusterBomb = ReplicatedStorage.Assets.Misc.SpiritClusterMiniBomb,
            clusterBombExplosionEffect = ReplicatedStorage.Assets.Effects.ClusterBombPop,
            satchelSound = GameSound.SPIRIT_AGNI_SATCHEL,
            clusterExplodeSounds = {
                GameSound.SPIRIT_AGNI_CLUSTER_EXPLOSION_1,
                GameSound.SPIRIT_AGNI_CLUSTER_EXPLOSION_2,
                GameSound.SPIRIT_AGNI_CLUSTER_EXPLOSION_3
            },
            clusterSpawnSounds = {
                GameSound.SPIRIT_AGNI_CLUSTER_SPAWN_1,
                GameSound.SPIRIT_AGNI_CLUSTER_SPAWN_2,
                GameSound.SPIRIT_AGNI_CLUSTER_SPAWN_3
            }
        },
        projectileSkins = { ProjectileSkin.SPIRIT_AGNI_CLUSTER_BOMB }
    },
    [BedwarsKitSkin.DODO_WHISPER] = {
        name = "Dodo Whisper",
        kit = BedwarsKit.OWL,
        renderImage = BedwarsImageId.DODO_WHISPER_KIT_RENDER,
        owl = {
            owlModel = ReplicatedStorage.Assets.Effects.DodoOwlShooter,
            owlCuteSound = {
                GameSound.DODO_OWL_CUTE_HOOT_1,
                GameSound.DODO_OWL_CUTE_HOOT_2
            },
            owlFlySound = GameSound.DODO_OWL_FLAPPING_LOOP,
            owlShootSound = {
                GameSound.DODO_OWL_PROJECTILE_SHOT_1,
                GameSound.DODO_OWL_PROJECTILE_SHOT_2,
                GameSound.DODO_OWL_PROJECTILE_SHOT_3
            },
            owlHootSound = {
                GameSound.DODO_OWL_HOOT_1,
                GameSound.DODO_OWL_HOOT_2,
                GameSound.DODO_OWL_HOOT_3
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DODO_WHISPER_KIT_SKIN
        }
    },
    [BedwarsKitSkin.DODO_EVELYNN] = {
        name = "Dodo Evelynn",
        kit = BedwarsKit.SPIRIT_ASSASSIN,
        renderImage = BedwarsImageId.DODO_EVELYNN_KIT_RENDER,
        spiritAssassin = {
            orbModelName = "dodo_SpiritOrb",
            spiritDaggerIndicator = "dodo_SpiritDagger",
            dagger = ItemSkinType.DODO_SPIRIT_DAGGER,
            daggerLeft = ItemSkinType.DODO_SPIRIT_DAGGER_LEFT,
            daggerSlashSound = GameSound.DODO_SPIRIT_ASSASSIN_SLASH_1,
            daggerChargeSound = GameSound.DODO_SPIRIT_ASSASSIN_CHARGE
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DODO_EVELYNN_KIT_SKIN
        }
    },
    [BedwarsKitSkin.TRINITY_FALLEN] = {
        name = "Fallen Angel Trinity",
        kit = BedwarsKit.ANGEL,
        renderImage = images.kits.angel.skins.kit_skin_trinity_fallen_render,
        trinity = {
            lightOrbCreateSound = GameSound.TRINITY_FALLEN_SKIN_LIGHT_ORB_CREATE,
            darkOrbCreateSound = GameSound.TRINITY_FALLEN_SKIN_DARK_ORB_CREATE,
            lightOrbHealSound = GameSound.TRINITY_FALLEN_SKIN_LIGHT_ORB_HEAL,
            darkOrbHealSound = GameSound.TRINITY_FALLEN_SKIN_DARK_ORB_HEAL,
            lightTransformSound = GameSound.TRINITY_FALLEN_SKIN_LIGHT_TRANSFORM,
            darkTransformSound = GameSound.TRINITY_FALLEN_SKIN_DARK_TRANSFORM
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.FALLEN_ANGEL_TRINITY_SKIN
        }
    },
    [BedwarsKitSkin.TRINITY_ICECREAM] = {
        name = "Trini Treats",
        kit = BedwarsKit.ANGEL,
        renderImage = images.kits.angel.skins.kit_skin_trinity_icecream_render,
        trinity = {
            lightOrbCreateSound = GameSound.TRINITY_ICECREAM_SKIN_LIGHT_ORB_CREATE,
            darkOrbCreateSound = GameSound.TRINITY_ICECREAM_SKIN_DARK_ORB_CREATE,
            lightOrbHealSound = GameSound.TRINITY_ICECREAM_SKIN_DARK_ORB_HEAL,
            darkOrbHealSound = GameSound.TRINITY_ICECREAM_SKIN_LIGHT_ORB_HEAL,
            lightTransformSound = GameSound.TRINITY_ICECREAM_SKIN_LIGHT_TRANSFORM,
            darkTransformSound = GameSound.TRINITY_ICECREAM_SKIN_DARK_TRANSFORM,
            lightOrb = ReplicatedStorage.Assets.Effects.IceCreamAngelLightOrb,
            darkOrb = ReplicatedStorage.Assets.Effects.IceCreamAngelVoidOrb,
            lightExplosion = ReplicatedStorage.Assets.Effects.IceCreamAngelLightExplosion,
            darkExplosion = ReplicatedStorage.Assets.Effects.IceCreamAngelVoidExplosion,
            lightParticle = ReplicatedStorage.Assets.Effects.IceCreamAngelLightParticle,
            darkParticle = ReplicatedStorage.Assets.Effects.IceCreamAngelVoidParticle
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.TRINITY_ICECREAM_KIT_SKIN
        }
    },
    [BedwarsKitSkin.VOID_ADETUNDE] = {
        name = "Void Adetunde",
        kit = BedwarsKit.FROSTY_HAMMER,
        renderImage = BedwarsImageId.VOID_ADETUNDE_KIT_SKIN_RENDER,
        itemSkins = {
            ItemSkinType.VOID_ADETUNDE_CRYSTAL,
            ItemSkinType.VOID_ADETUNDE_HAMMER
        },
        adetunde = {
            shieldSound = GameSound.VOID_ADETUNDE_SKIN_SHIELD,
            shieldBlastSound = GameSound.VOID_ADETUNDE_SKIN_SHIELD_BLAST,
            slamSound = GameSound.VOID_ADETUNDE_SKIN_SLAM,
            stormStartSound = GameSound.VOID_ADETUNDE_SKIN_STORM_START,
            stormLoopSound = GameSound.VOID_ADETUNDE_SKIN_STORM_LOOP,
            stormEndSound = GameSound.VOID_ADETUNDE_SKIN_STORM_END,
            frostArmorLeft = ReplicatedStorage.Assets.Effects.FrostArmorLeft_Void,
            frostArmorRight = ReplicatedStorage.Assets.Effects.FrostArmorRight_Void,
            frostVest = ReplicatedStorage.Assets.Effects.FrostVest_Void,
            frostHelmet = ReplicatedStorage.Assets.Effects.FrostHelmet_Void,
            frostHammerStormEffect = ReplicatedStorage.Assets.Effects.FrostHammerStorm_Void,
            frostHammerUpgradeModel = ReplicatedStorage.Assets.Effects.FrostHammerUpgrade_Void,
            frostHammerSlamEffect = ReplicatedStorage.Assets.Effects.FrostHammerSlamEffect_Void,
            frostShieldBreakEffect = ReplicatedStorage.Assets.Effects.FrostShieldBreak_Void,
            frostShieldChargingEffect = ReplicatedStorage.Assets.Effects.FrostShieldCharging_Void,
            auraEffect = ReplicatedStorage.Assets.Effects.FrostHammerAura_Void,
            hammerRender = BedwarsImageId.VOID_ADETUNDE_AXE_RENDER
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.VOID_ADETUNDE_KIT_SKIN
        }
    },
    [BedwarsKitSkin.TIDAL_WREN] = {
        name = "Tidal Wren",
        kit = BedwarsKit.BLACK_MARKET_TRADER,
        renderImage = images.kits.black_market_trader.skins.kit_skin_tidal_wren_render,
        itemSkins = { ItemSkinType.TIDAL_BLACK_MARKET_SHOP },
        wren = {
            summonEffect = ReplicatedStorage.Assets.Effects.WrenTidalSummon
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.TIDAL_WREN_SKIN
        }
    },
    [BedwarsKitSkin.LIFEGUARD_LASSY] = {
        name = "Lifeguard Lassy",
        kit = BedwarsKit.COWGIRL,
        renderImage = BedwarsImageId.LIFEGUARD_LASSY_SKIN_RENDER,
        itemSkins = { ItemSkinType.LASSO_LIFEGUARD },
        projectileSkins = { ProjectileSkin.LIFEGUARD_LASSO }
    },
    [BedwarsKitSkin.BIGMAN_REEF] = {
        name = "Elder Reef",
        kit = BedwarsKit.BIGMAN,
        renderImage = images.kits.bigman.skins.kit_skin_bigman_reef_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.ELDER_REEF_SKIN
        }
    },
    [BedwarsKitSkin.GUN_BLADE_SUMMER] = {
        name = "Riptide Zarrah",
        kit = BedwarsKit.GUN_BLADE,
        itemSkins = {
            ItemSkinType.WOOD_GUN_BLADE_SUMMMER,
            ItemSkinType.STONE_GUN_BLADE_SUMMMER,
            ItemSkinType.IRON_GUN_BLADE_SUMMMER,
            ItemSkinType.DIAMOND_GUN_BLADE_SUMMMER,
            ItemSkinType.EMERALD_GUN_BLADE_SUMMMER
        },
        gunblade = {
            handGunModel = {
                wood = ReplicatedStorage.Assets.Effects.WoodHandGunSummer,
                iron = ReplicatedStorage.Assets.Effects.IronHandGunSummer,
                stone = ReplicatedStorage.Assets.Effects.StoneHandGunSummer,
                diamond = ReplicatedStorage.Assets.Effects.DiamondHandGunSummer,
                emerald = ReplicatedStorage.Assets.Effects.EmeraldHandGunSummer
            },
            gunFireEffect = ReplicatedStorage.Assets.Effects.GunFireEffectSummer,
            gunFireSound = GameSound.GUN_BLADE_SHOT_SUMMER,
            markTriggerSound = { GameSound.GUN_BLADE_TRIGGER_SUMMER }
        },
        renderImage = images.kits.gun_blade.skins.kit_skin_gun_blade_summer_render,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.ZARRAH_RIPTIDE_KITSKIN
        }
    },
    [BedwarsKitSkin.GUN_BLADE_HALLOWEEN] = {
        name = "Jester Zarrah",
        releaseTime = 1794006000,
        kit = BedwarsKit.GUN_BLADE,
        product = {
            priceRobux = 799,
            devProductId = DevProduct.JESTER_ZARRAH_KIT_SKIN
        },
        itemSkins = {
            ItemSkinType.WOOD_GUN_BLADE_HALLOWEEN,
            ItemSkinType.STONE_GUN_BLADE_HALLOWEEN,
            ItemSkinType.IRON_GUN_BLADE_HALLOWEEN,
            ItemSkinType.DIAMOND_GUN_BLADE_HALLOWEEN,
            ItemSkinType.EMERALD_GUN_BLADE_HALLOWEEN
        },
        gunblade = {
            handGunModel = {
                wood = ReplicatedStorage.Assets.Effects.WoodHandGunHalloween,
                iron = ReplicatedStorage.Assets.Effects.IronHandGunHalloween,
                stone = ReplicatedStorage.Assets.Effects.StoneHandGunHalloween,
                diamond = ReplicatedStorage.Assets.Effects.DiamondHandGunHalloween,
                emerald = ReplicatedStorage.Assets.Effects.EmeraldHandGunHalloween
            },
            gunFireSound = GameSound.GUN_BLADE_SHOT_HALLOWEEN,
            markTriggerSound = {
                GameSound.GUN_BLADE_TRIGGER_HALLOWEEN,
                GameSound.GUN_BLADE_TRIGGER_HALLOWEEN_2
            },
            gunFireEffect = ReplicatedStorage.Assets.Effects.GunFireEffectHalloween
        },
        renderImage = images.kits.gun_blade.skins.zarrah_gun_blade
    },
    [BedwarsKitSkin.SHARK_RAMIL] = {
        name = "Tiger Shark Ramil",
        kit = BedwarsKit.AIRBENDER,
        renderImage = BedwarsImageId.TIGER_SHARK_RAMIL_RENDER
    },
    [BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD] = {
        name = "Victorious Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_victorious_gold_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_VICTORIOUS_GOLD,
            ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_GOLD,
            ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_GOLD
        },
        variantOfSkin = {
            variantName = "Gold",
            parentSkin = BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.GOLD),
            variantValue = self.RankedGold
        }
    },
    [BedwarsKitSkin.ARCHER_VICTORIOUS_PLATINUM] = {
        name = "Victorious Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_victorious_platinum_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_VICTORIOUS_PLATINUM,
            ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_PLATINUM,
            ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_PLATINUM
        },
        variantOfSkin = {
            variantName = "Platinum",
            parentSkin = BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.PLATINUM),
            variantValue = self.RankedPlatinum
        }
    },
    [BedwarsKitSkin.ARCHER_VICTORIOUS_DIAMOND] = {
        name = "Victorious Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_victorious_diamond_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_VICTORIOUS_DIAMOND,
            ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_DIAMOND,
            ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_DIAMOND
        },
        variantOfSkin = {
            variantName = "Diamond",
            parentSkin = BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.DIAMOND),
            variantValue = self.RankedDiamond
        }
    },
    [BedwarsKitSkin.ARCHER_VICTORIOUS_EMERALD] = {
        name = "Victorious Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_victorious_emerald_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_VICTORIOUS_EMERALD,
            ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_EMERALD,
            ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_EMERALD
        },
        variantOfSkin = {
            variantName = "Emerald",
            parentSkin = BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.EMERALD),
            variantValue = self.RankedEmerald
        }
    },
    [BedwarsKitSkin.ARCHER_VICTORIOUS_NIGHTMARE] = {
        name = "Victorious Archer",
        kit = BedwarsKit.ARCHER,
        renderImage = images.kits.archer.skins.kit_skin_archer_victorious_nightmare_render,
        itemSkins = {
            ItemSkinType.WOOD_BOW_VICTORIOUS_NIGHTMARE,
            ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_NIGHTMARE,
            ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_NIGHTMARE
        },
        variantOfSkin = {
            variantName = "Nightmare",
            parentSkin = BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
            variantIconColor = getRankColor(RankTier.NIGHTMARE),
            variantValue = self.RankedNightmare
        }
    },
    [BedwarsKitSkin.DRAGON_SWORD_JIANG_SHI] = {
        name = "Jiang Shi Lian",
        releaseTime = 1762293445,
        kit = BedwarsKit.DRAGON_SWORD,
        renderImage = images.kits.dragon_sword.skins.kit_skin_dragon_sword_jiang_shi_render,
        dragon_sword = {
            swordModel = ReplicatedStorage.Assets.Effects.DragonSwordJiangShi,
            swordCrackModel = ReplicatedStorage.Assets.Effects.DragonSwordCrackJiangShi,
            swordDragonTransparentModel = ReplicatedStorage.Assets.Effects.DragonSwordDragonTransparentJiangShi,
            swordShootSounds = {
                GameSound.DRAGON_SWORD_JIANG_SHI_SHOOT_1,
                GameSound.DRAGON_SWORD_JIANG_SHI_SHOOT_2,
                GameSound.DRAGON_SWORD_JIANG_SHI_SHOOT_3
            },
            swordUltCastSound = GameSound.DRAGON_SWORD_JIANG_SHI_ULT_CAST,
            swordUltFallSound = GameSound.DRAGON_SWORD_JIANG_SHI_ULT_FALL,
            swordUltLandSound = GameSound.DRAGON_SWORD_JIANG_SHI_ULT_LAND
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.JIANG_SHI_LIAN_KIT_SKIN
        }
    },
    [BedwarsKitSkin.DAY_OF_THE_DEAD_CACTUS] = {
        name = "Day of the Dead Martin",
        releaseTime = 1761948000,
        kit = BedwarsKit.CACTUS,
        renderImage = images.kits.cactus.skins.kit_skin_day_of_the_dead_cactus_render,
        cactus = {
            ballMesh = ReplicatedStorage.Assets.Effects.DayOfTheDeadCactusBall,
            cactusAttachSound = GameSound.DAY_OF_THE_DEAD_CACTUS_ATTACH,
            cactusLoopSound = GameSound.DAY_OF_THE_DEAD_CACTUS_LOOP,
            orderedCactusAbsorbSounds = {
                GameSound.DAY_OF_THE_DEAD_CACTUS_ABSORB_1,
                GameSound.DAY_OF_THE_DEAD_CACTUS_ABSORB_2,
                GameSound.DAY_OF_THE_DEAD_CACTUS_ABSORB_3,
                GameSound.DAY_OF_THE_DEAD_CACTUS_ABSORB_4
            }
        },
        product = {
            priceRobux = 799,
            devProductId = DevProduct.DAY_OF_THE_DEAD_CACTUS_KIT_SKIN
        }
    },
    [BedwarsKitSkin.SUBZERO_MARCEL] = {
        name = "Subzero Marcel",
        kit = BedwarsKit.DEFENDER,
        itemSkins = { ItemSkinType.SUBZERO_DEFENSE_SCANNER },
        renderImage = images.kits.defender.skins.kit_skin_subzero_marcel_render,
        marcel = {
            blockCreationEffect = ReplicatedStorage.Assets.Effects.BlockCreationEffect,
            blockCreationFloorEffect = ReplicatedStorage.Assets.Effects.BlockCreationFloorEffect,
            defenderSchematicBlock = ReplicatedStorage.Assets.Effects.DefenderSchematicBlock,
            createBlockSound = {
                GameSound.DEFENDER_SUBZERO_UPGRADE_DEFENSE_01,
                GameSound.DEFENDER_SUBZERO_UPGRADE_DEFENSE_02,
                GameSound.DEFENDER_SUBZERO_UPGRADE_DEFENSE_03,
                GameSound.DEFENDER_SUBZERO_UPGRADE_DEFENSE_04
            }
        }
    },
    [BedwarsKitSkin.STARRYSOLDIER_VULCAN] = {
        name = "Starry Soldier Vulcan",
        kit = BedwarsKit.VULCAN,
        itemSkins = {
            ItemSkinType.TABLET_STARRYSOLDIER,
            ItemSkinType.CAMERA_TURRET_STARRYSOLDIER
        },
        renderImage = images.kits.vulcan.skins.kit_skin_starrysoldier_vulcan_render,
        vulcan = {
            rotateSound = GameSound.TURRET_STARRYSOLDIER_ROTATE,
            offSound = GameSound.TURRET_STARRYSOLDIER_OFF,
            onSound = GameSound.TURRET_CREAM_SODA_ON,
            shootSound = { GameSound.TURRET_STARRYSOLDIER_SHOOT_1 }
        }
    },
    [BedwarsKitSkin.SNOW_OWL_ADETUNDE] = {
        name = "Snow Owl Adetunde",
        kit = BedwarsKit.FROSTY_HAMMER,
        renderImage = images.kits.adetunde.skins.kit_skin_snow_owl_adetunde_render,
        itemSkins = { ItemSkinType.SNOW_OWL_ADETUNDE_HAMMER },
        adetunde = {
            shieldSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_SHIELD,
            shieldBlastSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_SHIELD_BLAST,
            slamSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_SLAM,
            stormStartSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_STORM_START,
            stormLoopSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_STORM_LOOP,
            stormEndSound = GameSound.SNOW_OWL_SKIN_ADETUNDE_STORM_END,
            frostArmorLeft = ReplicatedStorage.Assets.Effects.FrostArmorLeft_SnowOwl,
            frostArmorRight = ReplicatedStorage.Assets.Effects.FrostArmorRight_SnowOwl,
            frostVest = ReplicatedStorage.Assets.Effects.FrostVest_SnowOwl,
            frostHelmet = ReplicatedStorage.Assets.Effects.FrostHelmet_SnowOwl,
            frostHammerStormEffect = ReplicatedStorage.Assets.Effects.FrostHammerStorm_SnowOwl,
            frostHammerUpgradeModel = ReplicatedStorage.Assets.Effects.FrostHammerUpgrade_SnowOwl,
            frostHammerSlamEffect = ReplicatedStorage.Assets.Effects.FrostHammerSlamEffect_SnowOwl,
            frostShieldBreakEffect = ReplicatedStorage.Assets.Effects.FrostShieldBreak_SnowOwl,
            frostShieldChargingEffect = ReplicatedStorage.Assets.Effects.FrostShieldCharging_SnowOwl,
            auraEffect = ReplicatedStorage.Assets.Effects.FrostHammerAura_SnowOwl,
            hammerRender = BedwarsImageId.SNOW_OWL_ADETUNDE_AXE_RENDER
        }
    }
}
local TALIYAH_PENGUIN_QUEEN = BedwarsKitSkin.TALIYAH_PENGUIN_QUEEN
local t5 = {
    name = "Penguin Queen Taliyah",
    kit = BedwarsKit.TALIYAH,
    renderImage = images.kits.taliyah.skins.kit_skin_taliyah_penguin_queen_render
}
local t6 = {}
local t7 = {}
local t8 = {}

for v3, v4 in SurvivalMonsterDefinitions[MonsterType.NORMAL_PENGUIN].animations do
    t8[v3] = v4
end

t7.animations = t8
t7.sounds = {
    attack = SurvivalMonsterDefinitions[MonsterType.NORMAL_PENGUIN].sounds.attack,
    deploy = GameSound.PENGUIN_SQUAWK_1,
    death = GameSound.PENGUIN_DAMAGED_5,
    walk = {
        GameSound.CHICKEN_WALK_1,
        GameSound.CHICKEN_WALK_2,
        GameSound.CHICKEN_WALK_3,
        GameSound.CHICKEN_WALK_4
    }
}
t7.hipHeightOffset = 1
t7.helmetOffset = Vector3.new(0, -1.2, -0.1)
t7.helmetScale = 1.1
t7.helmetBoneName = "head"
t7.modelScale = 0.8
t6.entity = t7
t5.taliyah = t6
t4[TALIYAH_PENGUIN_QUEEN] = t5
t4[BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD] = {
    name = "Victorious Elder Tree",
    kit = BedwarsKit.BIGMAN,
    renderImage = images.kits.bigman.skins.kit_skin_bigman_victorious_gold_render,
    variantOfSkin = {
        variantName = "Gold",
        parentSkin = BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.GOLD),
        variantValue = self.RankedGold
    }
}
t4[BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM] = {
    name = "Victorious Elder Tree",
    kit = BedwarsKit.BIGMAN,
    renderImage = images.kits.bigman.skins.kit_skin_bigman_victorious_platinum_render,
    variantOfSkin = {
        variantName = "Platinum",
        parentSkin = BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.PLATINUM),
        variantValue = self.RankedPlatinum
    }
}
t4[BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND] = {
    name = "Victorious Elder Tree",
    kit = BedwarsKit.BIGMAN,
    renderImage = images.kits.bigman.skins.kit_skin_bigman_victorious_diamond_render,
    variantOfSkin = {
        variantName = "Diamond",
        parentSkin = BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.DIAMOND),
        variantValue = self.RankedDiamond
    }
}
t4[BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD] = {
    name = "Victorious Elder Tree",
    kit = BedwarsKit.BIGMAN,
    renderImage = images.kits.bigman.skins.kit_skin_bigman_victorious_emerald_render,
    variantOfSkin = {
        variantName = "Emerald",
        parentSkin = BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.EMERALD),
        variantValue = self.RankedEmerald
    }
}
t4[BedwarsKitSkin.BIGMAN_VICTORIOUS_NIGHTMARE] = {
    name = "Victorious Elder Tree",
    kit = BedwarsKit.BIGMAN,
    renderImage = images.kits.bigman.skins.kit_skin_bigman_victorious_nightmare_render,
    variantOfSkin = {
        variantName = "Nightmare",
        parentSkin = BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.NIGHTMARE),
        variantValue = self.RankedNightmare
    }
}
t4[BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD] = {
    name = "Victorious Freiya",
    kit = BedwarsKit.ICE_QUEEN,
    renderImage = images.kits.ice_queen.skins.kit_skin_ice_queen_victorious_gold_render,
    itemSkins = { ItemSkinType.GOLD_VICTORIOUS_ICE_SWORD },
    variantOfSkin = {
        variantName = "Gold",
        parentSkin = BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.GOLD),
        variantValue = self.RankedGold
    },
    freiya = {
        iceShardGradient = ColorSequence.new(getRankColor(RankTier.GOLD), ColorUtil.brighten(getRankColor(RankTier.GOLD), 0.2)),
        stackIndicatorColor = ColorUtil.brighten(getRankColor(RankTier.GOLD), 0.3),
        explodeSound = GameSound.VICTORIOUS_GOLD_FREIYA_EXPLODE,
        stackSound = GameSound.VICTORIOUS_FREIYA_STACK,
        shardImages = {
            shard1 = images.effects.shards.victorious.shard_frame_1,
            shard2 = images.effects.shards.victorious.shard_frame_2,
            shard3 = images.effects.shards.victorious.shard_frame_3,
            shard4 = images.effects.shards.victorious.shard_frame_4,
            shardsOutline = images.effects.shards.victorious.shard_outline
        },
        effects = {
            idle = ReplicatedStorage.Assets.Effects.Freiya.GoldKitSkin.FrostBiteIdle,
            explode = ReplicatedStorage.Assets.Effects.Freiya.GoldKitSkin.FrostBiteExplode
        }
    }
}
t4[BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_PLATINUM] = {
    name = "Victorious Freiya",
    kit = BedwarsKit.ICE_QUEEN,
    renderImage = images.kits.ice_queen.skins.kit_skin_ice_queen_victorious_platinum_render,
    itemSkins = { ItemSkinType.PLATINUM_VICTORIOUS_ICE_SWORD },
    variantOfSkin = {
        variantName = "Platinum",
        parentSkin = BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.PLATINUM),
        variantValue = self.RankedPlatinum
    },
    freiya = {
        iceShardGradient = ColorSequence.new(getRankColor(RankTier.PLATINUM), ColorUtil.brighten(getRankColor(RankTier.PLATINUM), 0.2)),
        stackIndicatorColor = ColorUtil.brighten(getRankColor(RankTier.PLATINUM), 0.3),
        explodeSound = GameSound.VICTORIOUS_PLATINUM_FREIYA_EXPLODE,
        stackSound = GameSound.VICTORIOUS_FREIYA_STACK,
        shardImages = {
            shard1 = images.effects.shards.victorious.shard_frame_1,
            shard2 = images.effects.shards.victorious.shard_frame_2,
            shard3 = images.effects.shards.victorious.shard_frame_3,
            shard4 = images.effects.shards.victorious.shard_frame_4,
            shardsOutline = images.effects.shards.victorious.shard_outline
        },
        effects = {
            idle = ReplicatedStorage.Assets.Effects.Freiya.PlatinumKitSkin.FrostBiteIdle,
            explode = ReplicatedStorage.Assets.Effects.Freiya.PlatinumKitSkin.FrostBiteExplode
        }
    }
}
t4[BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_DIAMOND] = {
    name = "Victorious Freiya",
    kit = BedwarsKit.ICE_QUEEN,
    renderImage = images.kits.ice_queen.skins.kit_skin_ice_queen_victorious_diamond_render,
    itemSkins = { ItemSkinType.DIAMOND_VICTORIOUS_ICE_SWORD },
    variantOfSkin = {
        variantName = "Diamond",
        parentSkin = BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.DIAMOND),
        variantValue = self.RankedDiamond
    },
    freiya = {
        iceShardGradient = ColorSequence.new(getRankColor(RankTier.DIAMOND), ColorUtil.brighten(getRankColor(RankTier.DIAMOND), 0.2)),
        stackIndicatorColor = ColorUtil.brighten(getRankColor(RankTier.DIAMOND), 0.3),
        explodeSound = GameSound.VICTORIOUS_DIAMOND_FREIYA_EXPLODE,
        stackSound = GameSound.VICTORIOUS_FREIYA_STACK,
        shardImages = {
            shard1 = images.effects.shards.victorious.shard_frame_1,
            shard2 = images.effects.shards.victorious.shard_frame_2,
            shard3 = images.effects.shards.victorious.shard_frame_3,
            shard4 = images.effects.shards.victorious.shard_frame_4,
            shardsOutline = images.effects.shards.victorious.shard_outline
        },
        effects = {
            idle = ReplicatedStorage.Assets.Effects.Freiya.DiamondKitSkin.FrostBiteIdle,
            explode = ReplicatedStorage.Assets.Effects.Freiya.DiamondKitSkin.FrostBiteExplode
        }
    }
}
t4[BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_EMERALD] = {
    name = "Victorious Freiya",
    kit = BedwarsKit.ICE_QUEEN,
    renderImage = images.kits.ice_queen.skins.kit_skin_ice_queen_victorious_emerald_render,
    itemSkins = { ItemSkinType.EMERALD_VICTORIOUS_ICE_SWORD },
    variantOfSkin = {
        variantName = "Emerald",
        parentSkin = BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.EMERALD),
        variantValue = self.RankedEmerald
    },
    freiya = {
        iceShardGradient = ColorSequence.new(getRankColor(RankTier.EMERALD), ColorUtil.brighten(getRankColor(RankTier.EMERALD), 0.2)),
        stackIndicatorColor = ColorUtil.brighten(getRankColor(RankTier.EMERALD), 0.3),
        explodeSound = GameSound.VICTORIOUS_EMERALD_FREIYA_EXPLODE,
        stackSound = GameSound.VICTORIOUS_FREIYA_STACK,
        shardImages = {
            shard1 = images.effects.shards.victorious.shard_frame_1,
            shard2 = images.effects.shards.victorious.shard_frame_2,
            shard3 = images.effects.shards.victorious.shard_frame_3,
            shard4 = images.effects.shards.victorious.shard_frame_4,
            shardsOutline = images.effects.shards.victorious.shard_outline
        },
        effects = {
            idle = ReplicatedStorage.Assets.Effects.Freiya.EmeraldKitSkin.FrostBiteIdle,
            explode = ReplicatedStorage.Assets.Effects.Freiya.EmeraldKitSkin.FrostBiteExplode
        }
    }
}
t4[BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_NIGHTMARE] = {
    name = "Victorious Freiya",
    kit = BedwarsKit.ICE_QUEEN,
    renderImage = images.kits.ice_queen.skins.kit_skin_ice_queen_victorious_nightmare_render,
    itemSkins = { ItemSkinType.NIGHTMARE_VICTORIOUS_ICE_SWORD },
    variantOfSkin = {
        variantName = "Nightmare",
        parentSkin = BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
        variantIconColor = getRankColor(RankTier.NIGHTMARE),
        variantValue = self.RankedNightmare
    },
    freiya = {
        iceShardGradient = ColorSequence.new(getRankColor(RankTier.NIGHTMARE), ColorUtil.brighten(getRankColor(RankTier.NIGHTMARE), 0.2)),
        stackIndicatorColor = ColorUtil.brighten(getRankColor(RankTier.NIGHTMARE), 0.3),
        explodeSound = GameSound.VICTORIOUS_NIGHTMARE_FREIYA_EXPLODE,
        stackSound = GameSound.VICTORIOUS_FREIYA_STACK,
        shardImages = {
            shard1 = images.effects.shards.victorious.shard_frame_1,
            shard2 = images.effects.shards.victorious.shard_frame_2,
            shard3 = images.effects.shards.victorious.shard_frame_3,
            shard4 = images.effects.shards.victorious.shard_frame_4,
            shardsOutline = images.effects.shards.victorious.shard_outline
        },
        effects = {
            idle = ReplicatedStorage.Assets.Effects.Freiya.NightmareKitSkin.FrostBiteIdle,
            explode = ReplicatedStorage.Assets.Effects.Freiya.NightmareKitSkin.FrostBiteExplode
        }
    }
}
t4[BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER] = {
    name = "Victorious Silas",
    kit = BedwarsKit.REBELLION_LEADER,
    renderImage = images.kits.rebellion_leader.skins.kit_skin_gold_victorious_rebellion_leader_render,
    variantOfSkin = {
        variantName = "Gold",
        parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
        variantIconColor = getRankColor(RankTier.GOLD),
        variantValue = self.RankedGold
    },
    rebellion_leader = {
        sound = {
            heal = GameSound.GOLD_VICTORIOUS_REBELLION_LEADER_HEAL,
            attack = GameSound.GOLD_VICTORIOUS_REBELLION_LEADER_ATTACK,
            shield = GameSound.GOLD_VICTORIOUS_REBELLION_LEADER_SHIELD
        },
        flagModel = ReplicatedStorage.Assets.Effects.GoldVictoriousRebellionLeaderFlag,
        auraEffect = {
            damageAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderDamageAura,
            healingAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderHealingAura
        }
    }
}
t4[BedwarsKitSkin.PLATINUM_VICTORIOUS_REBELLION_LEADER] = {
    name = "Victorious Silas",
    kit = BedwarsKit.REBELLION_LEADER,
    renderImage = images.kits.rebellion_leader.skins.kit_skin_platinum_victorious_rebellion_leader_render,
    variantOfSkin = {
        variantName = "Platinum",
        parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
        variantIconColor = getRankColor(RankTier.PLATINUM),
        variantValue = self.RankedPlatinum
    },
    rebellion_leader = {
        sound = {
            heal = GameSound.PLATNUM_VICTORIOUS_REBELLION_LEADER_HEAL,
            attack = GameSound.PLATNUM_VICTORIOUS_REBELLION_LEADER_ATTACK,
            shield = GameSound.PLATNUM_VICTORIOUS_REBELLION_LEADER_SHIELD
        },
        flagModel = ReplicatedStorage.Assets.Effects.PlatinumVictoriousRebellionLeaderFlag,
        auraEffect = {
            damageAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderDamageAura,
            healingAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderHealingAura
        }
    }
}
t4[BedwarsKitSkin.DIAMOND_VICTORIOUS_REBELLION_LEADER] = {
    name = "Victorious Silas",
    kit = BedwarsKit.REBELLION_LEADER,
    renderImage = images.kits.rebellion_leader.skins.kit_skin_diamond_victorious_rebellion_leader_render,
    variantOfSkin = {
        variantName = "Diamond",
        parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
        variantIconColor = getRankColor(RankTier.DIAMOND),
        variantValue = self.RankedDiamond
    },
    rebellion_leader = {
        sound = {
            heal = GameSound.DIAMOND_VICTORIOUS_REBELLION_LEADER_HEAL,
            attack = GameSound.DIAMOND_VICTORIOUS_REBELLION_LEADER_ATTACK,
            shield = GameSound.DIAMOND_VICTORIOUS_REBELLION_LEADER_SHIELD
        },
        flagModel = ReplicatedStorage.Assets.Effects.DiamondVictoriousRebellionLeaderFlag,
        auraEffect = {
            damageAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderDamageAura,
            healingAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderHealingAura
        }
    }
}
t4[BedwarsKitSkin.EMERALD_VICTORIOUS_REBELLION_LEADER] = {
    name = "Victorious Silas",
    kit = BedwarsKit.REBELLION_LEADER,
    renderImage = images.kits.rebellion_leader.skins.kit_skin_emerald_victorious_rebellion_leader_render,
    variantOfSkin = {
        variantName = "Emerald",
        parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
        variantIconColor = getRankColor(RankTier.EMERALD),
        variantValue = self.RankedEmerald
    },
    rebellion_leader = {
        sound = {
            heal = GameSound.EMERALD_VICTORIOUS_REBELLION_LEADER_HEAL,
            attack = GameSound.EMERALD_VICTORIOUS_REBELLION_LEADER_ATTACK,
            shield = GameSound.EMERALD_VICTORIOUS_REBELLION_LEADER_SHIELD
        },
        flagModel = ReplicatedStorage.Assets.Effects.EmeraldVictoriousRebellionLeaderFlag,
        auraEffect = {
            damageAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderDamageAura,
            healingAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderHealingAura
        }
    }
}
t4[BedwarsKitSkin.NIGHTMARE_VICTORIOUS_REBELLION_LEADER] = {
    name = "Victorious Silas",
    kit = BedwarsKit.REBELLION_LEADER,
    renderImage = images.kits.rebellion_leader.skins.kit_skin_nightmare_victorious_rebellion_leader_render,
    variantOfSkin = {
        variantName = "Nightmare",
        parentSkin = BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
        variantIconColor = getRankColor(RankTier.NIGHTMARE),
        variantValue = self.RankedNightmare
    },
    rebellion_leader = {
        sound = {
            heal = GameSound.NIGHTMARE_VICTORIOUS_REBELLION_LEADER_HEAL,
            attack = GameSound.NIGHTMARE_VICTORIOUS_REBELLION_LEADER_ATTACK,
            shield = GameSound.NIGHTMARE_VICTORIOUS_REBELLION_LEADER_SHIELD
        },
        flagModel = ReplicatedStorage.Assets.Effects.NightmareVictoriousRebellionLeaderFlag,
        auraEffect = {
            damageAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderDamageAura,
            healingAura = ReplicatedStorage.Assets.Effects.VictoriousRebellionLeaderHealingAura
        }
    }
}
t4[BedwarsKitSkin.AERY_VALENTINE] = {
    name = "Heartseeker Aery",
    releaseTime = 1771023600,
    kit = BedwarsKit.AERY,
    renderImage = images.kits.aery.skins.kit_skin_aery_valentine_render,
    aery = {
        butterflyEffect = ReplicatedStorage.Assets.Effects.AeryButterflyValentine,
        butterflySpawnSound = GameSound.AERY_BUTTERFLY_SPAWN_VALENTINE,
        butterflyConsumeSound = GameSound.AERY_BUTTERFLY_CONSUME_VALENTINE
    },
    product = {
        priceRobux = 799,
        devProductId = 3536419627
    }
}
t4[BedwarsKitSkin.SPIRIT_ASSASSIN_KURO] = {
    name = "Darkheart Evelynn",
    kit = BedwarsKit.SPIRIT_ASSASSIN,
    renderImage = images.kits.spirit_assassin.skins.kit_skin_spirit_assassin_kuro_render,
    spiritAssassin = {
        spinEffect = "kuro_DaggerSpin",
        orbModelName = "kuro_SpiritOrb",
        spiritDaggerIndicator = "kuro_SpiritDagger",
        dagger = ItemSkinType.KURO_SPIRIT_DAGGER,
        daggerLeft = ItemSkinType.KURO_SPIRIT_DAGGER_LEFT,
        daggerSlashSound = GameSound.SPIRIT_ASSASSIN_KURO_DAGGER_SLASH,
        daggerChargeSound = GameSound.SPIRIT_ASSASSIN_KURO_DAGGER_CHARGE,
        arcColor = Color3.fromRGB(214, 156, 255)
    }
}
t4[BedwarsKitSkin.BARBARIAN_DYNASTY] = {
    name = "Dynasty Barbarian",
    kit = BedwarsKit.BARBARIAN,
    renderImage = images.kits.barbarian.skins.kit_skin_barbarian_dynasty_render,
    itemSkins = { ItemSkinType.RAGEBLADE_DYNASTY }
}
t4[BedwarsKitSkin.CELESTIAL_WIND_WALKER] = {
    name = "Celestial Zephyr",
    kit = BedwarsKit.WIND_WALKER,
    renderImage = images.kits.wind_walker.skins.kit_skin_celestial_wind_walker_render,
    windWalker = {
        sounds = {
            orbSpawn = GameSound.CELESTIAL_WIND_WALKER_ORB_SPAWN,
            orbGet = GameSound.CELESTIAL_WIND_WALKER_ORB_GET,
            doubleJump = {
                GameSound.CELESTIAL_WIND_WALKER_DOUBLE_JUMP_1,
                GameSound.CELESTIAL_WIND_WALKER_DOUBLE_JUMP_2
            }
        },
        effects = {
            hitEffect = ReplicatedStorage.Assets.Effects.CelestialWindWalkerHitEffect,
            trail = ReplicatedStorage.Assets.Effects.CelestialWindWalkerTrail
        }
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.CELESTIAL_WIND_WALKER_KIT_SKIN
    }
}
t4[BedwarsKitSkin.WARRIOR_CHROMA] = {
    name = "OG Warrior Chroma",
    kit = BedwarsKit.WARRIOR,
    renderImage = images.kits.warrior.skins.kit_skin_warrior_chroma_render,
    itemSkins = {
        ItemSkinType.WARRIOR_CHROMA_HELMET,
        ItemSkinType.WARRIOR_CHROMA_CHESTPLATE,
        ItemSkinType.WARRIOR_CHROMA_BOOTS
    }
}
t4[BedwarsKitSkin.GINGERBREAD_MAN_CHROMA] = {
    name = "OG Gingerbread Man Chroma",
    releaseTime = 1797634800,
    kit = BedwarsKit.GINGERBREAD_MAN,
    renderImage = images.kits.gingerbread_man.ginger_bread_chroma,
    itemSkins = { ItemSkinType.GUMDROP_CHROMA }
}
t4[BedwarsKitSkin.SANTA_CHROMA] = {
    name = "OG Santa Chroma",
    releaseTime = 1797634800,
    kit = BedwarsKit.SANTA,
    renderImage = images.kits.santa.blue_santa
}
t4[BedwarsKitSkin.SNOWDUST_COGSWORTH] = {
    name = "Snowdust Cogsworth",
    releaseTime = 1798239600,
    kit = BedwarsKit.STEAM_ENGINEER,
    renderImage = images.kits.steam_engineer.skins.kit_skin_steam_engineer_snowdust_cogsworth_render,
    itemSkins = {
        ItemSkinType.GATHER_BOT_BASIC_SNOWDUST,
        ItemSkinType.GATHER_BOT_PRO_SNOWDUST
    },
    steamEngineer = {
        gatherBotBasic = ReplicatedStorage.Assets.Misc.GatherBotBasicSnowdust,
        gatherBotPro = ReplicatedStorage.Assets.Misc.GatherBotProSnowdust,
        gatherBotSpeechSounds = {
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_1,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_2,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_3,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_4,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_5,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_6,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_7,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_8,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_9,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_10,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_11,
            GameSound.SNOWDUST_GATHER_BOT_SPEECH_12
        },
        gatherBotEyeColor = Color3.fromRGB(86, 160, 175)
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.SNOWDUST_COGSWORTH_KIT_SKIN
    }
}
t4[BedwarsKitSkin.ICE_VIKING_WARRIOR] = {
    name = "Ice Viking Warrior",
    kit = BedwarsKit.WARRIOR,
    renderImage = images.kits.warrior.skins.kit_skin_ice_viking_warrior_render,
    itemSkins = {
        ItemSkinType.ICE_VIKING_WARRIOR_HELMET,
        ItemSkinType.ICE_VIKING_WARRIOR_CHESTPLATE,
        ItemSkinType.ICE_VIKING_WARRIOR_BOOTS
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.ICE_VIKING_WARRIOR
    }
}
t4[BedwarsKitSkin.BEEKEEPER_CHROMA] = {
    name = "OG Beekeeper Beatrix Chroma",
    kit = BedwarsKit.BEEKEEPER,
    renderImage = images.kits.beekeeper.skins.kit_skin_beekeeper_chroma_render,
    itemSkins = {
        ItemSkinType.BEEKEEPER_CHROMA_BEE_NET,
        ItemSkinType.BEEKEEPER_CHROMA_BEEHIVE
    },
    beekeeper = {
        beeModel = ReplicatedStorage.Assets.Effects.ChromaBee
    }
}
t4[BedwarsKitSkin.OIL_MAN_CHROMA] = {
    name = "OG Jack Chroma",
    kit = BedwarsKit.OIL_MAN,
    renderImage = images.kits.oil_man.skins.kit_skin_oil_man_chroma_render,
    itemSkins = {
        ItemSkinType.JACK_CHROMA_OIL_SPITTER,
        ItemSkinType.FIRE_MATCH_CHROMA
    },
    projectileSkins = { ProjectileSkin.FIRE_MATCH_CHROMA },
    oilMan = {
        oilPart = ReplicatedStorage.Assets.Effects.GreenOilPart,
        oilExplosion = ReplicatedStorage.Assets.Effects.GreenOilExplosion,
        fireColor = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 253, 95)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(20, 240, 70)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
        })
    }
}
t4[BedwarsKitSkin.OIL_MAN_VOID] = {
    name = "Void Jack",
    kit = BedwarsKit.OIL_MAN,
    renderImage = images.kits.oil_man.skins.kit_skin_oil_man_void_render,
    itemSkins = {
        ItemSkinType.VOID_OIL_SPITTER,
        ItemSkinType.FIRE_MATCH_VOID
    },
    projectileSkins = { ProjectileSkin.FIRE_MATCH_VOID },
    oilMan = {
        oilPart = ReplicatedStorage.Assets.Effects.VoidOilPart,
        oilExplosion = ReplicatedStorage.Assets.Effects.VoidOilExplosion,
        fireColor = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(105, 45, 215)),
            ColorSequenceKeypoint.new(0.45, Color3.fromRGB(65, 15, 200)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
        }),
        spitSound = GameSound.VOID_JACK_SPIT,
        splashSound = GameSound.VOID_JACK_SPLASH,
        consumeSound = GameSound.VOID_JACK_CONSUME
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.VOID_OIL_MAN
    }
}
t4[BedwarsKitSkin.MEADOW_BEEKEEPER] = {
    name = "Meadow Beekeeper Beatrix",
    kit = BedwarsKit.BEEKEEPER,
    renderImage = images.kits.beekeeper.skins.kit_skin_meadow_beekeeper_render,
    itemSkins = {
        ItemSkinType.BEEKEEPER_MEADOW_BEE_NET,
        ItemSkinType.BEEKEEPER_MEADOW_BEE,
        ItemSkinType.BEEKEEPER_MEADOW_BEEHIVE
    },
    beekeeper = {
        beeModel = ReplicatedStorage.Assets.Effects.MeadowBee,
        sounds = {
            beehiveProduce = {
                GameSound.MEADOW_BEEHIVE_PRODUCE_1,
                GameSound.MEADOW_BEEHIVE_PRODUCE_2
            },
            catchBee = { GameSound.CATCH_BEE },
            depositBee = { GameSound.DEPOSIT_BEE },
            beeNetSwing = { GameSound.BEE_NET_SWING },
            placeBeehive = { GameSound.MEADOW_PLACE_BEEHIVE },
            hiveLoop = GameSound.MEADOW_BEEHIVE_LOOP,
            beeLoop = GameSound.BEE_LOOP
        }
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.MEADOW_BEEKEEPER
    }
}
t4[BedwarsKitSkin.SPIRIT_CATCHER_SIREN] = {
    name = "Siren Spirit Catcher",
    kit = BedwarsKit.SPIRIT_CATCHER,
    renderImage = images.kits.spirit_catcher.skins.kit_skin_spirit_catcher_siren_render,
    itemSkins = { ItemSkinType.SIREN_SPIRIT },
    spiritCatcher = {
        sounds = {
            explosion = GameSound.SIREN_SPIRIT_EXPLODE,
            spiritTrigger = GameSound.SIREN_SPIRIT_TRIGGERED
        },
        spirit = ReplicatedStorage.Assets.Misc.SirenSpirit
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.SPIRIT_CATCHER_SIREN
    }
}
t4[BedwarsKitSkin.SPIRIT_CATCHER_CHROMA] = {
    name = "OG Spirit Catcher Chroma",
    kit = BedwarsKit.SPIRIT_CATCHER,
    renderImage = images.kits.spirit_catcher.skins.kit_skin_spirit_catcher_chroma_render,
    itemSkins = { ItemSkinType.SPIRIT_LANTERN_CHROMA },
    spiritCatcher = {
        sounds = {
            explosion = GameSound.SPIRIT_EXPLODE,
            spiritTrigger = GameSound.SPIRIT_TRIGGERED
        },
        spirit = ReplicatedStorage.Assets.Misc.SpiritCatcherGhostChroma,
        wisp = ReplicatedStorage.Assets.Misc.SpiritCatcherWispChroma
    }
}
t4[BedwarsKitSkin.SPIRIT_CATCHER_FALLEN_ANGEL] = {
    name = "Fallen Angel Spirit Catcher",
    kit = BedwarsKit.SPIRIT_CATCHER,
    renderImage = images.kits.spirit_catcher.skins.kit_skin_spirit_catcher_fallen_angel_render,
    itemSkins = { ItemSkinType.SPIRIT_LANTERN_FALLEN_ANGEL },
    spiritCatcher = {
        sounds = {
            explosion = GameSound.FALLEN_ANGEL_SPIRIT_EXPLODE,
            spiritTrigger = GameSound.FALLEN_ANGEL_SPIRIT_TRIGGERED
        },
        spirit = ReplicatedStorage.Assets.Misc.SpiritCatcherGhostFallenAngel,
        wisp = ReplicatedStorage.Assets.Misc.SpiritCatcherWispFallenAngel,
        explosionModel = ReplicatedStorage.Assets.Misc.SpiritExplosionFallenAngel
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.FALLEN_ANGEL_SPIRIT_CATCHER_KIT_SKIN
    }
}
t4[BedwarsKitSkin.ELYSIUM_GROVE] = {
    name = "Sanctum of Elysium Grove",
    kit = BedwarsKit.SPIRIT_GARDENER,
    renderImage = images.kits.spirit_gardener.skins.kit_skin_elysium_grove_render,
    itemSkins = {
        ItemSkinType.TEARBLOOM_FLOWER_ELYSIUM,
        ItemSkinType.CRYSTALHEART_FLOWER_ELYSIUM,
        ItemSkinType.SOULVINE_FLOWER_ELYSIUM
    },
    grove = {
        channelEffect = ReplicatedStorage.Assets.Effects.SpiritGardenerChannelEffectElysium,
        buffEffect = ReplicatedStorage.Assets.Effects.SoulvineBuffEffectElysium,
        buffAppliedSound = GameSound.GROVE_ELYSIUM_BUFF,
        collectStartSound = GameSound.GROVE_ELYSIUM_COLLECT_START,
        collectedSound = GameSound.GROVE_ELYSIUM_COLLECTED,
        channelLoopSound = GameSound.GROVE_ELYSIUM_CHANNEL_LOOP,
        indicatorRingColor = Color3.fromRGB(34, 112, 134),
        indicatorPreviewTint = Color3.fromRGB(128, 187, 219)
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.GROVE_ELYSIUM_KIT_SKIN
    }
}
t4[BedwarsKitSkin.SAILOR_BEKZAT] = {
    name = "Sailor Bekzat",
    kit = BedwarsKit.FALCONER,
    renderImage = images.kits.falconer.skins.kit_skin_sailor_bekzat_render,
    itemSkins = {
        ItemSkinType.FALCONER_SAILOR_BOW,
        ItemSkinType.FALCONER_SAILOR_CROSSBOW,
        ItemSkinType.FALCONER_SAILOR_HEADHUNTER
    },
    falconer = {
        falconMeshName = "falcon.001",
        healthBarOffset = Vector3.new(0, 2, 0),
        falconModel = ReplicatedStorage.Assets.Misc.Seagull,
        summonEffect = ReplicatedStorage.Assets.Effects.SeagullSummon,
        desummonEffect = ReplicatedStorage.Assets.Effects.SeagullSummon,
        targetingIndicator = ReplicatedStorage.Assets.Misc.FalconerSeagullIndicator,
        sounds = {
            screechSounds = {
                GameSound.SEAGULL_SCREECH_1,
                GameSound.SEAGULL_SCREECH_1
            },
            crySounds = {
                GameSound.SEAGULL_CRY_1,
                GameSound.SEAGULL_CRY_2
            },
            chirpSounds = {
                GameSound.SEAGULL_CHIRP_1,
                GameSound.SEAGULL_CHIRP_2,
                GameSound.SEAGULL_CHIRP_3
            },
            wingFlapSounds = {
                GameSound.FALCON_WING_FLAP_1,
                GameSound.FALCON_WING_FLAP_2,
                GameSound.FALCON_WING_FLAP_3
            },
            summonSound = GameSound.SEAGULL_SUMMON,
            desummonSound = GameSound.SEAGULL_DESUMMON,
            sendSound = GameSound.FALCONER_SEND_SEAGULL,
            recallSound = GameSound.FALCONER_RECALL_SEAGULL
        }
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.SAILOR_BEKZAT
    }
}
t4[BedwarsKitSkin.BOUNTY_HUNTER_CHROMA] = {
    name = "Chroma Bounty Hunter",
    kit = BedwarsKit.BOUNTY_HUNTER,
    renderImage = images.kits.bounty_hunter.skins.kit_skin_chroma_bounty_hunter_render,
    bountyHunter = {
        huntingEffect = ReplicatedStorage.Assets.Effects.ChromaBountyHunterEffect
    }
}
t4[BedwarsKitSkin.WANDERER_BOUNTY_HUNTER] = {
    name = "Wanderer",
    kit = BedwarsKit.BOUNTY_HUNTER,
    renderImage = images.kits.bounty_hunter.skins.kit_skin_wanderer_bounty_hunter_render,
    bountyHunter = {
        huntingEffect = ReplicatedStorage.Assets.Effects.WandererBountyHunterEffect,
        trackingSound = GameSound.WANDERER_BOUNTYHUNTER_TRACK,
        levelUpSound = GameSound.WANDERER_BOUNTYHUNTER_LEVEL_UP
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.WANDERER_BOUNTY_HUNTER_KIT_SKIN
    }
}
t4[BedwarsKitSkin.JADE_CHROMA] = {
    name = "OG Jade Chroma",
    kit = BedwarsKit.JADE,
    renderImage = images.kits.jade.skins.jade_chroma,
    jade = {
        slamEffect = ReplicatedStorage.Assets.Effects.chroma_jade_slam
    },
    itemSkins = {
        ItemSkinType.JADE_HAMMER_CHROMA_1,
        ItemSkinType.JADE_HAMMER_CHROMA_2,
        ItemSkinType.JADE_HAMMER_CHROMA_3
    }
}
t4[BedwarsKitSkin.JADE_FALLEN] = {
    name = "Fallen Angel Jade",
    kit = BedwarsKit.JADE,
    renderImage = images.kits.jade.skins.fallen_jade,
    jade = {
        slamEffect = ReplicatedStorage.Assets.Effects.fallen_jade_slam,
        slamSounds = {
            GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_1,
            GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_2,
            GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_3
        },
        jumpSound = GameSound.FALLEN_JADE_JUMP
    },
    itemSkins = {
        ItemSkinType.JADE_HAMMER_FALLEN_1,
        ItemSkinType.JADE_HAMMER_FALLEN_2,
        ItemSkinType.JADE_HAMMER_FALLEN_3
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.FALLEN_JADE_KIT_SKIN
    }
}
t4[BedwarsKitSkin.RECON_RAVEN] = {
    name = "Recon Raven",
    kit = BedwarsKit.RAVEN,
    renderImage = images.kits.raven.skins.kit_skin_recon_raven_render,
    itemSkins = { ItemSkinType.RECON_RAVEN },
    raven = {
        ravenFolder = ReplicatedStorage.Assets.Effects.ReconRaven,
        raven = ReplicatedStorage.Assets.Misc.ReconRaven,
        circle = ReplicatedStorage.Assets.Effects.ReconRavenCircle,
        barColor = Color3.fromRGB(255, 153, 0),
        indicatorColor = Color3.fromRGB(255, 153, 0),
        crowdLoopSound = GameSound.RECON_RAVEN_CROWD_LOOP,
        crowdSpawnSound = GameSound.RECON_RAVEN_CROWD_SPAWN,
        singleLoopSound = GameSound.RECON_RAVEN_SINGLE_LOOP,
        spawnSounds = {
            GameSound.RECON_RAVEN_SINGLE_SPAWN_1,
            GameSound.RECON_RAVEN_SINGLE_SPAWN_2,
            GameSound.RECON_RAVEN_SINGLE_SPAWN_3,
            GameSound.RECON_RAVEN_SINGLE_SPAWN_4
        }
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.RECON_RAVEN_KIT_SKIN
    }
}
t4[BedwarsKitSkin.TRAPPER_CHROMA] = {
    name = "Chroma Trapper",
    kit = BedwarsKit.TRAPPER,
    renderImage = images.kits.trapper.skins.kit_skin_trapper_chroma_render,
    itemSkins = {
        ItemSkinType.SNAP_TRAP_CHROMA,
        ItemSkinType.VENOM_TRAP_CHROMA,
        ItemSkinType.EXPLOSIVE_TRAP_CHROMA
    },
    trapper = {
        snapTrap = {
            model = ReplicatedStorage.Assets.Blocks.snap_trap_chroma,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperChromaSnapBurst
        },
        venomTrap = {
            model = ReplicatedStorage.Assets.Blocks.venom_trap_chroma,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperChromaVenomBurst
        },
        explosiveTrap = {
            model = ReplicatedStorage.Assets.Blocks.explosive_trap_chroma,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperChromaExplosiveBurst
        }
    }
}
t4[BedwarsKitSkin.TRAPPER_PEARLESCENT] = {
    name = "Pearlescent Trapper",
    kit = BedwarsKit.TRAPPER,
    renderImage = images.kits.trapper.skins.kit_skin_trapper_pearlescent_render,
    itemSkins = {
        ItemSkinType.SNAP_TRAP_PEARLESCENT,
        ItemSkinType.VENOM_TRAP_PEARLESCENT,
        ItemSkinType.EXPLOSIVE_TRAP_PEARLESCENT
    },
    trapper = {
        snapTrap = {
            model = ReplicatedStorage.Assets.Blocks.snap_trap_pearlescent,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperPearlescentSnapBurst,
            setupSound = GameSound.PEARLESCENT_SNAP_TRAP_SETUP,
            triggerSound = GameSound.PEARLESCENT_SNAP_TRAP_CLOSE
        },
        venomTrap = {
            model = ReplicatedStorage.Assets.Blocks.venom_trap_pearlescent,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperPearlescentVenomBurst,
            setupSound = GameSound.PEARLESCENT_VENOM_TRAP_SETUP,
            triggerSound = GameSound.PEARLESCENT_VENOM_TRAP_EXPLODE
        },
        explosiveTrap = {
            model = ReplicatedStorage.Assets.Blocks.explosive_trap_pearlescent,
            burstEffect = ReplicatedStorage.Assets.Effects.TrapperPearlescentExplosiveBurst,
            setupSound = GameSound.PEARLESCENT_EXPLOSIVE_TRAP_SETUP,
            triggerSound = GameSound.PEARLESCENT_EXPLOSIVE_TRAP_EXPLODE
        }
    }
}
t4[BedwarsKitSkin.RAVEN_CHROMA] = {
    name = "Chroma Raven",
    kit = BedwarsKit.RAVEN,
    renderImage = images.kits.raven.skins.kit_skin_raven_chroma_render,
    itemSkins = { ItemSkinType.RAVEN_CHROMA },
    raven = {
        ravenFolder = ReplicatedStorage.Assets.Effects.RavenChroma,
        raven = ReplicatedStorage.Assets.Misc.RavenChroma,
        circle = ReplicatedStorage.Assets.Effects.RavenChromaCircle,
        barColor = Color3.fromRGB(148, 127, 165),
        indicatorColor = Color3.fromRGB(148, 127, 165)
    }
}
t4[BedwarsKitSkin.WENDI_CROCOWOLF] = {
    name = "Wendi Wolf",
    kit = BedwarsKit.BEAST,
    renderImage = BedwarsImageId.WENDI_CROCOWOLF,
    crocowolf = {
        transformedModel = ReplicatedStorage.Assets.Effects.wendiBeastTransformed,
        transformSound = GameSound.WENDI_BEAST_ROAR
    }
}
t4[BedwarsKitSkin.DECAYED_FORTUNA] = {
    name = "Decayed Fortuna",
    releaseTime = 1792792800,
    kit = BedwarsKit.CARD,
    renderImage = BedwarsImageId.DECAYED_FORTUNA,
    card = {
        model = ReplicatedStorage.Assets.Misc.CardDecayedFortuna,
        upgradeEffect = ReplicatedStorage.Assets.Effects.CardUpgradeDecayedFortuna,
        ui = {
            baseColor = Color3.fromHex("E5D2C3"),
            primaryColor = Color3.fromHex("694952"),
            secondaryColor = Color3.fromHex("32252B"),
            accentColor = Color3.fromHex("C49B96"),
            backgroundColor = Color3.fromHex("241C22"),
            artTint = Color3.fromRGB(48, 54, 255)
        },
        throw_sound = {
            GameSound.DECAY_CARD_THROW_1,
            GameSound.DECAY_CARD_THROW_2,
            GameSound.DECAY_CARD_THROW_3,
            GameSound.DECAY_CARD_THROW_4
        },
        upgrade_select = GameSound.DECAY_CARD_UPGRADE_SELECT,
        upgrade_available = GameSound.DECAY_CARD_UPGRADE_AVAILABLE,
        turn_sound = GameSound.DECAY_CARD_TURN
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.DECAYED_FORTUNA_KIT_SKIN
    }
}
t4[BedwarsKitSkin.MELODY_SCARECROW] = {
    name = "Scarecrow Melody",
    kit = BedwarsKit.MELODY,
    renderImage = BedwarsImageId.MELODY_SCARECROW,
    itemSkins = { ItemSkinType.SCARECROW_GUITAR },
    melody = {
        guitarLoopSound = GameSound.MELODY_BANJO,
        guitarHealSound = GameSound.MELODY_BANJO_HEAL
    }
}
t4[BedwarsKitSkin.GHOST_CATCHER_CHROMA] = {
    name = "Chroma Gompy",
    kit = BedwarsKit.GHOST_CATCHER,
    renderImage = images.kits.ghost_catcher.skins.kit_skin_ghost_catcher_chroma_render,
    itemSkins = { ItemSkinType.VACUUM_CHROMA },
    projectileSkins = { ProjectileSkin.GHOST_CHROMA },
    ghostCatcher = {
        ghost = ReplicatedStorage.Assets.Misc.GhostChroma
    }
}
t4[BedwarsKitSkin.GHOST_CATCHER_VOID] = {
    name = "Void Gompy",
    kit = BedwarsKit.GHOST_CATCHER,
    renderImage = images.kits.ghost_catcher.skins.kit_skin_ghost_catcher_void_render,
    itemSkins = { ItemSkinType.VACUUM_VOID },
    projectileSkins = { ProjectileSkin.GHOST_VOID },
    ghostCatcher = {
        ghost = ReplicatedStorage.Assets.Misc.GhostVoid,
        catchSound = GameSound.GHOST_VACUUM_VOID_CATCH
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.VOID_GOMPY_KIT_SKIN
    }
}
t4[BedwarsKitSkin.FROSTY_CHROMA] = {
    name = "Chroma Frosty",
    kit = BedwarsKit.FROSTY,
    renderImage = images.kits.frosty.skins.kit_skin_frosty_chroma_render,
    itemSkins = { ItemSkinType.FROSTED_SNOWBALL_CHROMA },
    projectileSkins = { ProjectileSkin.FROSTED_SNOWBALL_CHROMA },
    frosty = {
        boulder = ReplicatedStorage.Assets.Effects.ChromaSnowball,
        particlesThemeColor = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 90, 120))
    }
}
t4[BedwarsKitSkin.YETI_CHROMA] = {
    name = "Chroma Yeti",
    releaseTime = 1797634800,
    kit = BedwarsKit.YETI,
    renderImage = images.kits.yeti.skins.kit_skin_yeti_chroma_render,
    yeti = {
        particlesThemeColor = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(139, 224, 255)),
            ColorSequenceKeypoint.new(0.33, Color3.fromRGB(194, 255, 206)),
            ColorSequenceKeypoint.new(0.67, Color3.fromRGB(255, 230, 155)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 162, 212))
        })
    }
}
t4[BedwarsKitSkin.AURORA_STAR_COLLECTOR] = {
    name = "Aurora Borealis Stella",
    releaseTime = 1796425200,
    kit = BedwarsKit.STAR_COLLECTOR,
    renderImage = images.kits.star_collector.aurora_stella,
    itemSkins = {
        ItemSkinType.AURORA_CRIT_STAR,
        ItemSkinType.AURORA_VITALITY_STAR
    },
    starCollector = {
        critStarModel = ReplicatedStorage.Assets.Misc.AuroraCritStar,
        vitalityStarModel = ReplicatedStorage.Assets.Misc.AuroraVitalityStar,
        consumeStarEffect = {
            crit = ReplicatedStorage.Assets.Effects.AuroraCritStarConsume,
            vitality = ReplicatedStorage.Assets.Effects.AuroraHealthStarConsume
        },
        ringEffect = ReplicatedStorage.Assets.Effects.AuroraRingAura,
        starCollectSound = GameSound.AURORA_STAR_PICKUP,
        starIdleSound = GameSound.AURORA_STAR_IDLE,
        consumeSound = GameSound.AURORA_STAR_CRUSH
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.AURORA_BOREALIS_STELLA_KIT_SKIN
    }
}
t4[BedwarsKitSkin.FLORA_FROST_MOTH] = {
    name = "Frost Moth Flora",
    releaseTime = 1797634800,
    kit = BedwarsKit.QUEEN_BEE,
    renderImage = images.kits.queen_bee.skins.kit_skin_queen_bee_frost_moth_render,
    itemSkins = { ItemSkinType.BEEHIVE_GRENADE_FROST_MOTH },
    projectileSkins = { ProjectileSkin.BEEHIVE_GRENADE_FROST_MOTH },
    flora = {
        seekingBeeModel = ReplicatedStorage.Assets.Effects.FrostMoth,
        glideSound = GameSound.FROST_MOTH_FLORA_GLIDE_LOOP,
        beehiveExplodeSound = GameSound.FROST_MOTH_FLORA_BEEHIVE_EXPLODE
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.FROST_MOTH_FLORA_KIT_SKIN
    }
}
t4[BedwarsKitSkin.FESTIVE_UMBRA] = {
    name = "Festive Umbra",
    releaseTime = 1798239600,
    kit = BedwarsKit.HATTER,
    renderImage = images.kits.hatter.skins.kit_skin_hatter_festive_umbra_render,
    itemSkins = { ItemSkinType.TELEPORT_HAT_FESTIVE },
    projectileSkins = { ProjectileSkin.TELEPORT_HAT_FESTIVE },
    umbra = {
        teleportingHatter = ReplicatedStorage.Assets.Misc.TeleportingHatterFestive,
        borrowedHat = ReplicatedStorage.Assets.Effects.TeleportHatFestive,
        headHatParts = {
            {
                name = "hat"
            },
            {
                name = "horn"
            },
            {
                name = "neon",
                meshId = "rbxassetid://106200416549582"
            },
            {
                name = "snowglobe"
            },
            {
                name = "inner"
            },
            {
                name = "outer"
            },
            {
                name = "Beam"
            }
        },
        sounds = {
            hatThrow = GameSound.FESTIVE_UMBRA_HAT_THROW,
            hatAttach = GameSound.FESTIVE_UMBRA_HAT_ATTACHED,
            teleportDepart = GameSound.FESTIVE_UMBRA_TELEPORT_DEPART,
            teleportLoop = GameSound.FESTIVE_UMBRA_TELEPORT_LOOP,
            teleportBounces = {
                GameSound.FESTIVE_UMBRA_TELEPORT_BOUNCE_1,
                GameSound.FESTIVE_UMBRA_TELEPORT_BOUNCE_2,
                GameSound.FESTIVE_UMBRA_TELEPORT_BOUNCE_3,
                GameSound.FESTIVE_UMBRA_TELEPORT_BOUNCE_4
            },
            teleportArrive = GameSound.FESTIVE_UMBRA_TELEPORT_ARRIVE,
            peekLoop = GameSound.FESTIVE_UMBRA_PEEKING_LOOP
        },
        peekEffect = {
            colorCorrection = {
                Brightness = 0,
                Contrast = 0.08,
                Saturation = -0.1,
                TintColor = Color3.fromRGB(208, 226, 255)
            },
            bloom = {
                Intensity = 0.3,
                Size = 24,
                Threshold = 1
            },
            targetParticles = ReplicatedStorage.Assets.Effects.FestiveUmbraPeekSnow,
            screenFrostColor = Color3.fromRGB(190, 222, 255)
        },
        teleportEffect = {
            bounceBurstScale = 0.6,
            trailLingerSec = 2,
            burst = ReplicatedStorage.Assets.Effects.FestiveUmbraTeleportBurst
        }
    },
    product = {
        priceRobux = 799,
        devProductId = DevProduct.FESTIVE_UMBRA_KIT_SKIN
    }
}

local t9 = {}

for _, v5 in v1.values(BedwarsKitSkin) do
    local kit = t4[v5].kit

    if kit then
        table.insert(MapUtil.getOrCreate(t9, kit, {}), v5)
    end
end

return {
    MAX_NEW_SKIN_AGE = 2419200,
    getSkinsForKit = function(p1) -- getSkinsForKit | line: 2989
        -- upvalues: t9 (copy)
        return t9[p1]
    end,
    getKitSkinMetadata = function(p2) -- getKitSkinMetadata | line: 2994
        -- upvalues: t4 (copy)
        return t4[p2]
    end,
    BedwarsKitSkinMeta = t4
}
