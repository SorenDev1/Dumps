-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local ScarabBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "scarab-balance").ScarabBalance
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local JellyfishBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util").JellyfishBalance
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local BedwarsKitDifficulty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "difficulty", "bedwars-kit-difficulty").BedwarsKitDifficulty
local AgniKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "agni", "agni-util").AgniKitUtil
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local AngiLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "angi-lore").AngiLoreStory
local BarbarianLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "barbarian-lore").BarbarianLoreStory
local EvenlynnLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "evelynn-lore").EvenlynnLoreStory
local GrimReaperLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "grim-reaper-lore").GrimReaperLoreStory
local SilasLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "silas-lore").SilasLoreStory
local StyxLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "styx-lore").StyxLoreStory
local TrixieLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "trixie-lore").TrixieLoreStory
local WrenLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "wren-lore").WrenLoreStory
local ZephyrLoreStory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "lore", "zephyr-lore").ZephyrLoreStory
local t1 = {
    [BedwarsKit.NONE] = {
        name = "None",
        description = "The none kit.",
        notGiftable = true,
        disableKitRenting = true,
        kitClass = nil,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = BedwarsImageId.NONE_KIT_RENDER
    },
    [BedwarsKit.RANDOM] = {
        name = "Random",
        description = "A random kit will be selected when the game starts",
        freeKit = true,
        notGiftable = true,
        disableKitRenting = true,
        kitClass = nil,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = BedwarsImageId.QUESTION_MARK_SOLID
    },
    [BedwarsKit.FARMER_CLETUS] = {
        basePriceRobux = 399,
        name = "Farmer Cletus",
        description = "Invest your resources into crops that yield more diamonds and emeralds.",
        gamepassId = PlaceUtil.isProduction() and 18876495 or 18875964,
        bedCoinProduct = {
            bedCoinProductId = 1
        },
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.WATERING_CAN
            },
            {
                itemType = ItemType.CARROT_SEEDS
            },
            {
                itemType = ItemType.MELON_SEEDS
            },
            {
                itemType = ItemType.PUMPKIN_SEEDS
            }
        },
        renderImage = images.kits.farmer_cletus.kit_farmer_cletus_render,
        kitClass = BedwarsClass.ECONOMY
    },
    [BedwarsKit.BARBARIAN] = {
        basePriceRobux = 399,
        name = "Barbarian",
        description = "Build rage by damaging enemies. Instead of buying swords, your sword is upgraded upon reaching max rage. You lose half your rage upon death. Emerald Sword is replaced by the Rageblade.",
        gamepassId = PlaceUtil.isProduction() and 19551065 or 19551065,
        bedCoinProduct = {
            bedCoinProductId = 3
        },
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                previewOnLobbyDisplayModel = true,
                featuredInKitSelection = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.RAGEBLADE
            }
        },
        renderImage = images.kits.barbarian.kit_barbarian_render,
        kitClass = BedwarsClass.FIGHTER,
        lore = BarbarianLoreStory
    },
    [BedwarsKit.BUILDER] = {
        basePriceRobux = 399,
        name = "Builder",
        description = "Fortify blocks with extra health and blast protection using the Builder's hammer. Purchase the Hammer from the Item Shop.",
        gamepassId = PlaceUtil.isProduction() and 19088340 or 19088340,
        bedCoinProduct = {
            bedCoinProductId = 4
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.builder.kit_builder_render,
        kitItems = {
            {
                previewOnLobbyDisplayModel = true,
                featuredInKitSelection = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.HAMMER,
                innateItem = {
                    amount = 1,
                    firstSpawnOnly = true
                }
            },
            {
                featuredInKitSelection = true,
                itemType = ItemType.STONE_BRICK,
                innateItem = {
                    amount = 8,
                    firstSpawnOnly = true
                }
            }
        },
        kitClass = BedwarsClass.DEFENDER
    },
    [BedwarsKit.BAKER] = {
        basePriceRobux = 399,
        name = "Baker",
        description = "Gain access to health-gain apples, speed-boost pies, and spawn with a knockback baguette!",
        gamepassId = PlaceUtil.isProduction() and 19086951 or 19088230,
        bedCoinProduct = {
            bedCoinProductId = 5
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.baker.kit_baker_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.BAGUETTE,
                innateItem = {
                    amount = 1
                }
            },
            {
                itemType = ItemType.APPLE
            },
            {
                previewOnLobbyDisplayModel = true,
                itemType = ItemType.PIE
            },
            {
                itemType = ItemType.GOLDEN_APPLE
            }
        },
        kitClass = BedwarsClass.SUPPORT
    },
    [BedwarsKit.ARCHER] = {
        basePriceRobux = 399,
        name = "Archer",
        description = "Can headshot with any projectile! Deal 12.5% more projectile damage and gain access to the Tactical Crossbow in the Item Shop.",
        gamepassId = PlaceUtil.isProduction() and 19275795 or 19088230,
        bedCoinProduct = {
            bedCoinProductId = 6
        },
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.TACTICAL_CROSSBOW
            },
            {
                itemType = ItemType.TACTICAL_HEADHUNTER
            }
        },
        renderImage = images.kits.archer.kit_archer_render,
        kitClass = BedwarsClass.RANGED,
        forgeGearSubstitutes = {
            [ItemType.WOOD_CROSSBOW] = ItemType.TACTICAL_CROSSBOW,
            [ItemType.HEADHUNTER] = ItemType.TACTICAL_HEADHUNTER
        }
    },
    [BedwarsKit.SHIELDER] = {
        basePriceRobux = 399,
        name = "Infernal Shielder",
        description = "Spawn with a massive shield. Gain energy while holding your shield, and raise your shield to deflect incoming projectiles.",
        gamepassId = PlaceUtil.isProduction() and 19546564 or 19546564,
        bedCoinProduct = {
            bedCoinProductId = 7
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.shielder.kit_shielder_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.INFERNAL_SHIELD,
                innateItem = {
                    amount = 1
                }
            }
        },
        kitClass = BedwarsClass.TANK,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.KNIGHT_SHIELD_RAISE_SHIELD
        }
    },
    [BedwarsKit.MELODY] = {
        basePriceRobux = 399,
        name = "Melody",
        description = "Use a guitar and the power of music to heal nearby teammates. Heal yourself for 50% of heal given.",
        gamepassId = PlaceUtil.isProduction() and 19722364 or 19722364,
        bedCoinProduct = {
            bedCoinProductId = 8
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.melody.kit_melody_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.GUITAR
            }
        },
        kitClass = BedwarsClass.SUPPORT,
        abilities = {
            {
                abilityId = AbilityId.MELODY_HEAL
            }
        }
    },
    [BedwarsKit.DAVEY] = {
        basePriceRobux = 399,
        name = "Pirate Davey",
        description = "Use a TNT Cannon to bombard your enemies.",
        gamepassId = PlaceUtil.isProduction() and 20030035 or 20030035,
        bedCoinProduct = {
            bedCoinProductId = 9
        },
        difficulty = BedwarsKitDifficulty.HARD,
        renderImage = images.kits.davey.kit_davey_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.CANNON
            },
            {
                featuredInKitSelection = true,
                itemType = ItemType.TNT,
                innateItem = {
                    amount = 1,
                    firstSpawnOnly = true
                }
            }
        },
        kitClass = BedwarsClass.DESTROYER
    },
    [BedwarsKit.BIGMAN] = {
        basePriceRobux = 399,
        name = "Eldertree",
        description = "Collect tree orbs around the map to increase size and max HP. Cannot buy armor.",
        forceSkin = true,
        gamepassId = PlaceUtil.isProduction() and 20245233 or 20245233,
        bedCoinProduct = {
            bedCoinProductId = 10
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.bigman.kit_bigman_render,
        kitClass = BedwarsClass.TANK
    },
    [BedwarsKit.COWGIRL] = {
        basePriceRobux = 399,
        name = "Lassy",
        description = "Wrangle enemies towards you using a lasso.",
        gamepassId = PlaceUtil.isProduction() and 20645574 or 20245233,
        bedCoinProduct = {
            bedCoinProductId = 11
        },
        difficulty = BedwarsKitDifficulty.MEDIUM,
        renderImage = images.kits.cowgirl.kit_cowgirl_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.LASSO
            }
        },
        kitClass = BedwarsClass.FIGHTER
    },
    [BedwarsKit.GRIM_REAPER] = {
        gamepassId = 20872871,
        basePriceRobux = 399,
        name = "Grim Reaper",
        description = "Consuming enemy souls grants health regen, movespeed, and invulnerability for 2.5s. Combat is disabled while consuming.",
        bedCoinProduct = {
            bedCoinProductId = 12
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.grim_reaper.kit_grim_reaper_render,
        kitClass = BedwarsClass.FIGHTER,
        lore = GrimReaperLoreStory
    },
    [BedwarsKit.WIZARD] = {
        gamepassId = 21261740,
        basePriceRobux = 399,
        name = "Zeno (Wizard)",
        description = "Use a magical staff to cast lightning spells.",
        bedCoinProduct = {
            bedCoinProductId = 13
        },
        difficulty = BedwarsKitDifficulty.MEDIUM,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.WIZARD_STAFF,
                innateItem = {
                    amount = 1,
                    disableSword = true
                }
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.WIZARD_STICK,
                innateItem = {
                    amount = 1,
                    disableSword = true
                }
            },
            {
                itemType = ItemType.WIZARD_STAFF
            },
            {
                itemType = ItemType.WIZARD_STAFF_2
            },
            {
                itemType = ItemType.WIZARD_STAFF_3
            }
        },
        renderImage = images.kits.wizard.kit_wizard_render,
        kitClass = BedwarsClass.RANGED,
        abilities = {
            {
                innate = false,
                abilityId = AbilityId.LIGHTNING_STRIKE
            },
            {
                innate = false,
                abilityId = AbilityId.SHOCKWAVE
            },
            {
                innate = false,
                abilityId = AbilityId.LIGHTNING_STORM
            }
        }
    },
    [BedwarsKit.VULCAN] = {
        gamepassId = 21421966,
        basePriceRobux = 399,
        name = "Vulcan",
        description = "Use a high-tech tablet to control camera turrets across the map. While holding the tablet, mark enemies or link to your turrets' view.",
        bedCoinProduct = {
            bedCoinProductId = 14
        },
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.vulcan.kit_vulcan_render,
        abilities = {
            {
                abilityId = AbilityId.VULCAN_ARTILLERY_MARK
            },
            {
                abilityId = AbilityId.VULCAN_TABLET_TURRET_CONTROL
            }
        },
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.TABLET,
                innateItem = {
                    amount = 1
                }
            },
            {
                itemType = ItemType.CAMERA_TURRET
            }
        },
        kitClass = BedwarsClass.DEFENDER,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.USE_TABLET
        }
    },
    [BedwarsKit.PYRO] = {
        name = "Pyro",
        description = "Use your flamethrower to spray fire - making enemies brittle, and taking more damage from attacks. Killing brittle enemies rewards Ember, which you can use to upgrade your flamethrower.",
        unlockedInBattlePass = true,
        difficulty = BedwarsKitDifficulty.HARD,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.FLAMETHROWER
            }
        },
        renderImage = images.kits.pyro.kit_pyro_render,
        lobbyAnimation = {
            primary = "rbxassetid://7303855489"
        },
        battlepassSeason = BattlePass.season1,
        kitClass = BedwarsClass.FIGHTER,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.FLAMETHROWER_IDLE
        }
    },
    [BedwarsKit.RAVEN] = {
        name = "Raven",
        description = "Pilot explosive ravens to poison enemies and build poison stacks. Spend stacks on homing ravens, or unleash a Crow Storm at full stacks.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.RAVEN
            }
        },
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.raven.kit_raven_render,
        kitClass = BedwarsClass.RANGED,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.RAVEN_HOLD
        },
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.RAVEN_PROJECTILE
            },
            {
                innate = true,
                abilityId = AbilityId.RAVEN_TRANSFORM
            },
            {
                innate = false,
                abilityId = AbilityId.RAVEN_ULT_SEND_REQUEST
            }
        },
        devProductId = DevProduct.RAVEN_KIT,
        bedCoinProduct = {
            bedCoinProductId = 77
        }
    },
    [BedwarsKit.BEEKEEPER] = {
        name = "Beekeeper Beatrix",
        description = "Catch bees around the map to upgrade your Bee Hive. Upgrading your Bee Hive will return additional iron and emeralds.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.BEE_NET,
                innateItem = {
                    amount = 1
                }
            },
            {
                itemType = ItemType.BEEHIVE
            }
        },
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.beekeeper.kit_beekeeper_render,
        kitClass = BedwarsClass.ECONOMY,
        devProductId = DevProduct.BEEKEEPER_KIT,
        bedCoinProduct = {
            bedCoinProductId = 73
        }
    },
    [BedwarsKit.JADE] = {
        name = "Jade",
        description = "Start with a giant war hammer to launch into the air. Higher launches and landing closer to enemies deal more slam damage. Upgrade your hammer throughout the match.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.HARD,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.JADE_HAMMER,
                innateItem = {
                    amount = 1
                }
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.JADE_HAMMER_2
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.JADE_HAMMER_3
            }
        },
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.jade.kit_jade_render,
        kitClass = BedwarsClass.MOVEMENT,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.JADE_HAMMER_IDLE
        },
        devProductId = DevProduct.JADE_KIT,
        bedCoinProduct = {
            bedCoinProductId = 75
        }
    },
    [BedwarsKit.WARRIOR] = {
        name = "Warrior",
        description = "Gain grit in battle and can keep fighting after taken fatal damage.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.warrior.kit_warrior_render,
        kitClass = BedwarsClass.TANK,
        kitItems = {
            {
                itemType = ItemType.WARRIOR_CHESTPLATE
            }
        },
        previewLobbyDisplayConfig = {
            armorSet = "WARRIOR"
        },
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.WARRIOR_STRIKE
            }
        },
        devProductId = DevProduct.WARRIOR_KIT,
        bedCoinProduct = {
            bedCoinProductId = 72
        }
    },
    [BedwarsKit.BOUNTY_HUNTER] = {
        name = "Bounty Hunter",
        description = "Get assigned bounties for killing certain players in the match. Completing a bounty rewards a random amount of resources.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.bounty_hunter.kit_bounty_hunter_render,
        kitClass = BedwarsClass.ECONOMY,
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.BOUNTY_HUNTER_REROLL
            },
            {
                abilityId = AbilityId.BOUNTY_HUNTER_1
            }
        },
        devProductId = DevProduct.BOUNTY_HUNTER_KIT,
        bedCoinProduct = {
            bedCoinProductId = 76
        }
    },
    [BedwarsKit.SPIRIT_CATCHER] = {
        name = "Spirit Catcher",
        releaseTime = 1793397600,
        description = "Carry a jar of regenerating spirits. Catch wisps to recharge faster, and recall unused spirits. Fusions haunt enemies for 6 seconds. Your sword hits consume ghosts for guaranteed crits; larger fusions give stronger bonuses, direct arrows give half. Unused ghosts refund 13 seconds of recharge each on expiry or target death.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.SPIRIT_LANTERN,
                innateItem = {
                    amount = 1
                }
            }
        },
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.SPIRIT_CATCHER_RECALL
            }
        },
        battlepassSeason = BattlePass.season1,
        renderImage = images.kits.spirit_catcher.kit_spirit_catcher_render,
        kitClass = BedwarsClass.RANGED,
        devProductId = DevProduct.SPIRIT_CATCHER_KIT,
        bedCoinProduct = {
            bedCoinProductId = 83
        }
    },
    [BedwarsKit.VOID_KNIGHT] = {
        name = "Void Knight",
        description = "Feed your Void Corruption with resources and kills to upgrade your gear and unlock your abilities of Void Decay and Shielding. With enough resources, unlock the full power of the Void and become the Ascended Void Knight. Void Knight's base health is reduced by 10%.",
        forceSkin = true,
        basePriceRobux = 399,
        hpModifier = 0.9,
        difficulty = BedwarsKitDifficulty.EASY,
        renderImage = images.kits.void_knight.kit_void_knight_render,
        kitClass = BedwarsClass.FIGHTER,
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.VOID_KNIGHT_CONSUME_IRON
            },
            {
                innate = false,
                abilityId = AbilityId.VOID_KNIGHT_CONSUME_EMERALD
            },
            {
                innate = false,
                abilityId = AbilityId.VOID_KNIGHT_ASCEND
            }
        },
        gamepassId = Gamepass.VOID_KNIGHT_KIT,
        bedCoinProduct = {
            bedCoinProductId = 46
        }
    },
    [BedwarsKit.ANGEL] = {
        name = "Trinity",
        description = "Ascend into an angelic form and switch freely between Light and Void. When you melee attack, Light form grants shield for you and allies, and Void form inflicts max health decay on your target.",
        basePriceRobux = 399,
        difficulty = BedwarsKitDifficulty.EASY,
        bedCoinProduct = {
            bedCoinProductId = 15
        },
        devProductId = PlaceUtil.isProduction() and 1207029649 or 1206777428,
        renderImage = images.kits.angel.kit_angel_render,
        kitClass = BedwarsClass.SUPPORT,
        abilities = {
            {
                abilityId = AbilityId.TRINITY_SWAP_FORM
            }
        }
    },
    [BedwarsKit.AXOLOTL] = {
        name = "Axolotl Amy",
        description = "Use your pet axolotls to empower yourself and nearby teammates with shields, increased attack damage, faster break speed, and health regen.",
        basePriceRobux = 399,
        gamepassId = 24393543,
        difficulty = BedwarsKitDifficulty.EASY,
        bedCoinProduct = {
            bedCoinProductId = 16
        },
        kitItems = {
            {
                itemType = ItemType.DAMAGE_AXOLOTL
            },
            {
                itemType = ItemType.SHIELD_AXOLOTL
            },
            {
                itemType = ItemType.BREAK_SPEED_AXOLOTL
            },
            {
                itemType = ItemType.HEALTH_REGEN_AXOLOTL
            }
        },
        renderImage = images.kits.axolotl.kit_axolotl_render,
        kitClass = BedwarsClass.SUPPORT
    },
    [BedwarsKit.TRAPPER] = {
        name = "Trapper",
        description = "Setup Snap, Venom, and Explosive Traps to root or poison enemies, or remotely detonate explosives to damage enemies and blocks.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.HARD,
        battlepassSeason = BattlePass.season2,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.SNAP_TRAP
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.VENOM_TRAP
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.EXPLOSIVE_TRAP
            }
        },
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.TRAPPER_THROW
            },
            {
                innate = true,
                abilityId = AbilityId.TRAPPER_SWITCH
            },
            {
                innate = true,
                abilityId = AbilityId.TRAPPER_DETONATE
            }
        },
        renderImage = images.kits.trapper.kit_trapper_render,
        kitClass = BedwarsClass.DEFENDER,
        devProductId = DevProduct.TRAPPER_KIT,
        bedCoinProduct = {
            bedCoinProductId = 81
        }
    },
    [BedwarsKit.FISHERMAN] = {
        name = "Fisherman",
        description = "Why fight when you can fish? Catch resources and Fish Coins, upgrade your rod, and use bait to reel in rarer rewards.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.FISHING_ROD_1,
                innateItem = {
                    amount = 1
                }
            }
        },
        battlepassSeason = BattlePass.season2,
        renderImage = images.kits.fisherman.kit_fisherman_render,
        kitClass = BedwarsClass.ECONOMY,
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.FISHING_ROD_IDLE
        },
        devProductId = DevProduct.FISHERMAN_KIT,
        bedCoinProduct = {
            bedCoinProductId = 80
        }
    },
    [BedwarsKit.GHOST_CATCHER] = {
        name = "Gompy",
        releaseTime = 1793397600,
        description = "Gompy the Ghost Hunter! Find ghosts around the map, vacuum them and fire them across the map.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.HARD,
        battlepassSeason = BattlePass.season2,
        renderImage = images.kits.ghost_catcher.kit_ghost_catcher_render,
        kitClass = BedwarsClass.RANGED,
        kitItems = {
            {
                previewOnLobbyDisplayModel = true,
                featuredInKitSelection = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.VACUUM
            }
        },
        previewLobbyDisplayConfig = {
            poseAnimation = AnimationType.VACUUM_IDLE
        },
        devProductId = DevProduct.GHOST_CATCHER_KIT,
        bedCoinProduct = {
            bedCoinProductId = 82
        }
    },
    [BedwarsKit.OIL_MAN] = {
        name = "Jack",
        description = "Lob bundles of poisonous pumpkin oil across the map.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.OIL_SPITTER
            }
        },
        battlepassSeason = BattlePass.season2,
        renderImage = images.kits.oil_man.kit_oil_man_render,
        kitClass = BedwarsClass.RANGED,
        devProductId = DevProduct.OIL_MAN_KIT,
        bedCoinProduct = {
            bedCoinProductId = 74
        }
    },
    [BedwarsKit.SPEARMAN] = {
        name = "Ares",
        description = "A powerful ancient warrior that uses electric-charged throwing spears to destroy his enemies.",
        unlockedInBattlePass = true,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.SPEAR,
                loadoutinfo = {
                    reoccuringTimeSeconds = 40
                }
            }
        },
        battlepassSeason = BattlePass.season2,
        renderImage = images.kits.spearman.kit_spearman_render,
        kitClass = BedwarsClass.RANGED
    },
    [BedwarsKit.TRIPLE_SHOT] = {
        name = "Vanessa",
        description = "Supercharge your bow to perform a triple shot.",
        basePriceRobux = 399,
        gamepassId = 24913310,
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                previewOnLobbyDisplayModel = true,
                itemType = ItemType.FEATHER_BOW
            }
        },
        bedCoinProduct = {
            bedCoinProductId = 17
        },
        renderImage = images.kits.triple_shot.kit_triple_shot_render,
        kitClass = BedwarsClass.RANGED
    },
    [BedwarsKit.INFECTED] = {
        name = "Infected",
        description = "🧟‍♂️",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.infected.kit_infected_render
    },
    [BedwarsKit.SUPER_INFECTED] = {
        name = "Super Infected",
        description = "👑🧟",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.super_infected.kit_super_infected_render
    },
    [BedwarsKit.INFECTED_TANK] = {
        name = "Infected Tank",
        description = "🧟‍♂️",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.infected_tank.kit_infected_tank_render
    },
    [BedwarsKit.INFECTED_RUSH] = {
        name = "Infected Rush",
        description = "🧟‍♂️",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.infected_rush.kit_infected_rush_render
    },
    [BedwarsKit.INFECTED_DISRUPTOR] = {
        name = "Infected Disruptor",
        description = "🧟‍♂️",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.infected_disruptor.kit_infected_disruptor_render
    },
    [BedwarsKit.INFECTED_PROWLER] = {
        name = "Infected Prowler",
        description = "🧟‍♂️",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.infected_prowler.kit_infected_prowler_render
    },
    [BedwarsKit.ICE_QUEEN] = {
        name = "Freiya",
        description = "Dealing damage will apply stacks of Frost. At four stacks, Frost is consumed and applies Frostbite to the target, making them fragile. Diamond and Emerald Swords are replaced by the Ice Sword, which applies two stacks per hit. Use your Frost Explosion ability to immediately deal damage to nearby targets with stacks of Frost.",
        basePriceRobux = 399,
        gamepassId = 25647124,
        difficulty = BedwarsKitDifficulty.EASY,
        bedCoinProduct = {
            bedCoinProductId = 18
        },
        renderImage = images.kits.ice_queen.kit_ice_queen_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.ICE_SWORD
            }
        },
        kitClass = BedwarsClass.FIGHTER,
        forgeGearSubstitutes = {
            [ItemType.DIAMOND_SWORD] = ItemType.ICE_SWORD
        },
        abilities = {
            {
                abilityId = AbilityId.ICE_QUEEN
            }
        }
    },
    [BedwarsKit.AERY] = {
        name = "Aery",
        description = "Killing enemies adds to your collection of spirit butterflies. Each spirit butterfly amplifies sword & projectile damage. Aery's base health is reduced by 10%.",
        unlockedInBattlePass = true,
        hpModifier = 0.9,
        difficulty = BedwarsKitDifficulty.MEDIUM,
        renderImage = images.kits.aery.kit_aery_render,
        battlepassSeason = BattlePass.season3,
        kitClass = BedwarsClass.FIGHTER
    },
    [BedwarsKit.YETI] = {
        name = "Yeti",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        description = "Glacial Roar freezes nearby blocks and enrages you, boosting movement and mining speed. Mine " .. tostring(YetiBalance.PRIMAL_STRENGTH_STACKS) .. " frozen blocks while Enraged to charge Primal Strength and knock enemies farther with your next melee hit. Build a Snow Den to mine beneath you. Roar inside to shatter it, damaging, slowing and knocking back nearby enemies.",
        difficulty = BedwarsKitDifficulty.MEDIUM,
        battlepassSeason = BattlePass.season3,
        renderImage = images.kits.yeti.kit_yeti_render,
        kitClass = BedwarsClass.DESTROYER,
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.YETI_GLACIAL_ROAR,
                triggerConfigOverride = {
                    abilityType = "KitPrimary",
                    abilityButton = {
                        icon = BedwarsImageId.YETI_GLACIAL_ROAR
                    }
                }
            },
            {
                innate = true,
                abilityId = AbilityId.YETI_SNOW_DEN
            },
            {
                abilityId = AbilityId.YETI_DISMISS_DEN
            }
        },
        devProductId = DevProduct.YETI_KIT,
        featured = {
            text = "RETURNING"
        }
    },
    [BedwarsKit.GINGERBREAD_MAN] = {
        name = "Gingerbread Man",
        basePriceRobux = 599,
        description = "Place gumdrops bounce pads for extreme movement. Using a gumdrop bounce pad negates all fall damage and grants a shield.",
        unlockedInBattlePass = true,
        devProductId = DevProduct.GINGERBREAD_MAN_KIT,
        featured = {
            text = "RETURNING"
        },
        difficulty = BedwarsKitDifficulty.HARD,
        renderImage = images.kits.gingerbread_man.kit_gingerbread_man_render,
        battlepassSeason = BattlePass.season3,
        kitClass = BedwarsClass.SUPPORT,
        kitItems = {
            {
                featuredInKitSelection = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.GUMDROP_BOUNCE_PAD
            }
        }
    },
    [BedwarsKit.SANTA] = {
        name = "Santa",
        basePriceRobux = 599,
        description = "Play as Santa and call in high-explosive sleigh strafe runs!",
        unlockedInBattlePass = true,
        devProductId = DevProduct.SANTA_KIT,
        featured = {
            text = "RETURNING"
        },
        difficulty = BedwarsKitDifficulty.HARD,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.SANTA_BOMB
            },
            {
                itemType = ItemType.SANTA_BOMB_SIEGE
            }
        },
        battlepassSeason = BattlePass.season3,
        renderImage = images.kits.santa.kit_santa_render,
        kitClass = BedwarsClass.SUPPORT,
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.SANTA_TELEPORT
            },
            {
                innate = true,
                abilityId = AbilityId.SANTA_CHIMNEY_CYCLE
            }
        }
    },
    [BedwarsKit.FROSTY] = {
        name = "Frosty",
        description = "Get a free Frosted Snowball every few seconds and keep half when you die. Each hit pierces armor, slows enemies and Chills them, weakening their armor so your whole team deals more damage. Snowballs also put out fire. Pack them into a Snow Boulder that explodes on nearby enemies.",
        unlockedInBattlePass = true,
        basePriceRobux = 599,
        difficulty = BedwarsKitDifficulty.EASY,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.FROSTED_SNOWBALL,
                loadoutinfo = {
                    reoccuringTimeSeconds = FrostyBalance.GIVE_COOLDOWN
                }
            }
        },
        battlepassSeason = BattlePass.season3,
        renderImage = images.kits.frosty.kit_frosty_render,
        kitClass = BedwarsClass.RANGED,
        abilities = {
            {
                innate = true,
                abilityId = AbilityId.FROSTY_SNOW_BOULDER
            }
        },
        devProductId = DevProduct.FROSTY_KIT,
        featured = {
            text = "RETURNING"
        },
        bedCoinProduct = {
            bedCoinProductId = 85
        }
    },
    [BedwarsKit.REGENT] = {
        name = "Void Regent",
        description = "Use a Void Axe to dash forward while slashing at enemies, healing for a portion of the damage dealt.\n\n<i>(Part of the Holiday 2021 Bundle)</i>",
        notGiftable = true,
        limitedTime = true,
        difficulty = BedwarsKitDifficulty.HARD,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.VOID_AXE
            }
        },
        renderImage = images.kits.regent.kit_regent_render,
        kitClass = BedwarsClass.MOVEMENT
    },
    [BedwarsKit.SMOKE] = {
        name = "Smoke",
        description = "A stealth-focused kit that uses smoke charges to grant invisibility.",
        unlockedInBattlePass = true,
        difficulty = BedwarsKitDifficulty.HARD,
        renderImage = images.kits.smoke.kit_smoke_render,
        kitItems = {
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.SMOKE_BOMB
            },
            {
                itemType = ItemType.SMOKE_BLOCK
            }
        },
        battlepassSeason = BattlePass.season3,
        kitClass = BedwarsClass.DESTROYER
    },
    [BedwarsKit.DASHER] = {
        name = "Yuzi",
        description = "Swords are replaced by traditional Dao Swords. Hold attack to execute a forward dash AOE attack.",
        basePriceRobux = 399,
        gamepassId = 28594502,
        difficulty = BedwarsKitDifficulty.HARD,
        kitItems = {
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.WOOD_DAO
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.STONE_DAO
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.IRON_DAO
            },
            {
                removeWhenDeactivatingKit = true,
                itemType = ItemType.DIAMOND_DAO
            },
            {
                featuredInKitSelection = true,
                previewOnLobbyDisplayModel = true,
                removeWhenDeactivatingKit = true,
                itemType = ItemType.EMERALD_DAO
            }
        },
        bedCoinProduct = {
            bedCoinProductId = 19
        },
        renderImage = images.kits.dasher.kit_dasher_render,
        kitClass = BedwarsClass.MOVEMENT,
        forgeGearSubstitutes = {
            [ItemType.WOOD_SWORD] = ItemType.WOOD_DAO,
            [ItemType.STONE_SWORD] = ItemType.STONE_DAO,
            [ItemType.IRON_SWORD] = ItemType.IRON_DAO,
            [ItemType.DIAMOND_SWORD] = ItemType.DIAMOND_DAO,
            [ItemType.EMERALD_SWORD] = ItemType.EMERALD_DAO
        },
        abilities = {
            {
                abilityId = AbilityId.DASH
            }
        }
    }
}
local ALCHEMIST = BedwarsKit.ALCHEMIST
local t14 = {
    name = "Alchemist",
    description = "Use flasks to brew various potions with foraged ingredients.",
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.alchemist.kit_alchemist_render,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            itemType = ItemType.INVISIBILITY_POTION
        },
        {
            itemType = ItemType.ALCHEMIST_FLASK
        }
    }
}
local t15 = {
    abilityId = AbilityId.ALCHEMIST_ADD_FLOWER
}
local t16 = {
    abilityType = "KitPrimary"
}
local image = getItemMeta(ItemType.WILD_FLOWER).image

