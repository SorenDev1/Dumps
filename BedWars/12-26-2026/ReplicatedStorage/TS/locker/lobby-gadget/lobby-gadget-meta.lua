-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local PetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-type").PetType
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType

return {
    LobbyGadgetMeta = {
        [LobbyGadgetType.NONE] = {
            name = "None"
        },
        [LobbyGadgetType.HANG_GLIDER] = {
            name = "Hang Glider",
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.HANG_GLIDER
                }
            },
            preview = {
                hidden = true
            }
        },
        [LobbyGadgetType.RAGEBLADE] = {
            name = "Rageblade",
            unlockedInBattlePass = true,
            items = {
                {
                    itemType = ItemType.RAGEBLADE
                }
            },
            battlepassSeason = BattlePass.season3
        },
        [LobbyGadgetType.SNOW_BALL] = {
            name = "Snow Ball",
            unlockedInBattlePass = true,
            items = {
                {
                    amount = 3,
                    refillable = true,
                    itemType = ItemType.SNOWBALL
                }
            },
            battlepassSeason = BattlePass.season3
        },
        [LobbyGadgetType.JUMP_BOOTS] = {
            name = "Jump Boots",
            unlockedInBattlePass = true,
            items = {
                {
                    itemType = ItemType.JUMP_BOOTS
                }
            },
            battlepassSeason = BattlePass.season3
        },
        [LobbyGadgetType.SPEED_BOOTS] = {
            name = "Speed Boots",
            unlockedInBattlePass = true,
            items = {
                {
                    itemType = ItemType.SPEED_BOOTS
                }
            },
            battlepassSeason = BattlePass.season3
        },
        [LobbyGadgetType.JADE_HAMMER] = {
            name = "Jade Hammer",
            unlockedInBattlePass = true,
            items = {
                {
                    itemType = ItemType.JADE_HAMMER
                }
            },
            battlepassSeason = BattlePass.season4
        },
        [LobbyGadgetType.FREIYA_ICE_SWORD] = {
            name = "Freiya Ice Sword",
            unlockedInBattlePass = true,
            items = {
                {
                    itemType = ItemType.ICE_SWORD
                }
            },
            battlepassSeason = BattlePass.season4
        },
        [LobbyGadgetType.RAVEN] = {
            name = "Raven",
            unlockedInBattlePass = true,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.RAVEN
                }
            },
            battlepassSeason = BattlePass.season4
        },
        [LobbyGadgetType.INFERNAL_SABER] = {
            name = "Infernal Saber",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.INFERNAL_SABER
                }
            }
        },
        [LobbyGadgetType.LIGHT_SWORD] = {
            name = "Light Sword",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.HEAVENLY_SWORD
                }
            }
        },
        [LobbyGadgetType.GRAPPLING_HOOK] = {
            name = "Grappling Hook",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.GRAPPLING_HOOK
                }
            }
        },
        [LobbyGadgetType.VOID_SWORD] = {
            name = "Void Sword",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.VOID_SWORD
                }
            }
        },
        [LobbyGadgetType.SCYTHE] = {
            name = "Scythe",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.SCYTHE
                }
            }
        },
        [LobbyGadgetType.BLUNDERBUSS] = {
            name = "Blunderbuss",
            image = images.locker.lobby_gadgets.blunderbuss.blunderbuss_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.BLUNDERBUSS
                }
            }
        },
        [LobbyGadgetType.CUTLASS_GHOST] = {
            name = "Ghost Cutlass",
            image = images.locker.lobby_gadgets.cutlass_ghost.cutlass_ghost_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.CUTLASS_GHOST
                }
            }
        },
        [LobbyGadgetType.TOY_HAMMER] = {
            name = "Toy Hammer",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.TOY_HAMMER
                }
            }
        },
        [LobbyGadgetType.TWIRL_BLADE] = {
            name = "Twirl Blade",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.TWIRLBLADE
                }
            }
        },
        [LobbyGadgetType.GRENADE_LAUNCHER] = {
            name = "Grenade Launcher",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.GRENADE_LAUNCHER
                },
                {
                    amount = 5,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.STUN_GRENADE
                }
            },
            preview = {
                featuredItem = ItemType.GRENADE_LAUNCHER,
                idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
            }
        },
        [LobbyGadgetType.ROCKET_BELT] = {
            name = "Rocket Belt",
            items = {
                {
                    amount = 1,
                    itemType = ItemType.ROCKET_BELT
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.NECROMANCER_STAFF] = {
            name = "Necromancer Staff",
            image = images.locker.lobby_gadgets.necromancer_staff.necromancer_staff_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.NECROMANCER_STAFF
                }
            }
        },
        [LobbyGadgetType.FROSTY_HAMMER] = {
            name = "Frosty Hammer",
            image = images.locker.lobby_gadgets.frosty_hammer.frosty_hammer_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.FROSTY_HAMMER
                }
            }
        },
        [LobbyGadgetType.DODO_BIRD] = {
            name = "Dodo Bird",
            image = images.locker.lobby_gadgets.dodo_bird.dodo_bird_lobby_gadget_image,
            mount = MountType.DODO_BIRD
        },
        [LobbyGadgetType.TURKEY_MOUNT] = {
            name = "Big Turkey",
            image = images.locker.lobby_gadgets.turkey.turkey_mount_lobby_gadget_image,
            mount = MountType.TURKEY
        },
        [LobbyGadgetType.LASER_SWORD] = {
            name = "Laser Sword",
            image = images.locker.lobby_gadgets.laser_sword.laser_sword_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LASER_SWORD
                }
            }
        },
        [LobbyGadgetType.VOID_AXE] = {
            name = "Void Axe",
            image = images.locker.lobby_gadgets.void_axe.void_axe_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.VOID_AXE
                }
            }
        },
        [LobbyGadgetType.GLITCH_GUITAR] = {
            name = "Glitch Guitar",
            image = images.locker.lobby_gadgets.glitch_guitar.glitch_guitar_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.GLITCH_GUITAR
                }
            }
        },
        [LobbyGadgetType.TENNIS_RACKET] = {
            name = "Tennis Racket",
            image = images.locker.lobby_gadgets.tennis_racket.tennis_racket_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.TENNIS_RACKET
                },
                {
                    amount = 4,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.TENNIS_BALL
                }
            },
            preview = {
                hidden = true
            }
        },
        [LobbyGadgetType.DINO_MOUNT] = {
            name = "Dino Mount",
            image = images.locker.lobby_gadgets.dino.dino_lobby_gadget_image,
            mount = MountType.DINO
        },
        [LobbyGadgetType.MYTHIC_GAUNTLETS] = {
            name = getItemMeta(ItemType.MYTHIC_GAUNTLETS).displayName,
            image = images.locker.lobby_gadgets.mythic_gauntlets.mythic_gauntlets_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_GAUNTLETS
                }
            }
        },
        [LobbyGadgetType.FLYING_BACKPACK] = {
            name = getItemMeta(ItemType.FLYING_BACKPACK).displayName,
            image = images.locker.lobby_gadgets.flying_backpack.flying_backpack_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.FLYING_BACKPACK
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.MYTHIC_DAGGER] = {
            name = getItemMeta(ItemType.MYTHIC_DAGGER).displayName,
            image = images.locker.lobby_gadgets.mythic_dagger.mythic_dagger_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_DAGGER
                }
            }
        },
        [LobbyGadgetType.IMPULSE_GUN] = {
            name = "Impulse Gun",
            image = images.locker.lobby_gadgets.impulse_gun.impulse_gun_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.IMPULSE_GUN
                }
            }
        },
        [LobbyGadgetType.RAINBOW_STAFF] = {
            name = getItemMeta(ItemType.RAINBOW_STAFF).displayName,
            image = images.locker.lobby_gadgets.rainbow_staff.rainbow_staff_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.RAINBOW_STAFF
                }
            }
        },
        [LobbyGadgetType.MYTHIC_GREAT_HAMMER] = {
            name = "Paragon",
            image = images.locker.lobby_gadgets.mythic_great_hammer.mythic_great_hammer_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_GREAT_HAMMER
                }
            }
        },
        [LobbyGadgetType.LEATHER_HELMET] = {
            name = "Leather Helmet",
            image = images.locker.lobby_gadgets.leather_helmet.leather_helmet_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LEATHER_HELMET
                }
            }
        },
        [LobbyGadgetType.BARBARIAN_HELMET] = {
            name = "Barbarian Helmet",
            image = getItemMeta(ItemType.BARBARIAN_HELMET).image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.BARBARIAN_HELMET
                }
            }
        },
        [LobbyGadgetType.HEADHUNTER] = {
            name = "Headhunter",
            image = images.locker.lobby_gadgets.headhunter.headhunter_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.HEADHUNTER
                },
                {
                    amount = 4,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.ARROW
                }
            },
            preview = {
                featuredItem = ItemType.HEADHUNTER
            }
        },
        [LobbyGadgetType.CAN_OF_BEANS] = {
            name = "Can of Beans",
            image = images.locker.lobby_gadgets.can_of_beans.can_of_beans_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.CAN_OF_BEANS
                }
            }
        },
        [LobbyGadgetType.FLYING_BROOM] = {
            name = "Flying Broom",
            image = images.locker.lobby_gadgets.flying_broom.flying_broom_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.FLYING_BROOM_DEPLOY
                }
            },
            vehicle = VehicleType.FLYING_BROOM,
            preview = {
                customAngle = CFrame.Angles(-0.2617993877991494, -0.2617993877991494, 0)
            }
        },
        [LobbyGadgetType.HUNTERS_ECHO] = {
            name = "Hunter's Echo",
            image = images.locker.lobby_gadgets.hunters_echo.hunters_echo_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    refillCooldown = 10,
                    itemType = ItemType.HUNTERS_ECHO
                }
            }
        },
        [LobbyGadgetType.FIREWORK_ROCKET_LAUNCHER] = {
            name = "Firework Rocket Launcher",
            image = images.locker.lobby_gadgets.firework_rocket_launcher.firework_rocket_launcher_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.FIREWORK_ROCKET_LAUNCHER
                },
                {
                    amount = 2,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.FIREWORK_ROCKET_MISSILE
                }
            },
            preview = {
                featuredItem = ItemType.FIREWORK_ROCKET_LAUNCHER,
                idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
            }
        },
        [LobbyGadgetType.SNOWBALL_LAUNCHER] = {
            name = "Snowball Launcher",
            image = images.locker.lobby_gadgets.snowball_launcher.snowball_launcher_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.SNOWBALL_LAUNCHER
                },
                {
                    amount = 4,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.SNOWBALL
                }
            },
            preview = {
                featuredItem = ItemType.SNOWBALL_LAUNCHER
            }
        },
        [LobbyGadgetType.ELK_MOUNT] = {
            name = "Elk Mount",
            image = images.locker.lobby_gadgets.elk_mount.elk_mount_image,
            mount = MountType.ELK
        },
        [LobbyGadgetType.SPIRIT_ASSASSIN_DAGGER] = {
            name = "Spirit Dagger",
            image = images.locker.lobby_gadgets.spirit_assassin_dagger.spirit_assassin_dagger_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.SPIRIT_DAGGER
                }
            }
        },
        [LobbyGadgetType.MENDING_CANOPY_STAFF_TIER_3] = {
            name = "Nyoka Staff",
            image = images.locker.lobby_gadgets.mending_canopy_staff_tier_3.mending_canopy_staff_tier_3_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.MENDING_CANOPY_STAFF_TIER_3
                }
            }
        },
        [LobbyGadgetType.FALCONER_BOW] = {
            name = "Bekzat Bow",
            image = images.locker.lobby_gadgets.falconer_bow.falconer_bow_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.FALCONER_BOW
                },
                {
                    amount = 4,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.ARROW
                }
            },
            preview = {
                featuredItem = ItemType.FALCONER_BOW
            }
        },
        [LobbyGadgetType.DIAMOND_CHAKRAM] = {
            name = "Diamond Chakram",
            image = images.locker.lobby_gadgets.diamond_chakram.diamond_chakram_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.NINJA_CHAKRAM_3
                }
            }
        },
        [LobbyGadgetType.ARES_SPEAR] = {
            name = "Ares Spear",
            image = images.locker.lobby_gadgets.ares_spear.ares_spear_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    refillCooldown = 3,
                    itemType = ItemType.SPEAR
                }
            }
        },
        [LobbyGadgetType.NOCTURNE] = {
            name = "Nocturne",
            image = images.locker.lobby_gadgets.nocturne.nocturne_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.MYTHIC_SCYTHE
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 3.7524578917878086, 0)
            }
        },
        [LobbyGadgetType.ANGEL_WINGS] = {
            name = "Angel Wings",
            image = images.locker.lobby_gadgets.angel_wings.angel_wings_lobby_gadget_icon,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.ANGEL_WINGS
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 3.141592653589793, 0)
            }
        },
        [LobbyGadgetType.PARTY_HAT_LAUNCHER] = {
            name = "Party Hat Launcher",
            image = images.locker.lobby_gadgets.party_hat_launcher.party_hat_launcher_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.PARTY_HAT_LAUNCHER
                },
                {
                    amount = 2,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.PARTY_HAT_MISSILE
                }
            },
            preview = {
                featuredItem = ItemType.PARTY_HAT_LAUNCHER,
                idleAnimation = AnimationType.ROCKET_LAUNCHER_IDLE
            }
        },
        [LobbyGadgetType.ANNIVERSARY_BALLOONS] = {
            name = "Anniversary Balloons",
            image = BedwarsImageId.ANNIVERSARY_BALLOON_LOBBY_GADGET,
            items = {
                {
                    amount = 3,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.ANNIVERSARY_BALLOON
                }
            },
            preview = {
                hideItemInHand = true
            }
        },
        [LobbyGadgetType.BEACHBALL] = {
            name = "Beachball",
            image = images.locker.lobby_gadgets.beachball.beachball_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.BEACHBALL
                }
            }
        },
        [LobbyGadgetType.WATER_GUN] = {
            name = "Water Gun",
            image = images.locker.lobby_gadgets.aqua_gun.aqua_gun_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.WATER_GUN
                }
            }
        },
        [LobbyGadgetType.GRIM_REAPER_SCYTHE] = {
            name = "Grim Reaper Scythe",
            image = images.locker.lobby_gadgets.grim_reaper_scythe.grim_reaper_scythe_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.REAPER_SCYTHE
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 3.7524578917878086, 0)
            }
        },
        [LobbyGadgetType.JELLYFISH_MOUNT] = {
            name = "Jellyfish Mount",
            image = images.locker.lobby_gadgets.jellyfish_mount.jellyfish_mount_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.JELLYFISH_MOUNT_DEPLOY
                }
            },
            vehicle = VehicleType.JELLYFISH_MOUNT,
            preview = {
                customAngle = CFrame.Angles(0, -0.7853981633974483, 0)
            }
        },
        [LobbyGadgetType.SUMMER_2024_CRAB] = {
            name = "Summer 2024 Crab",
            image = images.locker.lobby_gadgets.summer_2024_crab.summer_2024_crab_image,
            pet = PetType.CRAB
        },
        [LobbyGadgetType.SUMMER_2024_TURTLE] = {
            name = "Summer 2024 Turtle",
            image = images.locker.lobby_gadgets.summer_2024_turtle.summer_2024_turtle_image,
            pet = PetType.TURTLE
        },
        [LobbyGadgetType.HOT_AIR_BALLOON] = {
            name = "Hot Air Balloon",
            image = images.locker.lobby_gadgets.hot_air_balloon.hot_air_balloon_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.HOT_AIR_BALLOON_DEPLOY
                }
            },
            vehicle = VehicleType.HOT_AIR_BALLOON,
            preview = {
                customAngle = CFrame.Angles(0, -0.7853981633974483, 0)
            }
        },
        [LobbyGadgetType.LASSO] = {
            name = "Lasso",
            image = images.locker.lobby_gadgets.lasso.lasso_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LASSO
                }
            }
        },
        [LobbyGadgetType.CLOAK] = {
            name = "Cloak",
            image = images.locker.lobby_gadgets.cloak.cloak_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.CLOAK
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.INVISIBILITY_POTION] = {
            name = "Invisibility Potion",
            image = images.locker.lobby_gadgets.invisibility_potion.invisibility_potion_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.INVISIBILITY_POTION
                }
            }
        },
        [LobbyGadgetType.SKY_SCYTHE] = {
            name = "Sky Scythe",
            image = images.locker.lobby_gadgets.sky_scythe.sky_scythe_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    refillCooldown = 8,
                    itemType = ItemType.SKY_SCYTHE
                }
            }
        },
        [LobbyGadgetType.HALLOWEEN_2024_SPIDER] = {
            name = "Halloween 2024 Spider",
            image = images.locker.lobby_gadgets.halloween_2024_spider.halloween_2024_spider_image,
            pet = PetType.DEFAULT_SPIDER
        },
        [LobbyGadgetType.SLEIGH] = {
            name = "Sleigh",
            image = images.locker.lobby_gadgets.sleigh.sleigh_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.SLEIGH_DEPLOY
                }
            },
            vehicle = VehicleType.SLEIGH,
            preview = {
                customAngle = CFrame.Angles(0, -0.7853981633974483, 0)
            }
        },
        [LobbyGadgetType.CHRISTMAS_TREE] = {
            name = "Christmas Tree",
            image = images.locker.lobby_gadgets.christmas_tree.christmas_tree_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.CHRISTMAS_TREE_DEPLOY
                }
            },
            preview = {
                hidden = true
            }
        },
        [LobbyGadgetType.BANANARANG] = {
            name = "Bananarang",
            image = images.locker.lobby_gadgets.bananarang.bananarang_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.BANANARANG
                }
            }
        },
        [LobbyGadgetType.KAIDA_CLAW] = {
            name = "Kaida's Claw",
            image = images.locker.lobby_gadgets.kaida_claw.kaida_claw_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.SUMMONER_CLAW_4
                }
            },
            preview = {
                hidden = true
            }
        },
        [LobbyGadgetType.POGO_STICK] = {
            name = "Pogo Stick",
            image = images.locker.lobby_gadgets.lobby_pogo_stick.lobby_pogo_stick_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.POGO_STICK
                }
            }
        },
        [LobbyGadgetType.VIP_HOVER_BOARD] = {
            name = "Hoverboard Pro Max",
            image = images.locker.lobby_gadgets.vip_hover_board.vip_hover_board_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LOBBY_VIP_HOVERBOARD
                }
            },
            preview = {
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.SHRINK_POTION] = {
            name = "Shrink Potion",
            image = images.locker.lobby_gadgets.lobby_shrink_potion.lobby_shrink_potion_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.SHRINK_POTION
                }
            }
        },
        [LobbyGadgetType.SPRING_PUNCH] = {
            name = "Spring Punch",
            image = images.locker.lobby_gadgets.lobby_spring_punch.lobby_spring_punch_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LOBBY_SPRING_PUNCH
                }
            }
        },
        [LobbyGadgetType.LNY_2025_GOLDEN_SNAKE] = {
            name = "LNY 2025 Golden Snake",
            image = images.locker.lobby_gadgets.lny_2025_golden_snake.lny_2025_golden_snake_lobby_gadget_image,
            pet = PetType.GOLDEN_SNAKE
        },
        [LobbyGadgetType.EMERALD_DAO] = {
            name = "Emerald Dao",
            image = images.locker.lobby_gadgets.emerald_dao.emerald_dao_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.EMERALD_DAO
                }
            }
        },
        [LobbyGadgetType.EGYPTIAN_CAT] = {
            name = "Egyptian Cat",
            image = images.locker.lobby_gadgets.egyptian_cat.egyptian_cat_image,
            pet = PetType.EGYPTIAN_CAT
        },
        [LobbyGadgetType.FLYING_CARPET] = {
            name = "Flying Carpet",
            image = images.locker.lobby_gadgets.flying_carpet.flying_carpet_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.FLYING_CARPET_DEPLOY
                }
            },
            vehicle = VehicleType.FLYING_CARPET,
            preview = {
                customAngle = CFrame.Angles(-0.2617993877991494, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.DIAMOND_GUN_BLADE] = {
            name = "Diamond Cutlass and Blunderbuss",
            image = images.locker.lobby_gadgets.diamond_gun_blade.diamond_gun_blade_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.DIAMOND_GUN_BLADE
                }
            }
        },
        [LobbyGadgetType.PILLOW] = {
            name = "Pillow",
            image = images.locker.lobby_gadgets.pillow.pillow_lobby_gadget_image,
            items = {
                {
                    itemType = ItemType.PILLOW
                }
            }
        },
        [LobbyGadgetType.AERY_CROWN] = {
            name = "Aery Crown",
            image = images.locker.lobby_gadgets.aery_crown.aery_crown_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.AERY_CROWN
                }
            }
        },
        [LobbyGadgetType.ADETUNDE_CROWN] = {
            name = "Adetunde Crown",
            image = images.locker.lobby_gadgets.adetunde_crown.adetunde_crown_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.ADETUNDE_CROWN
                }
            }
        },
        [LobbyGadgetType.ELEKTRA_CROWN] = {
            name = "Elektra Crown",
            image = images.locker.lobby_gadgets.elektra_crown.elektra_crown_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.ELEKTRA_CROWN
                }
            }
        },
        [LobbyGadgetType.JELLYFISH] = {
            name = "Jellyfish",
            image = images.locker.lobby_gadgets.kill_feed.kill_feed_lobby_gadget_image,
            pet = PetType.JELLYFISH
        },
        [LobbyGadgetType.OWL] = {
            name = "Spirit Owl",
            image = BedwarsImageId.OWL_LOBBY_GADGET_PET_RENDER,
            pet = PetType.OWL
        },
        [LobbyGadgetType.CHAMELEON] = {
            name = "Chameleon Mount",
            image = images.locker.lobby_gadgets.chameleon.chameleon_lobby_gadget_image,
            mount = MountType.CHAMELEON
        },
        [LobbyGadgetType.DRAGON] = {
            name = "Dragon",
            image = images.locker.lobby_gadgets.dragon.dragon_image,
            pet = PetType.DRAGON
        },
        [LobbyGadgetType.BABY_PENGUIN] = {
            name = "Baby Penguin",
            image = images.locker.lobby_gadgets.baby_penguin.baby_penguin_lobby_gadget_image,
            pet = PetType.BABY_PENGUIN
        },
        [LobbyGadgetType.PIRATE_CAPTAIN_PENGUIN] = {
            name = "Pirate Captain Penguin",
            image = images.locker.lobby_gadgets.pirate_captain_penguin.pirate_captain_penguin_lobby_gadget_image,
            pet = PetType.PIRATE_CAPTAIN_PENGUIN
        },
        [LobbyGadgetType.KING_PENGUIN] = {
            name = "King Penguin",
            image = images.locker.lobby_gadgets.king_penguin.king_penguin_lobby_gadget_image,
            pet = PetType.KING_PENGUIN
        },
        [LobbyGadgetType.BRB_SIGN] = {
            name = "Brb",
            image = images.locker.lobby_gadgets.brb_sign.brb_sign_lobby_gadget_image,
            items = {
                {
                    itemType = ItemType.BRB_SIGN
                }
            },
            preview = {
                idleAnimation = AnimationType.HOLDING_SIGN
            }
        },
        [LobbyGadgetType.METEOR_CALLER_STAFF] = {
            name = "Meteor Caller",
            image = images.locker.lobby_gadgets.meteor_caller_staff.meteor_caller_staff_lobby_gadget_image,
            items = {
                {
                    itemType = ItemType.METEOR_CALLER
                }
            }
        },
        [LobbyGadgetType.SNOWBOARD] = {
            name = "Snowboard",
            image = images.locker.lobby_gadgets.snowboard.snowboard_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LOBBY_SNOWBOARD
                }
            },
            preview = {
                hidden = true,
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.SNOWBOARD_SPECIAL] = {
            name = "Gift-Wrapped Snowboard",
            image = images.locker.lobby_gadgets.snowboard_special.snowboard_special_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.LOBBY_SNOWBOARD_SPECIAL
                }
            },
            preview = {
                hidden = true,
                customAngle = CFrame.Angles(0, 0.9599310885968813, 0)
            }
        },
        [LobbyGadgetType.ICE_MAGE_STAFF] = {
            name = "Freezing Staff",
            image = images.locker.lobby_gadgets.ice_mage_staff.ice_mage_staff_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.FROST_STAFF_3
                }
            },
            preview = {
                disableIdleAnimation = true
            }
        },
        [LobbyGadgetType.WEB_SHOOTER] = {
            name = "Web Launcher",
            image = images.locker.lobby_gadgets.web_shooter.web_shooter_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.BIG_WEB_LAUNCHER
                }
            },
            preview = {
                disableIdleAnimation = true
            }
        },
        [LobbyGadgetType.LOVE_CHAIR] = {
            name = "Love Chair",
            image = images.locker.lobby_gadgets.love_chair.love_chair_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    refillable = true,
                    itemType = ItemType.LOVE_CHAIR_DEPLOY
                }
            },
            preview = {
                hidden = true
            }
        },
        [LobbyGadgetType.VOID_KNIGHT_SWORD] = {
            name = "Noctium Blade",
            image = images.locker.lobby_gadgets.void_knight_sword.void_knight_sword_lobby_gadget_image,
            items = {
                {
                    amount = 1,
                    itemType = ItemType.NOCTIUM_BLADE_4
                }
            }
        },
        [LobbyGadgetType.VOID_KNIGHT_ARMOR] = {
            name = "Noctium Armor",
            image = images.locker.lobby_gadgets.void_knight.void_knight_lobby_gadget_image
        },
        [LobbyGadgetType.CHICKEN] = {
            name = "Chicken",
            image = images.locker.lobby_gadgets.chicken.chicken_lobby_gadget_image,
            pet = PetType.CHICKEN
        },
        [LobbyGadgetType.TURKEY] = {
            name = "Turkey",
            image = images.locker.lobby_gadgets.turkey.turkey_lobby_gadget_image,
            pet = PetType.TURKEY
        }
    }
}