if image == nil then
    image = ""
end

t16.abilityButton = {
    icon = image
}
t15.triggerConfigOverride = t16

local t18 = {
    abilityId = AbilityId.ALCHEMIST_ADD_MUSHROOMS
}
local t19 = {
    abilityType = "KitSecondary"
}
local image2 = getItemMeta(ItemType.MUSHROOMS).image

if image2 == nil then
    image2 = ""
end

t19.abilityButton = {
    icon = image2
}
t18.triggerConfigOverride = t19

local t21 = {
    abilityId = AbilityId.ALCHEMIST_ADD_THORNS
}
local t22 = {
    abilityType = "KitTertiary"
}
local image3 = getItemMeta(ItemType.THORNS).image

if image3 == nil then
    image3 = ""
end

t22.abilityButton = {
    icon = image3
}
t21.triggerConfigOverride = t22
t14.abilities = { t15, t18, t21 }
t14.unlockedInBattlePass = true
t14.battlepassSeason = BattlePass.season4
t14.kitClass = BedwarsClass.SUPPORT
t1[ALCHEMIST] = t14
t1[BedwarsKit.MINER] = {
    name = "Miner",
    description = "Killing enemies turns them into stone. The Miner can then break down the stone for valuables resources (scaled by the price of the enemy's armor + sword). Unable to purchase Axes.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    kitItems = {
        {
            previewOnLobbyDisplayModel = true,
            itemType = ItemType.MINER_PICKAXE
        }
    },
    renderImage = images.kits.miner.kit_miner_render,
    bedCoinProduct = {
        bedCoinProductId = 20
    },
    gamepassId = Gamepass.MINER,
    kitClass = BedwarsClass.ECONOMY
}
t1[BedwarsKit.MIDNIGHT] = {
    name = "Nyx",
    description = "Trigger the darkness of Midnight to deal ramping increased damage and armor pen.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.midnight.kit_midnight_render,
    battlepassSeason = BattlePass.season4,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.MIDNIGHT,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = images.kits.midnight.mythic_scythe_image
                }
            }
        }
    }
}
t1[BedwarsKit.SHEEP_HERDER] = {
    name = "Sheep Herder",
    description = "Find and tame wild sheep around the map. Each tamed sheep amplifies your damage.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.sheep_herder.kit_sheep_herder_render,
    battlepassSeason = BattlePass.season4,
    kitItems = {
        {
            previewOnLobbyDisplayModel = true,
            itemType = ItemType.CROOK
        }
    },
    kitClass = BedwarsClass.FIGHTER
}
t1[BedwarsKit.BEAST] = {
    name = "Crocowolf",
    description = "Being in the vicinity of damage dealt builds bloodlust. Activate Beast Form to temporarily give you enhanced damage, knockback, and movement speed. Dealing damage to non-player entities builds more bloodlust. When your bed breaks you will be given full bloodlust.",
    forceSkin = true,
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.beast.kit_beast_render,
    battlepassSeason = BattlePass.season4,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.BEAST_FORM
        }
    }
}
t1[BedwarsKit.METAL_DETECTOR] = {
    name = "Metal Detector",
    description = "Use a Metal Detector to find treasure around the map.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.metal_detector.kit_metal_detector_render,
    battlepassSeason = BattlePass.season4,
    kitClass = BedwarsClass.ECONOMY,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.METAL_DETECTOR,
            innateItem = {
                amount = 1
            }
        }
    }
}
t1[BedwarsKit.CONQUEROR] = {
    name = "Conqueror",
    description = "Place banners to empower nearby allies.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.conqueror.kit_conqueror_render,
    battlepassSeason = BattlePass.season4,
    kitClass = BedwarsClass.SUPPORT,
    kitItems = {
        {
            itemType = ItemType.DAMAGE_BANNER
        },
        {
            itemType = ItemType.DEFENSE_BANNER
        },
        {
            itemType = ItemType.HEAL_BANNER
        }
    }
}
t1[BedwarsKit.CYBER] = {
    name = "Cyber",
    description = "Deploy and control drones to pick up resources from around the map. Drones can also airdrop primed TNT.",
    basePriceRobux = 399,
    gamepassId = 42490369,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.cyber.kit_cyber_render,
    bedCoinProduct = {
        bedCoinProductId = 21
    },
    abilities = {
        {
            abilityId = AbilityId.DRONE_SPEED_BOOST
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.DRONE
        }
    },
    kitClass = BedwarsClass.ECONOMY
}
t1[BedwarsKit.EMBER] = {
    name = "Ember",
    description = "Charge the Blade of Fire to ignite in a deadly spin! Striking enemies OR killing Lumen will upgrade your ability to a much more powerful spin.",
    hiddenInShopTillUnlocked = true,
    notGiftable = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.ember.kit_ember_render,
    kitClass = BedwarsClass.FIGHTER,
    forgeGearSubstitutes = {
        [ItemType.DIAMOND_SWORD] = ItemType.INFERNAL_SABER
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.INFERNAL_SABER
        }
    }
}
t1[BedwarsKit.LUMEN] = {
    name = "Lumen",
    description = "Charge the Sword of Light to shoot powerful waves at enemies! Hitting light waves OR killing Ember will upgrade your ability to shoot many powerful beams at once.",
    hiddenInShopTillUnlocked = true,
    notGiftable = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.lumen.kit_lumen_render,
    kitClass = BedwarsClass.FIGHTER,
    forgeGearSubstitutes = {
        [ItemType.DIAMOND_SWORD] = ItemType.HEAVENLY_SWORD
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.HEAVENLY_SWORD
        }
    }
}
t1[BedwarsKit.MERCHANT] = {
    name = "Merchant Marco",
    description = "Get resources back on certain item shop purchases! This refund is randomized each game!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.merchant.kit_merchant_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.ECONOMY,
    kitItems = {
        {
            itemType = ItemType.IRON,
            innateItem = {
                amount = 15,
                firstSpawnOnly = true
            }
        }
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.MERCHANT_REROLL
        }
    }
}
t1[BedwarsKit.DINO_TAMER] = {
    name = "Dino Tamer Dom",
    description = "Can purchase a Dino mount. Charge into defenses to knock them down!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.dino_tamer.kit_dino_tamer_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.DESTROYER,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.DINO_DEPLOY
        }
    },
    abilities = {
        {
            abilityId = AbilityId.DINO_CHARGE
        }
    },
    previewLobbyDisplayConfig = {
        mount = MountType.DINO
    }
}
t1[BedwarsKit.WIND_WALKER] = {
    name = "Zephyr",
    description = "Killing enemies gives you a stack of wind, decaying a short while after. Each stack of wind gives you more speed and adds a second wind strike to your attack. At 5 stacks you can triple jump!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.wind_walker.kit_wind_walker_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.MOVEMENT,
    lore = ZephyrLoreStory
}
t1[BedwarsKit.STAR_COLLECTOR] = {
    name = "Star Collector Stella",
    description = "Pick up floating stars around the map. Consume them while near teammates to share permanent Max Health and Critical Strike chance!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.star_collector.kit_star_collector_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.SUPPORT
}
t1[BedwarsKit.PINATA] = {
    name = "Lucía",
    description = "Use the candy you get from damaging players to fill up your piñata. When you're ready, smash it for lots of loot!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.pinata.kit_pinata_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.ECONOMY,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.PINATA,
            innateItem = {
                amount = 1
            }
        }
    }
}
t1[BedwarsKit.SPIRIT_ASSASSIN] = {
    name = "Evelynn",
    description = "Damage enemies to attract nearby spirits. Consume spirits to instantly teleport and gain an attack buff for a short duration.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.spirit_assassin.kit_spirit_assassin_render,
    bedCoinProduct = {
        bedCoinProductId = 22
    },
    gamepassId = Gamepass.EVELYNN,
    kitClass = BedwarsClass.FIGHTER,
    lore = EvenlynnLoreStory
}
t1[BedwarsKit.BATTERY] = {
    name = "Cobalt",
    description = "Every time you take damage you have a chance of dropping a battery on the ground. Once the battery activates you can pick it up for a small shield. After collecting 3 batteries you will overload, gaining movement speed and damage!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.battery.kit_battery_render,
    battlepassSeason = BattlePass.season5,
    kitClass = BedwarsClass.TANK
}
t1[BedwarsKit.HANNAH] = {
    name = "Hannah",
    description = "Activate your Execute ability to defeat a nearby enemy with low health! Hannah's base health is reduced by 10%.",
    unlockedInBattlePass = false,
    basePriceRobux = 399,
    gamepassId = 83730490,
    hpModifier = 0.9,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.hannah.kit_hannah_render,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 23
    }
}
t1[BedwarsKit.DRAGON_SLAYER] = {
    name = "Kaliyah",
    description = "A fearsome warrior with a fiery punch!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.DRAGON_SLAYER_RENDER,
    battlepassSeason = BattlePass.season6,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.DRAGON_SLAYER_PUNCH
        }
    }
}
t1[BedwarsKit.MAGE] = {
    name = "Whim",
    description = "Master arcane secrets to unlock elemental powers! Spawn with a magic spellbook. Deal 20% reduced damage with swords and take 10% increased damage from all sources.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.MAGE_RENDER,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.MAGE_SPELLBOOK,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.WIZARD_STICK,
            innateItem = {
                amount = 1,
                disableSword = true
            }
        }
    },
    battlepassSeason = BattlePass.season6,
    kitClass = BedwarsClass.FIGHTER
}
t1[BedwarsKit.VOID_DRAGON] = {
    name = "Xu'rot",
    description = "Transform into Dragon Form, unlocking a decaying dragon breath and the ability to fly. Items can't be used while in dragon form and damage scales with the highest tier sword obtained.",
    unlockedInBattlePass = true,
    forceSkin = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.VOID_DRAGON_RENDER,
    battlepassSeason = BattlePass.season6,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            abilityId = AbilityId.END_DRAGON
        }
    }
}
t1[BedwarsKit.NECROMANCER] = {
    name = "Crypt",
    description = "Claim souls to build your undead army! Could be unlocked for FREE by completing Crypt's Trials during the Halloween 2022 event.",
    basePriceRobux = 399,
    gamepassId = 97149830,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.necromancer.kit_necromancer_render,
    bedCoinProduct = {
        bedCoinProductId = 24
    },
    kitClass = BedwarsClass.FIGHTER,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.NECROMANCER_STAFF,
            innateItem = {
                amount = 1
            }
        }
    }
}
t1[BedwarsKit.PALADIN] = {
    name = "Lani",
    description = "An ascended healer, Lani can purchase the Scepter of Light. Use this Scepter to fly to your low health allies, providing healing and damage reduction!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.PALADIN_RENDER,
    battlepassSeason = BattlePass.season6,
    kitClass = BedwarsClass.SUPPORT,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SCEPTER
        }
    }
}
t1[BedwarsKit.DISRUPTOR] = {
    name = "Zenith",
    description = "Deploy a satellite to disrupt enemy team economies. Enemy shop prices are increased and you get a cut of each purchase!",
    gamepassId = 104797973,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.disruptor.kit_disruptor_render,
    kitClass = BedwarsClass.ECONOMY,
    bedCoinProduct = {
        bedCoinProductId = 25
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SATELLITE_DISH
        }
    }
}
t1[BedwarsKit.JAILOR] = {
    name = "Warden",
    description = "Imprison the souls of recently killed enemies to increase their respawn time. For each actively imprisoned soul you gain Break Speed and Shield Regeneration.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.WARDEN_RENDER,
    battlepassSeason = BattlePass.season6,
    kitClass = BedwarsClass.DESTROYER
}
t1[BedwarsKit.FROSTY_HAMMER] = {
    name = "Adetunde",
    description = "Start with a powerful Frost Hammer. Damaging people using the hammer has a chance to drop Frost Crystals which can be used to upgrade your hammer.",
    gamepassId = 111620008,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.adetunde.kit_adetunde_render,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 26
    },
    forgeGearSubstitutes = {
        [ItemType.WOOD_SWORD] = ItemType.FROSTY_HAMMER
    },
    abilities = {
        {
            abilityId = AbilityId.FROST_SHIELD
        },
        {
            abilityId = AbilityId.FROST_HAMMER_SLAM
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FROSTY_HAMMER,
            innateItem = {
                amount = 1,
                disableSword = true
            }
        }
    }
}
t1[BedwarsKit.SEAHORSE] = {
    name = "Sheila",
    description = "Start the game with an egg on your shoulder. Get kills to hatch and evolve your Seahorse, increasing its damage and unlocking passive abilities.\n<i>(Part of the Holiday 2022 Bundle)</i>",
    limitedTime = true,
    notGiftable = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.seahorse.kit_seahorse_render,
    kitClass = BedwarsClass.FIGHTER
}
t1[BedwarsKit.HATTER] = {
    name = "Umbra",
    description = "Toss a hat onto other players to gain the ability to teleport to them from anywhere on the map. Ally players near the target destination are given boosted movement speed and several seconds of invulnerability while enemy players are knocked back and briefly slowed.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.hatter.kit_hatter_render,
    kitClass = BedwarsClass.SUPPORT,
    battlepassSeason = BattlePass.season7,
    abilities = {
        {
            abilityId = AbilityId.HATTER_PEEK
        },
        {
            abilityId = AbilityId.HATTER_TELEPORT
        },
        {
            abilityId = AbilityId.HATTER_TARGET_ALERT
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TELEPORT_HAT
        }
    }
}
t1[BedwarsKit.OWL] = {
    name = "Whisper",
    description = "Control a Spirit Owl to support ally players. Unlocked at Player Level 10.",
    notGiftable = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = BedwarsImageId.OWL_KIT_RENDER,
    kitClass = BedwarsClass.SUPPORT,
    abilities = {
        {
            abilityId = AbilityId.OWL_LIFT
        },
        {
            abilityId = AbilityId.OWL_HEAL
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.OWL_ORB,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        }
    }
}
t1[BedwarsKit.BLOOD_ASSASSIN] = {
    name = "Caitlyn",
    description = "Fulfill assassination contracts to empower your attacks with a deadly decay.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.blood_assassin.kit_blood_assassin_render,
    kitClass = BedwarsClass.FIGHTER,
    battlepassSeason = BattlePass.season7,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.BLOOD_ASSASSIN_MENU,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = images.kits.blood_assassin.abilities.blood_assassin_ability_icon
                }
            }
        }
    }
}
t1[BedwarsKit.QUEEN_BEE] = {
    name = "Flora",
    description = "Use explosive beehives to deal high damage to enemies or throw them at yourself for a massive launch.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.queen_bee.kit_queen_bee_render,
    kitClass = BedwarsClass.MOVEMENT,
    battlepassSeason = BattlePass.season7,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.QUEEN_BEE_GLIDE,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = images.kits.queen_bee.abilities.queen_bee_glide_ability_icon
                }
            }
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.BEEHIVE_GRENADE,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            },
            loadoutinfo = {
                reoccuringTimeSeconds = BalanceFile.FLORA_GRENADE_INTERVAL
            }
        }
    }
}
t1[BedwarsKit.DRILL] = {
    name = "Drill",
    description = "Purchase Drills to deploy on Diamond and Emerald generators. Drills automatically harvest 2x gen resources. Control them to fight off attackers.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.DRILL_KIT_RENDER,
    kitClass = BedwarsClass.ECONOMY,
    battlepassSeason = BattlePass.season7,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.DRILL,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.DRILL_CONTROLLER,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        }
    }
}
t1[BedwarsKit.LYLA] = {
    name = "Lyla",
    description = "Your bow is replaced with the Floral Bow! Shooting an enemy twice will bloom a flower on their head, attracting a swarm of bees!",
    gamepassId = 169772861,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.FLOWER_KIT,
    kitClass = BedwarsClass.RANGED,
    bedCoinProduct = {
        bedCoinProductId = 27
    },
    forgeGearSubstitutes = {
        [ItemType.WOOD_BOW] = ItemType.FLOWER_BOW,
        [ItemType.WOOD_CROSSBOW] = ItemType.FLOWER_CROSSBOW,
        [ItemType.HEADHUNTER] = ItemType.FLOWER_HEADHUNTER
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FLOWER_BOW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FLOWER_CROSSBOW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FLOWER_HEADHUNTER
        }
    }
}
t1[BedwarsKit.IGNIS] = {
    name = "Ignis",
    description = "Use a spirit bridge to travel around the map healing your allies and providing them with armor buffs.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.IGNIS_KIT_RENDER,
    kitClass = BedwarsClass.SUPPORT,
    battlepassSeason = BattlePass.season8,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SPIRIT_BRIDGE
        }
    }
}
t1[BedwarsKit.ELEKTRA] = {
    name = "Elektra",
    description = "Dash through players to deal electric damage! Hold up to two stacks of dashes and regain all stacks if you kill an enemy with your dash.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.ELEKTRA_KIT_RENDER,
    kitClass = BedwarsClass.MOVEMENT,
    battlepassSeason = BattlePass.season8,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.ELECTRIC_DASH,
            rechargeTimeSeconds = BalanceFile.ELEKTRA.ELECTRIC_DASH_SECONDS_PER_CHARGE
        }
    }
}
t1[BedwarsKit.CARD] = {
    name = "Fortuna",
    description = "Summon cards to attack players! Deal damage to enhance your cards with different effects.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.FORTUNA_KIT_RENDER,
    kitClass = BedwarsClass.FIGHTER,
    battlepassSeason = BattlePass.season8,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.CARD_THROW
        },
        {
            abilityId = AbilityId.CARD_UPGRADES
        }
    }
}
t1[BedwarsKit.TALIYAH] = {
    name = "Taliyah",
    description = "Buy eggs & hatch them into chickens! Chickens can either be sold back to the merchant or deployed in combat!",
    notGiftable = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.TALIYAH_KIT_RENDER,
    kitClass = BedwarsClass.ECONOMY,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.CHICKEN_EGG
        }
    }
}
t1[BedwarsKit.MIMIC] = {
    name = "Milo",
    description = "Disguise as a block and pickpocket other players!",
    basePriceRobux = 399,
    gamepassId = 255781462,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.MIMIC_KIT_RENDER,
    kitClass = BedwarsClass.ECONOMY,
    bedCoinProduct = {
        bedCoinProductId = 28
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.MIMIC_BLOCK
        },
        {
            innate = true,
            abilityId = AbilityId.MIMIC_BLOCK_HIDDEN
        },
        {
            innate = true,
            abilityId = AbilityId.MIMIC_BLOCK_PICKPOCKET
        }
    }
}
t1[BedwarsKit.WARLOCK] = {
    name = "Eldric",
    description = "Drain health from enemies or sacrifice your health to heal allies. Could be unlocked for FREE by completing Crypt's Coven during the Halloween 2023 event.",
    basePriceRobux = 399,
    gamepassId = 641095710,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.warlock.kit_warlock_render,
    bedCoinProduct = {
        bedCoinProductId = 29
    },
    kitClass = BedwarsClass.FIGHTER,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.WARLOCK_STAFF,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true,
                disableSword = false
            }
        }
    },
    previewLobbyDisplayConfig = {
        poseAnimation = AnimationType.WARLOCK_IDLE
    }
}
t1[BedwarsKit.CAT] = {
    name = "Yamini",
    description = "Climb and pounce with feline dexterity! Fall damage is reduced since you always land on your feet.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.CAT_KIT_RENDER,
    kitClass = BedwarsClass.MOVEMENT,
    battlepassSeason = BattlePass.season9,
    abilities = {
        {
            abilityId = AbilityId.CAT_POUNCE
        }
    }
}
t1[BedwarsKit.SLIME_TAMER] = {
    name = "Noelle",
    description = "Tame slimes to befriend your team, providing your teammates with unique buffs that strengthen over time!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.slime_tamer.kit_slime_tamer_render,
    kitClass = BedwarsClass.SUPPORT,
    battlepassSeason = BattlePass.season9,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SLIME_TAMER_FLUTE,
            innateItem = {
                amount = 1
            }
        },
        {
            itemType = ItemType.HEALING_SLIME
        },
        {
            itemType = ItemType.VOID_SLIME
        },
        {
            itemType = ItemType.STICKY_SLIME
        },
        {
            itemType = ItemType.FROSTY_SLIME
        }
    }
}
t1[BedwarsKit.STEAM_ENGINEER] = {
    name = "Cogsworth",
    description = "Deploy robots that search for generators and collect resources!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.STEAM_ENGINEER_RENDER,
    kitClass = BedwarsClass.ECONOMY,
    battlepassSeason = BattlePass.season9,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.STEAM_ENGINEER_OVERCLOCK
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.GATHER_BOT_BASIC,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.GATHER_BOT_PRO
        }
    }
}
t1[BedwarsKit.BLOCK_KICKER] = {
    name = "Terra",
    description = "Stomp the ground to gather protective blocks, then kick them at your enemies. Each successful hit permanently increases kick damage!",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.block_kicker.kit_block_kicker_render,
    kitClass = BedwarsClass.FIGHTER,
    battlepassSeason = BattlePass.season9,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.BLOCK_KICK
        },
        {
            innate = true,
            abilityId = AbilityId.BLOCK_STOMP
        }
    }
}
t1[BedwarsKit.NINJA] = {
    name = "Umeko",
    description = "Use chakrams to fight at mid-range. You can turn invisible and escape from battle if you get attacked by a melee attack.",
    unlockedInBattlePass = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.ninja.kit_ninja_render,
    kitClass = BedwarsClass.RANGED,
    battlepassSeason = BattlePass.season9,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.NINJA_CHAKRAM_1
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.NINJA_CHAKRAM_2
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.NINJA_CHAKRAM_3
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.NINJA_CHAKRAM_4
        }
    }
}
t1[BedwarsKit.ELK_MASTER] = {
    name = "Sigrid",
    description = "Summon your mount, charge at your enemies and send them flying! Cannot use weapons while riding the Elk.",
    notGiftable = true,
    limitedTime = true,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.elk_master.kit_elk_master_render,
    kitClass = BedwarsClass.MOVEMENT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.ELK_MOUNTED
        },
        {
            abilityId = AbilityId.ELK_ANTLER_UPPERCUT
        },
        {
            innate = true,
            abilityId = AbilityId.ELK_SUMMON
        },
        {
            abilityId = AbilityId.ELK_DISMISS
        }
    },
    previewLobbyDisplayConfig = {
        mount = MountType.ELK
    }
}
t1[BedwarsKit.DRAGON_SWORD] = {
    name = "Lian",
    description = "A mysterious warrior gifted by the dragon. Control the swords to fight your enemy",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.dragon_sword.kit_dragon_sword_render,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 30
    },
    gamepassId = Gamepass.LIAN,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.DRAGON_SWORD,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = images.kits.dragon_sword.abilities.dragon_sword_ability_icon
                }
            }
        },
        {
            innate = true,
            abilityId = AbilityId.DRAGON_SWORD_ULT,
            triggerConfigOverride = {
                abilityType = "KitSecondary",
                abilityButton = {
                    icon = images.kits.dragon_sword.abilities.dragon_sword_ultimate_ability_icon
                }
            }
        }
    }
}
t1[BedwarsKit.FALCONER] = {
    name = "Bekzat",
    description = "Summon a mythical falcon to dominate an area. Work in tandem to critically strike your companion's targets with your feather light bows",
    unlockedInBattlePass = true,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.falconer.kit_falconer_render,
    kitClass = BedwarsClass.RANGED,
    forgeGearSubstitutes = {
        [ItemType.WOOD_BOW] = ItemType.FALCONER_BOW,
        [ItemType.WOOD_CROSSBOW] = ItemType.FALCONER_CROSSBOW,
        [ItemType.HEADHUNTER] = ItemType.FALCONER_HEADHUNTER
    },
    battlepassSeason = BattlePass.season10,
    bedCoinProduct = {
        bedCoinProductId = 40
    },
    gamepassId = Gamepass.BEKZAT_KIT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.ACTIVATE_FALCON_INDICATOR
        },
        {
            innate = true,
            abilityId = AbilityId.RECALL_FALCON
        },
        {
            abilityId = AbilityId.SEND_FALCON
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FALCONER_BOW
        },
        {
            itemType = ItemType.FALCONER_CROSSBOW
        },
        {
            itemType = ItemType.FALCONER_HEADHUNTER
        }
    }
}
t1[BedwarsKit.AGNI] = {
    name = "Agni",
    description = "Throw cluster bombs at your enemies and watch them go flying! Blast off with your Rocket Boost ability.",
    unlockedInBattlePass = true,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.agni.kit_agni_render,
    kitClass = BedwarsClass.FIGHTER,
    battlepassSeason = BattlePass.season10,
    lore = AngiLoreStory,
    bedCoinProduct = {
        bedCoinProductId = 41
    },
    gamepassId = Gamepass.AGNI_KIT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.ROCKET_DETONATE
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.CLUSTER_BOMB,
            loadoutinfo = {
                reoccuringTimeSeconds = AgniKitUtil.CLUSTER_INTERVAL
            }
        }
    }
}
t1[BedwarsKit.NYOKA] = {
    name = "Nyoka",
    description = "Charge your Mending Canopy to shine healing light on your allies.",
    unlockedInBattlePass = true,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.EASY,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.MENDING_CANOPY_STAFF_TIER_1,
            loadoutinfo = {
                startingItem = true
            }
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.MENDING_CANOPY_STAFF_TIER_2
        },
        {
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.MENDING_CANOPY_STAFF_TIER_3
        }
    },
    renderImage = images.kits.nyoka.kit_nyoka_render,
    kitClass = BedwarsClass.SUPPORT,
    battlepassSeason = BattlePass.season10,
    bedCoinProduct = {
        bedCoinProductId = 42
    },
    gamepassId = Gamepass.NYOKA_KIT
}
t1[BedwarsKit.TINKER] = {
    name = "Hephaestus",
    description = "Upgrade your Talos Mech to increase your shield and damage! Activate Self-Destruct to deal massive damage.",
    unlockedInBattlePass = true,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.tinker.kit_tinker_render,
    kitClass = BedwarsClass.TANK,
    battlepassSeason = BattlePass.season10,
    bedCoinProduct = {
        bedCoinProductId = 43
    },
    gamepassId = Gamepass.HEPHAESTUS_KIT,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TINKER_WOOD_CHAINSAW,
            loadoutinfo = {
                startingItem = true
            }
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TINKER_DIAMOND_CHAINSAW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TINKER_EMERALD_CHAINSAW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TINKER_IRON_CHAINSAW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TINKER_VOID_CHAINSAW
        },
        {
            itemType = ItemType.TINKER_IRON_MECH_UPGRADE
        },
        {
            itemType = ItemType.TINKER_DIAMOND_MECH_UPGRADE
        },
        {
            itemType = ItemType.TINKER_EMERALD_MECH_UPGRADE
        },
        {
            itemType = ItemType.TINKER_VOID_MECH_UPGRADE
        }
    },
    abilities = {
        {
            abilityId = AbilityId.TINKER_SELF_REPAIR
        },
        {
            abilityId = AbilityId.TINKER_SELF_DESTRUCTION
        }
    },
    previewLobbyDisplayConfig = {
        characterScaleMultiplier = 0.67,
        mount = MountType.TINKER
    }
}
t1[BedwarsKit.STYX] = {
    name = "Styx",
    description = "Connect your Confluence portal to a slain enemy to teleport you and your allies to their location.",
    unlockedInBattlePass = true,
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.styx.kit_styx_render,
    kitClass = BedwarsClass.MOVEMENT,
    battlepassSeason = BattlePass.season10,
    lore = StyxLoreStory,
    bedCoinProduct = {
        bedCoinProductId = 44
    },
    gamepassId = Gamepass.STYX_KIT,
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.STYX_ENTRANCE_PORTAL
        }
    }
}
t1[BedwarsKit.HARPOON] = {
    name = "Triton",
    description = "An agile warrior with a Trident! Hurl your trident toward a wall, or your opponents, to quickly travel and dominate the battlefield.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.harpoon.kit_harpoon_render,
    kitClass = BedwarsClass.MOVEMENT,
    bedCoinProduct = {
        bedCoinProductId = 31
    },
    gamepassId = Gamepass.TRITON,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.HARPOON
        }
    }
}
t1[BedwarsKit.JELLYFISH] = {
    name = "Marina",
    description = "Deploy jellyfish and electrify them with your Electric Pulse ability, causing them to zap nearby enemies. Connect jellyfish to increase the range and power of your ability.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.jellyfish.kit_jellyfish_render,
    kitClass = BedwarsClass.DEFENDER,
    bedCoinProduct = {
        bedCoinProductId = 32
    },
    gamepassId = Gamepass.MARINA_KIT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.ELECTRIFY_JELLYFISH,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = BedwarsImageId.ELECTRIFY_JELLYFISH_ICON
                }
            }
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.JELLYFISH,
            innateItem = {
                amount = 2,
                firstSpawnOnly = true
            },
            loadoutinfo = {
                reoccuringTimeSeconds = JellyfishBalance.GetJellyfishTime
            }
        }
    }
}
t1[BedwarsKit.OASIS] = {
    name = "Nahla",
    description = "Use Water Veil to temporarily boost the health regen of nearby allies. Purchase upgrades for your Oasis Vessel to strengthen your healing and buffing abilities.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.oasis.kit_oasis_render,
    kitClass = BedwarsClass.SUPPORT,
    bedCoinProduct = {
        bedCoinProductId = 54
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.OASIS_HEAL_VEIL,
            triggerConfigOverride = {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = BedwarsImageId.OASIS_WATER_VEIL
                }
            }
        }
    },
    devProductId = DevProduct.OASIS_KIT,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.OASIS_VESSEL,
            loadoutinfo = {
                startingItem = true
            }
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.OASIS_VESSEL_2
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.OASIS_VESSEL_3
        }
    }
}
t1[BedwarsKit.BLACK_MARKET_TRADER] = {
    name = "Wren",
    description = "Summon a secret black market offering powerful potions and random deals. Earn a cut from every sale, and use shadow coins gathered from fallen players to upgrade your shop.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.black_market_trader.kit_black_market_trader_render,
    kitClass = BedwarsClass.ECONOMY,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.OPEN_BLACK_MARKET
        },
        {
            abilityId = AbilityId.CLOSE_BLACK_MARKET
        }
    },
    bedCoinProduct = {
        bedCoinProductId = 34
    },
    gamepassId = Gamepass.WREN_KIT,
    lore = WrenLoreStory
}
t1[BedwarsKit.SWORD_SHIELD] = {
    name = "Isabel",
    description = "Upgrade her shield by purchasing better swords. Each upgraded shield will block more damage before breaking. The final upgrade, the Emerald Shield, will block all damage from the first hit. Shields reactivate after 30 seconds.",
    freeKit = true,
    disableKitRenting = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.sword_shield.kit_sword_shield_render,
    kitClass = BedwarsClass.FIGHTER
}
t1[BedwarsKit.BERSERKER] = {
    name = "Ragnar",
    description = "Use your Berserker Rage ability to increase break speed, reduce incoming damage, and prevent incoming knockback to rush in on an enemy's bed defense.",
    freeKit = true,
    disableKitRenting = true,
    difficulty = BedwarsKitDifficulty.EASY,
    renderImage = images.kits.berserker.kit_berserker_render,
    kitClass = BedwarsClass.DESTROYER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.BERSERKER_RAGE
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            itemType = ItemType.WOOD_AXE,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        }
    }
}

local DEFENDER = BedwarsKit.DEFENDER
local t24 = {
    name = "Marcel"
}
local block = getItemMeta(ItemType.TESLA_TRAP).block

if block ~= nil then
    block = block.maxPlaced
end

if block == nil then
    block = 1
end

t24.description = "Use your Defense Scanner to place blocks in your team's Defense Schematic, upgrade defenses, and refund blocks around the bed. Can place down " .. tostring(block + 1) .. " Tesla Traps."
t24.difficulty = BedwarsKitDifficulty.EASY
t24.renderImage = images.kits.defender.kit_defender_render
t24.kitClass = BedwarsClass.DEFENDER
t24.freeKit = true
t24.disableKitRenting = true
t24.previewLobbyDisplayConfig = {
    poseAnimation = AnimationType.PAINT_SHOTGUN_IDLE
}
t24.kitItems = {
    {
        featuredInKitSelection = true,
        previewOnLobbyDisplayModel = true,
        itemType = ItemType.DEFENSE_SCANNER,
        innateItem = {
            amount = 1,
            firstSpawnOnly = true
        }
    }
}
t1[DEFENDER] = t24
t1[BedwarsKit.NAZAR] = {
    name = "Nazar",
    description = "Give up out-of-combat health regeneration to manipulate your life force and empower your attacks or heal. Gain life force by landing shots with life arrows and attacking.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.nazar.kit_nazar_render,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.CONSUME_LIFE_FORCE
        },
        {
            innate = true,
            abilityId = AbilityId.ENABLE_LIFE_FORCE_ATTACK
        },
        {
            abilityId = AbilityId.DISABLE_LIFE_FORCE_ATTACK
        }
    },
    bedCoinProduct = {
        bedCoinProductId = 33
    },
    gamepassId = Gamepass.NAZAR_KIT,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.LIFE_BOW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.LIFE_CROSSBOW
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.LIFE_HEADHUNTER
        }
    }
}
t1[BedwarsKit.SORCERER] = {
    name = "Death Adder",
    description = "Charge up explosive comets to rain destruction on your enemy's base. Collect alchemy crystals to unlock even stronger abilities!",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.sorcerer.kit_sorcerer_render,
    kitClass = BedwarsClass.DESTROYER,
    bedCoinProduct = {
        bedCoinProductId = 35
    },
    gamepassId = Gamepass.SORCERER_KIT,
    abilities = {
        {
            abilityId = AbilityId.SORCERER_EXPLOSION_TIER_1
        },
        {
            abilityId = AbilityId.SORCERER_EXPLOSION_TIER_2
        },
        {
            abilityId = AbilityId.SORCERER_EXPLOSION_TIER_3
        },
        {
            abilityId = AbilityId.SORCERER_EXPLOSION_TIER_4
        },
        {
            abilityId = AbilityId.SORCERER_EXPLOSION_TIER_5
        },
        {
            abilityId = AbilityId.SORCERER_PROJECTILE_CANCEL
        },
        {
            abilityId = AbilityId.SORCERER_PROJECTILE_FIRE
        }
    }
}
t1[BedwarsKit.REBELLION_LEADER] = {
    name = "Silas",
    description = "The leader of the citizens’ rebellion, who encourages and buffs his allies with healing and damage auras!",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.rebellion_leader.kit_rebellion_leader_render,
    kitClass = BedwarsClass.SUPPORT,
    bedCoinProduct = {
        bedCoinProductId = 36
    },
    gamepassId = Gamepass.SILAS_KIT,
    lore = SilasLoreStory,
    abilities = {
        {
            abilityId = AbilityId.REBELLION_AURA_SWAP
        },
        {
            abilityId = AbilityId.REBELLION_SHIELD
        }
    }
}
t1[BedwarsKit.SUMMONER] = {
    name = "Kaida",
    description = "Summon a powerful dragon's claw to swipe multiple enemies, or summon a dragon's head from a targeted rune to damage nearby enemies. Upgrade your claw and spell by damaging enemies with your summon spell.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.summoner.kit_summoner_render,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 37
    },
    gamepassId = Gamepass.SUMMONER_KIT,
    abilities = {
        {
            abilityId = AbilityId.SUMMONER_ACTIVATE_INDICATOR,
            rechargeTimeSeconds = SummonerKitBalance.SPELL_COOLDOWN
        },
        {
            abilityId = AbilityId.SUMMONER_FINISH_CHARGING
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SUMMONER_CLAW_1
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SUMMONER_CLAW_2
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SUMMONER_CLAW_3
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SUMMONER_CLAW_4
        }
    }
}
t1[BedwarsKit.SPIDER_QUEEN] = {
    name = "Arachne",
    description = "The Spider Queen uses web bridges to traverse the map and can summon spiderlings from her webs to attack enemies. Enemies are slowed if they run into her webs.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.SPIDER_QUEEN_ICON,
    kitClass = BedwarsClass.MOVEMENT,
    bedCoinProduct = {
        bedCoinProductId = 39
    },
    gamepassId = Gamepass.ARACHNE_KIT,
    abilities = {
        {
            abilityId = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM
        },
        {
            abilityId = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE
        },
        {
            abilityId = AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL
        },
        {
            abilityId = AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS
        }
    }
}
t1[BedwarsKit.SPIRIT_SUMMONER] = {
    name = "Uma",
    description = "Summon creatures from the spirit world to assist you in combat, healing, and resource collecting!",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.SPIRIT_SUMMONER_ICON,
    kitClass = BedwarsClass.RANGED,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.CHANGE_SPIRIT_AFFINITY
        },
        {
            innate = true,
            abilityId = AbilityId.SUMMON_ATTACK_SPIRIT
        },
        {
            innate = true,
            abilityId = AbilityId.SUMMON_HEAL_SPIRIT
        }
    },
    bedCoinProduct = {
        bedCoinProductId = 47
    },
    gamepassId = Gamepass.SPIRIT_CRITTER_KIT,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SPIRIT_STAFF,
            innateItem = {
                amount = 1
            }
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SUMMON_STONE,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            },
            loadoutinfo = {
                reoccuringTimeSeconds = SpiritSummonerBalance.PASSIVE_RECEIVE_TIME
            }
        }
    }
}
t1[BedwarsKit.SPIRIT_GARDENER] = {
    name = "Grove",
    description = "Purchase seeds and grow them into flowers that buff allies and enhance generator production. Keep your flowers alive by providing them with spirit energy gathered around the map to prevent them from withering.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.SPIRIT_GARDENER_RENDER,
    kitClass = BedwarsClass.ECONOMY,
    bedCoinProduct = {
        bedCoinProductId = 45
    },
    gamepassId = Gamepass.GROVE_KIT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.SPIRIT_GARDENER_WATER
        },
        {
            abilityId = AbilityId.SPIRIT_GARDENER_WATER_CANCEL
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SOULVINE_SEED,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.TEARBLOOM_SEED,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            }
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.CRYSTALHEART_SEED
        }
    }
}
t1[BedwarsKit.GLACIAL_SKATER] = {
    name = "Krystal",
    description = "Keep moving (especially on frozen blocks!) to increase your momentum and movement speed. At high momentum, trigger jumps to dodge.",
    limitedTime = true,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.GLACIAL_SKATER_ICON,
    kitClass = BedwarsClass.MOVEMENT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.SKATING_JUMP
        },
        {
            innate = true,
            abilityId = AbilityId.SKATING_FREEZE
        }
    }
}
t1[BedwarsKit.VOID_HUNTER] = {
    name = "Skoll",
    description = "Summon your void wolf companion Fenrir to mark an enemy. Deal extra damage to your marked target, gain a speed boost when following their trail, and see them through walls. You can detonate the mark to end the effect and deal damage. Ability cooldown reduces if Fenrir misses, and resets instantly if you kill your marked target.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.VOID_HUNTER_KIT_RENDER,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.VOID_HUNTER_MARK
        },
        {
            innate = false,
            abilityId = AbilityId.VOID_HUNTER_DETONATE
        }
    },
    gamepassId = Gamepass.SKOLL_KIT,
    bedCoinProduct = {
        bedCoinProductId = 48
    }
}
t1[BedwarsKit.VOID_WALKER] = {
    name = "Trixie",
    description = "Warp through spirit and void to teleport around and confuse your enemies in combat. Every time you use Rift Warp you gain Rift Madness which allows melee attacks to reduce Rift Warp's cooldown. You can also use Rift Rewind to teleport back to your last warp point.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.VOID_WALKER_RENDER,
    kitClass = BedwarsClass.FIGHTER,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.VOID_WALKER_WARP
        },
        {
            innate = false,
            abilityId = AbilityId.VOID_WALKER_REWIND
        }
    },
    gamepassId = Gamepass.TRIXIE_KIT,
    bedCoinProduct = {
        bedCoinProductId = 49
    },
    lore = TrixieLoreStory
}
t1[BedwarsKit.CACTUS] = {
    name = "Martin",
    description = "Absorb life essence from nearby enemies and convert it to max hp! Attack is slower but passively reflects damage for melee hits to the enemy",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.cactus.kit_cactus_render,
    kitClass = BedwarsClass.TANK,
    bedCoinProduct = {
        bedCoinProductId = 55
    },
    devProductId = DevProduct.CACTUS_KIT,
    abilities = {
        {
            innate = false,
            abilityId = AbilityId.CACTUS_FIRE
        }
    }
}
t1[BedwarsKit.AIRBENDER] = {
    name = "Ramil",
    description = "Create sandstorms to control the battlefield, move enemies, and protect allies.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.AIRBENDER_KIT_RENDER,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 53
    },
    devProductId = DevProduct.SANDBENDER_KIT,
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.AIRBENDER_TORNADO
        },
        {
            innate = true,
            abilityId = AbilityId.AIRBENDER_MOVING_TORNADO
        }
    }
}
t1[BedwarsKit.SCARAB] = {
    name = "Abaddon",
    description = "Places Scarab Hives that periodically spawns scarabs to seek out and attack nearby enemies and beds.",
    basePriceRobux = 399,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = images.kits.scarab.kit_scarab_render,
    kitClass = BedwarsClass.FIGHTER,
    devProductId = DevProduct.ABADDON_KIT,
    bedCoinProduct = {
        bedCoinProductId = 56
    },
    abilities = {
        {
            abilityId = AbilityId.PLACE_SCARAB_HIVE
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.SCARAB_SPAWNER,
            innateItem = {
                amount = 1,
                firstSpawnOnly = true
            },
            loadoutinfo = {
                reoccuringTimeSeconds = ScarabBalance.cooldown
            }
        }
    }
}
t1[BedwarsKit.GUN_BLADE] = {
    name = "Zarrah",
    description = "Wields a Cutlass and Blunderbuss. Ability fires the Blunderbuss, damaging and marking enemies ahead while knocking you back. Melee hits on marked foes reset cooldown, cause bleeding, and grant a speed boost.",
    basePriceRobux = 399,
    releaseTime = 1755900000,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = images.kits.gun_blade.kit_gun_blade_render,
    kitClass = BedwarsClass.FIGHTER,
    bedCoinProduct = {
        bedCoinProductId = 57
    },
    devProductId = DevProduct.ZARRAH_KIT,
    kitItems = {
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.WOOD_GUN_BLADE
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.STONE_GUN_BLADE
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.IRON_GUN_BLADE
        },
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.DIAMOND_GUN_BLADE
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.EMERALD_GUN_BLADE
        }
    },
    abilities = {
        {
            abilityId = AbilityId.HAND_GUN
        }
    },
    forgeGearSubstitutes = {
        [ItemType.WOOD_SWORD] = ItemType.WOOD_GUN_BLADE,
        [ItemType.STONE_SWORD] = ItemType.STONE_GUN_BLADE,
        [ItemType.IRON_SWORD] = ItemType.IRON_GUN_BLADE,
        [ItemType.DIAMOND_SWORD] = ItemType.DIAMOND_GUN_BLADE,
        [ItemType.EMERALD_SWORD] = ItemType.EMERALD_GUN_BLADE
    },
    previewLobbyDisplayConfig = {
        poseAnimation = AnimationType.GUN_BLADE_IDLE
    }
}
t1[BedwarsKit.SKELETON] = {
    name = "Marrow",
    description = "Defy death and hop around as a skull after taking mortal damage. Survive long enough in this form and you will revive! Use your ability to create poison clouds that damage and slow enemies (this ability also triggers while in skull form).",
    basePriceRobux = 399,
    releaseTime = 1761343200,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.SKELETON_KIT_RENDER,
    kitClass = BedwarsClass.MISC,
    devProductId = DevProduct.SKELETON_KIT,
    bedCoinProduct = {
        bedCoinProductId = 66
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.SKELETON_ABILITY
        }
    }
}
t1[BedwarsKit.ICE_MAGE] = {
    name = "Sophia",
    basePriceRobux = 599,
    description = "Use a Frost Staff to slow and freeze enemies!",
    limitedTime = true,
    releaseTime = 1766185200,
    devProductId = DevProduct.ICE_MAGE_KIT,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    renderImage = BedwarsImageId.ICE_MAGE_KIT_RENDER,
    kitClass = BedwarsClass.MISC,
    kitItems = {
        {
            featuredInKitSelection = true,
            previewOnLobbyDisplayModel = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.FROST_STAFF_1,
            innateItem = {
                amount = 1
            }
        },
        {
            removeWhenDeactivatingKit = true,
            itemType = ItemType.WIZARD_STICK,
            innateItem = {
                amount = 1,
                disableSword = true
            }
        },
        {
            itemType = ItemType.FROST_STAFF_2
        },
        {
            itemType = ItemType.FROST_STAFF_3
        }
    },
    featured = {
        text = "RETURNING"
    }
}
t1[BedwarsKit.SOUL_BROKER] = {
    name = "Zola",
    description = "Connect enemies with soul links! Damage dealt to linked enemies incurs bonus damage to any other linked enemies. Allies can also be linked, allowing you to take damage in their place.",
    basePriceRobux = 479,
    releaseTime = 1776463200,
    renderImage = BedwarsImageId.ZOLA_KIT_RENDER,
    kitClass = BedwarsClass.SUPPORT,
    difficulty = BedwarsKitDifficulty.MEDIUM,
    devProductId = DevProduct.SOUL_BROKER_KIT,
    bedCoinProduct = {
        bedCoinProductId = 71
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.SOUL_LINK
        }
    }
}
t1[BedwarsKit.GARGOYLE] = {
    name = "Gregory",
    description = "Place gargoyle statues and take control of them.",
    forceSkin = true,
    disableKitRenting = true,
    basePriceRobux = 599,
    difficulty = BedwarsKitDifficulty.HARD,
    renderImage = BedwarsImageId.GARGOYLE,
    kitClass = BedwarsClass.FIGHTER,
    devProductId = DevProduct.GARGOYLE_KIT,
    bedCoinProduct = {
        bedCoinProductId = 84
    },
    abilities = {
        {
            innate = true,
            abilityId = AbilityId.GARGOYLE_SWAP_TARGET
        },
        {
            abilityId = AbilityId.GARGOYLE_RETURN
        }
    },
    kitItems = {
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.GARGOYLE_STATUE_BREAKER
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.GARGOYLE_STATUE_FIGHTER
        },
        {
            featuredInKitSelection = true,
            removeWhenDeactivatingKit = true,
            itemType = ItemType.GARGOYLE_STATUE_SWIFT
        }
    }
}

local function getBedwarsKitMeta(p1) -- line: 2737
    -- upvalues: t1 (copy)
    return t1[p1]
end

local v3 = v1.values(BattlePass)

local function v4(p2, p3) -- line: 2741
    -- upvalues: v1 (copy), t1 (copy)
    local v5 = v1.entries(t1)
    local t25 = {}
    local n1 = 0

    for v6, v7 in v5 do
        local _ = v6 - 1
        local v8 = v7[1]
        local v9 = v7[2]

        if not v9.battlepassSeason or v9.battlepassSeason ~= p3 then
            v8 = nil
        end

        if v8 ~= nil then
            n1 += 1
            t25[n1] = v8
        end
    end

    p2[p3] = t25

    return p2
end

local v10 = {}

for i = 1, #v3 do
    v10 = v4(v10, v3[i], i - 1, v3)
end

return {
    getBedwarsKitMeta = getBedwarsKitMeta,
    BedwarsKitMeta = t1,
    BedwarsBPKits = v10
}
