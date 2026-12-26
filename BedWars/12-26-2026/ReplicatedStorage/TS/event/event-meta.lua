-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey = v1.GlobalTeamEventKey, v1.GlobalTeamKey
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v2.EventCurrencyType, v2.EventType
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CheckInSystem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system").CheckInSystem
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local EggHuntEvent_2026_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "egg-hunt-2026-missions").EggHuntEvent_2026_Missions
local Halloween_2026_Special_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "halloween-2026-missions").Halloween_2026_Special_Missions
local LNY_2026_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "lny-2026-missions").LNY_2026_Missions
local Thanksgiving_2026_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "thanksgiving-2026-missions").Thanksgiving_2026_Missions
local XMAS_2025_Special_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "xmas-2025-missions").XMAS_2025_Special_Missions
local XMAS_2026_Special_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "events", "xmas-2026-missions").XMAS_2026_Special_Missions
local EventShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item").EventShopItem

return {
    EventMeta = {
        [EventType.FOUR_YEAR_ANNIVERSARY] = {
            name = "🎂 4 Year Anniversary 🎂",
            subtitle = "➡️ Free Rewards ⬅️",
            active = false,
            endDate = 1749852000,
            npcCollectionTag = "EventNPC",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "dodo_whisper"
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1747951200 or 1748037600,
            shops = {},
            missionGenerators = {},
            checkInSystem = CheckInSystem.FOUR_YEAR_ANNIVERSARY,
            lobbyButtonConfig = {
                icon = images.weapons.balloon_image,
                bannerImage = images.events.anniversary.anniversary_event_banner,
                backgroundGradient = ColorSequence.new(Color3.fromRGB(255, 232, 105), Color3.fromRGB(255, 59, 105))
            }
        },
        [EventType.EGG_HUNT_2025] = {
            name = "Egg Hunt Event 2025",
            active = false,
            endDate = 1746223200,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Collect eggs to earn rewards!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "uma_easter_bunny"
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1680386400 or 1744408800,
            shops = {},
            missionGenerators = {}
        },
        [EventType.LNY_2025] = {
            name = "🧧 LNY 2025 🧧",
            subtitle = "Event",
            active = false,
            navbarImage = "",
            startDate = 1737759600,
            endDate = 1739574000,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "",
            disableMissionsSort = true,
            lobbyButtonConfig = {
                bannerImage = images.events.lunar.lunar_hannah_render,
                backgroundGradient = ColorSequence.new(Color3.fromRGB(252, 222, 61), Color3.fromRGB(255, 18, 74))
            },
            npcConfig = {
                NpcName = "hannah_lunar_big"
            },
            currencies = { EventCurrencyType.LNY_2025_CURRENCY },
            shops = {
                {
                    name = "LNY 2025 Event Shop",
                    items = {
                        EventShopItem.LNY_25_EMOTE_2,
                        EventShopItem.LNY_25_EMOTE_3,
                        EventShopItem.LNY_25_EMOTE_4,
                        EventShopItem.LNY_25_EMOTE_5,
                        EventShopItem.LNY_25_EMOTE_6,
                        EventShopItem.LNY_25_ANIMATED_EMOTE_1,
                        EventShopItem.LNY_25_KIT_SKIN_1,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                        EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                        EventShopItem.LNY_LOBBY_GADGET_1,
                        EventShopItem.LNY_25_TITLE_1,
                        EventShopItem.LNY_25_TITLE_2,
                        EventShopItem.LNY_25_TITLE_3,
                        EventShopItem.LNY_25_TITLE_4
                    }
                }
            },
            missionGenerators = {},
            checkInSystem = CheckInSystem.LNY_2025
        },
        [EventType.XMAS_2024] = {
            name = "❄️ Holiday Event 2024 🎄",
            subtitle = "🎉 Minigame Mountain",
            active = false,
            startDate = 1734390000,
            endDate = 1736550000,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "",
            disableMissionsSort = true,
            lobbyButtonConfig = {
                icon = images.kits.adetunde.kit_adetunde_render,
                bannerImage = images.events.winter.winter_event_banner
            },
            npcConfig = {
                NpcName = "lassy_reindeer_wrangler_big"
            },
            navbarImage = images.events.winter.winter_event_banner,
            currencies = {},
            shops = {},
            missionGenerators = {},
            checkInSystem = CheckInSystem.XMAS_2024
        },
        [EventType.SUMMER_2024] = {
            name = "🏖️ Summer 2024 🏖️",
            active = false,
            startDate = 1719006640,
            endDate = 1720821040,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Chill out and enjoy the summer sun!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "shielder_surfer_big"
            },
            navbarImage = BedwarsImageId.SUMMER_FULL_ART,
            currencies = { EventCurrencyType.SUMMER_2024_CURRENCY },
            shops = {
                {
                    name = "Summer 2024 Event Shop",
                    items = {
                        EventShopItem.SUMMER_24_EMOTE_1,
                        EventShopItem.SUMMER_24_EMOTE_2,
                        EventShopItem.SUMMER_24_EMOTE_3,
                        EventShopItem.SUMMER_24_EMOTE_4,
                        EventShopItem.SUMMER_24_EMOTE_5,
                        EventShopItem.SUMMER_24_EMOTE_6,
                        EventShopItem.SUMMER_24_KIT_SKIN_1,
                        EventShopItem.SUMMER_24_KIT_SKIN_2,
                        EventShopItem.SUMMER_24_KIT_SKIN_3,
                        EventShopItem.SUMMER_24_ANIMATED_EMOTE_1,
                        EventShopItem.SUMMER_24_ANIMATED_EMOTE_2,
                        EventShopItem.SUMMER_24_KILL_EFFECT_1,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.KIT_RENTAL_TANK_7,
                        EventShopItem.KIT_RENTAL_DEFENDER_7,
                        EventShopItem.KIT_RENTAL_MOVEMENT_7,
                        EventShopItem.KIT_RENTAL_ECONOMY_7,
                        EventShopItem.KIT_RENTAL_DESTROYER_7,
                        EventShopItem.KIT_RENTAL_RANGED_7,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                        EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                        EventShopItem.SUMMER_24_TITLE_1,
                        EventShopItem.SUMMER_24_TITLE_2,
                        EventShopItem.SUMMER_24_TITLE_3
                    }
                }
            },
            missionGenerators = {
                {
                    id = "lastChance",
                    name = "Last Chance",
                    selectAmount = 1,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.SUMMER_2024_CURRENCY, nil, 5000)
                }
            },
            customPagesConfig = {
                setTeamPage = {
                    eventDescription = "Pick a side, play to collect shells, and contribute to your team's victory!",
                    globalTeamEventKey = GlobalTeamEventKey.SUMMER_2024,
                    eventContributionCurrency = BedwarsImageId.SHELL_COIN,
                    team1 = {
                        name = "TURTLE",
                        nameTagIcon = "🐢",
                        backgroundImage = BedwarsImageId.SUMMER_LEFT_BACKGROUND,
                        iconImage = BedwarsImageId.SUMMER_LEFT_TURTLE,
                        foregroundImage = BedwarsImageId.SUMMER_LEFT_FOREGROUND,
                        globalTeamKey = GlobalTeamKey.SUMMER_2024_TURTLE,
                        teamColor = Color3.fromRGB(150, 212, 31)
                    },
                    team2 = {
                        name = "CRAB",
                        nameTagIcon = "🦀",
                        backgroundImage = BedwarsImageId.SUMMER_RIGHT_BACKGROUND,
                        iconImage = BedwarsImageId.SUMMER_RIGHT_CRAB,
                        foregroundImage = BedwarsImageId.SUMMER_RIGHT_FOREGROUND,
                        globalTeamKey = GlobalTeamKey.SUMMER_2024_CRAB,
                        teamColor = Color3.fromRGB(255, 36, 29)
                    }
                }
            },
            globalTeamEventKey = GlobalTeamEventKey.SUMMER_2024
        },
        [EventType.THREE_YEAR_ANNIVERSARY] = {
            name = "🎉 3 Year Anniversary 🎉",
            active = false,
            startDate = 1716588000,
            endDate = 1718402400,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Celebrate the third anniversary of BedWars!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "wizard_anniversary_big"
            },
            navbarImage = images.events.anniversary.anniversary_event_banner,
            currencies = { EventCurrencyType.THREE_YEAR_COIN },
            shops = {
                {
                    name = "3 Year Anniversary Event Shop",
                    items = {
                        EventShopItem.THREE_YEAR_ANNIVERSARY_BALLOON_LOBBY_GADGET,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_PARTY_HAT_LOBBY_GADGET,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_KILL_EFFECT_1,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_TITLE_2,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_TITLE_3,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_CONGA_EMOTE,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BEKZAT,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BARBARIAN,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_LYLA,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_CAKE_FACE,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BAKER,
                        EventShopItem.THREE_YEAR_ANNIVERSARY_KIT_SKIN_1,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.KIT_RENTAL_TANK_7,
                        EventShopItem.KIT_RENTAL_DEFENDER_7,
                        EventShopItem.KIT_RENTAL_MOVEMENT_7,
                        EventShopItem.KIT_RENTAL_ECONOMY_7,
                        EventShopItem.KIT_RENTAL_DESTROYER_7,
                        EventShopItem.KIT_RENTAL_RANGED_7,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.BATTLE_PASS_3X,
                        EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                        EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 3,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.THREE_YEAR_COIN)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 2,
                    layoutOrder = 3,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.THREE_YEAR_COIN)
                },
                {
                    id = "lastChance",
                    name = "Last Chance",
                    selectAmount = 1,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.THREE_YEAR_COIN, nil, 10000)
                }
            }
        },
        [EventType.ROBLOX_CLASSIC_2024] = {
            name = "Roblox Classic Event 2024",
            active = false,
            endDate = 1716922800,
            npcCollectionTag = "",
            missionPageDesc = "",
            npcConfig = {},
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isStaging()) and 1716277166 or 1716476400,
            shops = {},
            missionGenerators = {},
            customPagesConfig = {
                infoPage = {
                    description = "The Penguins have gone rogue... They have made it clear we are no longer welcome in the Snow. \nFend off hoards of bed-destroying penguins in the new limited time mode: Penguin Survival. \n",
                    playButtonQueue = QueueType.SURVIVAL
                }
            },
            navbarImage = BedwarsImageId.CLASSIC_THUMBNAIL
        },
        [EventType.EGG_HUNT_2024] = {
            name = "Egg Hunt Event 2024",
            active = false,
            endDate = 1712354400,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Collect eggs to earn rewards!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "big_taliyah_easter"
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1680386400 or 1710435600,
            shops = {},
            missionGenerators = {}
        },
        [EventType.LNY_2024] = {
            name = "Lunar New Year Event 2024",
            active = false,
            endDate = 1708729200,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "big_archer_lunar_dragon"
            },
            currencies = { EventCurrencyType.RED_ENVELOPE_2024 },
            navbarImage = images.ui.common.navbar_image,
            startDate = RunService:IsStudio() and 1704236400 or 1706914800,
            shops = {
                {
                    name = "Event Shop",
                    items = {
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.KIT_RENTAL_TANK_7,
                        EventShopItem.KIT_RENTAL_DEFENDER_7,
                        EventShopItem.KIT_RENTAL_MOVEMENT_7,
                        EventShopItem.KIT_RENTAL_ECONOMY_7,
                        EventShopItem.KIT_RENTAL_DESTROYER_7,
                        EventShopItem.KIT_RENTAL_RANGED_7,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.LNY_24_EMOTE_1,
                        EventShopItem.LNY_24_EMOTE_2,
                        EventShopItem.LNY_24_EMOTE_3,
                        EventShopItem.LNY_24_EMOTE_4,
                        EventShopItem.LNY_24_EMOTE_5,
                        EventShopItem.LNY_24_TITLE_1,
                        EventShopItem.LNY_24_TITLE_2,
                        EventShopItem.LNY_24_TITLE_3,
                        EventShopItem.LNY_24_TITLE_4,
                        EventShopItem.LNY_24_TITLE_5,
                        EventShopItem.LNY_24_KITSKIN_1,
                        EventShopItem.LNY_24_KILL_EFFECT_1,
                        EventShopItem.LNY_24_ANIMATED_EMOTE_1
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 2,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.RED_ENVELOPE_2024, nil, 1000)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 3,
                    layoutOrder = 3,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.RED_ENVELOPE_2024)
                },
                {
                    id = "lastChance",
                    name = "Last Chance",
                    selectAmount = 1,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.RED_ENVELOPE_2024, nil, 10000)
                }
            }
        },
        [EventType.XMAS_2023] = {
            name = "Holiday Event 2023",
            active = false,
            startDate = 1702681200,
            endDate = 1704754800,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "big_melody_cozy",
                NpcAnimation = ProdAnimations[AnimationType.GUITAR_PLAY]
            },
            currencies = {
                EventCurrencyType.XMAS_TOKEN_2023,
                EventCurrencyType.XMAS_RED_TOKEN_2023
            },
            navbarImage = images.events.winter.winter_event_banner,
            shops = {
                {
                    name = "Holiday Event Shop",
                    items = {
                        EventShopItem.XMAS_23_TITLE_1,
                        EventShopItem.XMAS_23_TITLE_2,
                        EventShopItem.CHRISTMAS_TITLE_1,
                        EventShopItem.CHRISTMAS_TITLE_2,
                        EventShopItem.CHRISTMAS_TITLE_3,
                        EventShopItem.CHRISTMAS_TITLE_4,
                        EventShopItem.XMAS_23_EMOTE_1,
                        EventShopItem.XMAS_23_EMOTE_2,
                        EventShopItem.XMAS_23_EMOTE_3,
                        EventShopItem.XMAS_23_EMOTE_4,
                        EventShopItem.XMAS_23_EMOTE_5,
                        EventShopItem.XMAS_23_EMOTE_6,
                        EventShopItem.ELDRIC_CHRISTMAS_SPIRIT_KITSKIN,
                        EventShopItem.MILO_GRINCH_KITSKIN,
                        EventShopItem.MELODY_COZY_KITSKIN,
                        EventShopItem.SUMMON_SNOW_ANIMATED_EMOTE,
                        EventShopItem.PENGUIN_CRUSH_KILL_EFFECT,
                        EventShopItem.SNOWBALL_LAUNCHER_LOBBY_GADGET,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.KIT_RENTAL_TANK_7,
                        EventShopItem.KIT_RENTAL_DEFENDER_7,
                        EventShopItem.KIT_RENTAL_MOVEMENT_7,
                        EventShopItem.KIT_RENTAL_ECONOMY_7,
                        EventShopItem.KIT_RENTAL_DESTROYER_7,
                        EventShopItem.KIT_RENTAL_RANGED_7,
                        EventShopItem.BATTLE_PASS_2X
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 2,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.XMAS_TOKEN_2023, nil, 1000)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 3,
                    layoutOrder = 3,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.XMAS_TOKEN_2023)
                }
            }
        },
        [EventType.HALLOWEEN_2023] = {
            name = "Halloween Event 2023",
            active = false,
            startDate = 1697234400,
            endDate = 1699311600,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "dasher_voodoodoll_big"
            },
            currencies = { EventCurrencyType.CANDY_2023 },
            navbarImage = images.events.halloween.halloween_event_background,
            shops = {
                {
                    name = "Halloween Event Shop",
                    items = {
                        EventShopItem.HW_2023_TITLE_1,
                        EventShopItem.HW_2023_TITLE_2,
                        EventShopItem.HW_2023_TITLE_3,
                        EventShopItem.HW_2023_TITLE_4,
                        EventShopItem.HW_2023_EMOTE_1,
                        EventShopItem.HW_2023_EMOTE_2,
                        EventShopItem.HW_2023_EMOTE_3,
                        EventShopItem.HW_2023_EMOTE_4,
                        EventShopItem.HW_2023_EMOTE_5,
                        EventShopItem.HW_2023_EMOTE_6,
                        EventShopItem.SKELETON_KILL_EFFECT,
                        EventShopItem.SOULLEAVE_KILL_EFFECT,
                        EventShopItem.CORRUPTED_BARBARIAN_KITSKIN,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.BATTLE_PASS_2X
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 2,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.CANDY_2023)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 3,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.CANDY_2023)
                }
            }
        },
        [EventType.HALLOWEEN_2024] = {
            name = "Halloween Event 2024",
            active = false,
            startDate = 1729288800,
            endDate = 1731366000,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "wren_halloween_big"
            },
            currencies = { EventCurrencyType.CANDY_2024 },
            navbarImage = images.events.halloween.halloween_event_background,
            shops = {
                {
                    name = "Halloween Event Shop",
                    items = {
                        EventShopItem.HW_2024_TITLE_1,
                        EventShopItem.HW_2024_TITLE_2,
                        EventShopItem.HW_2024_TITLE_3,
                        EventShopItem.HW_2024_TITLE_4,
                        EventShopItem.HW_2024_TITLE_5,
                        EventShopItem.HW_2024_EMOTE_1,
                        EventShopItem.HW_2024_EMOTE_2,
                        EventShopItem.HW_2024_EMOTE_3,
                        EventShopItem.HW_2024_EMOTE_4,
                        EventShopItem.HW_2024_EMOTE_5,
                        EventShopItem.HW_2024_EMOTE_6,
                        EventShopItem.HW_2024_EMOTE_7,
                        EventShopItem.HW_2024_EMOTE_8,
                        EventShopItem.MUMMY_NAZAR_KITSKIN,
                        EventShopItem.GREAT_WOLF_SILAS_KITSKIN,
                        EventShopItem.HALLOWEEN_WREN_KITSKIN,
                        EventShopItem.WITCH_KAIDA,
                        EventShopItem.GHOSTIFY_BED_BREAK,
                        EventShopItem.SPIDER_QUEEN_SPIDER_PET,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.WEBBED_UP_KILL_EFFECT
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 2,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.CANDY_2024)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 3,
                    layoutOrder = 3,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.CANDY_2024)
                }
            }
        },
        [EventType.TWO_YEAR_ANNIVERSARY] = {
            name = "🎉 2 Year Anniversary 🎉",
            active = false,
            startDate = 1685138400,
            endDate = 1686348000,
            npcCollectionTag = "EventNPC",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "star_collector"
            },
            navbarImage = images.events.anniversary.anniversary_event_banner,
            currencies = { EventCurrencyType.TWO_YEAR_COIN },
            shops = {
                {
                    name = "2 Year Anniversary Event Shop",
                    items = {
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_LIMITED_7,
                        EventShopItem.KIT_RENTAL_FIGHTER_7,
                        EventShopItem.KIT_RENTAL_SUPPORT_7,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.BATTLE_PASS_3X,
                        EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                        EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                        EventShopItem.TWO_YEAR_EMOTE_1,
                        EventShopItem.TWO_YEAR_EMOTE_2,
                        EventShopItem.TWO_YEAR_EMOTE_3,
                        EventShopItem.TWO_YEAR_EMOTE_4,
                        EventShopItem.TWO_YEAR_EMOTE_5,
                        EventShopItem.TWO_YEAR_TITLE_1,
                        EventShopItem.TWO_YEAR_TITLE_2
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 3,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.TWO_YEAR_COIN)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 2,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.TWO_YEAR_COIN)
                }
            }
        },
        [EventType.EASTER_2023] = {
            name = "Easter Event 2023",
            active = false,
            endDate = 1682287200,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Collect eggs to earn rewards!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "desertMerchant"
            },
            currencies = {},
            startDate = RunService:IsStudio() and 1680386400 or 1680904800,
            shops = {},
            missionGenerators = {}
        },
        [EventType.XMAS_EVENT_2022] = {
            name = "Christmas Event 2022",
            active = false,
            startDate = 1671318000,
            endDate = 1673650800,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "desertMerchant"
            },
            currencies = { EventCurrencyType.XMAS_TOKEN },
            navbarImage = images.events.winter.winter_event_banner,
            shops = {
                {
                    name = "Christmas Event Shop",
                    items = {
                        EventShopItem.CHRISTMAS_CRYPT_SKIN,
                        EventShopItem.CHRISTMAS_EVELYNN_SKIN,
                        EventShopItem.CHRISTMAS_TITLE_1,
                        EventShopItem.CHRISTMAS_TITLE_2,
                        EventShopItem.CHRISTMAS_TITLE_3,
                        EventShopItem.CHRISTMAS_TITLE_4,
                        EventShopItem.CHRISTMAS_EMOTE,
                        EventShopItem.CHRISTMAS_EMOTE_2,
                        EventShopItem.CHRISTMAS_EMOTE_3,
                        EventShopItem.CHRISTMAS_EMOTE_4,
                        EventShopItem.CHRISTMAS_EMOTE_5,
                        EventShopItem.CHRISTMAS_EMOTE_6,
                        EventShopItem.CHRISTMAS_EMOTE_7,
                        EventShopItem.CHRISTMAS_EMOTE_8,
                        EventShopItem.CHRISTMAS_SNOW_KILL_EFFECT,
                        EventShopItem.FROSTY_HAMMER_LOBBY_GADGET
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 2,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = EventMissionsUtil.generateBaseDailyMissions(EventCurrencyType.XMAS_TOKEN)
                },
                {
                    id = "weekly",
                    name = "Weekly",
                    selectAmount = 3,
                    layoutOrder = 2,
                    resetTime = {
                        intervalSeconds = 604800
                    },
                    pool = EventMissionsUtil.generateBaseWeeklyMissions(EventCurrencyType.XMAS_TOKEN)
                }
            }
        },
        [EventType.HALLOWEEN_EVENT_2022] = {
            name = "Halloween Event 2022",
            active = false,
            startDate = 1666476000,
            endDate = 1667862000,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "desertMerchant"
            },
            currencies = { EventCurrencyType.CANDY },
            navbarImage = images.events.halloween.halloween_event_background,
            shops = {
                {
                    name = "Halloween Event Shop",
                    items = {
                        EventShopItem.HALLOWEEN_EMOTE,
                        EventShopItem.HALLOWEEN_EMOTE_2,
                        EventShopItem.HALLOWEEN_EMOTE_3,
                        EventShopItem.HALLOWEEN_EMOTE_4,
                        EventShopItem.HALLOWEEN_TITLE_1,
                        EventShopItem.HALLOWEEN_TITLE_2,
                        EventShopItem.HALLOWEEN_TITLE_3,
                        EventShopItem.HALLOWEEN_TITLE_4,
                        EventShopItem.HALLOWEEN_TITLE_5,
                        EventShopItem.HALLOWEEN_LOBBY_GADGET,
                        EventShopItem.HALLOWEEN_LASSY_MUMMY_SKIN,
                        EventShopItem.HALLOWEEN_VULCAN_CYBER_VAMPIRE_SKIN,
                        EventShopItem.HALLOWEEN_GRAVESTONE_KILL_EFFECT
                    }
                }
            },
            missionGenerators = {}
        },
        [EventType.PIRATE_EVENT_2022] = {
            name = "Pirate Event 2022",
            active = false,
            startDate = 1661616000,
            endDate = 1663365600,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "desertMerchant"
            },
            currencies = { EventCurrencyType.DOUBLOONS },
            shops = {
                {
                    name = "Pirate Event Shop",
                    items = {
                        EventShopItem.PIRATE_TITLE_1,
                        EventShopItem.PIRATE_TITLE_2,
                        EventShopItem.PIRATE_TITLE_3,
                        EventShopItem.PIRATE_TITLE_4,
                        EventShopItem.PIRATE_TITLE_5,
                        EventShopItem.PIRATE_TITLE_6,
                        EventShopItem.PIRATE_EMOTE_1,
                        EventShopItem.PIRATE_EMOTE_2,
                        EventShopItem.PIRATE_EMOTE_3,
                        EventShopItem.PIRATE_EMOTE_4,
                        EventShopItem.PIRATE_EMOTE_5,
                        EventShopItem.PIRATE_EMOTE_6,
                        EventShopItem.PIRATE_EMOTE_7,
                        EventShopItem.PIRATE_EMOTE_8,
                        EventShopItem.PIRATE_EMOTE_9,
                        EventShopItem.PIRATE_ANIMATED_EMOTE_1,
                        EventShopItem.PIRATE_ANIMATED_EMOTE_2,
                        EventShopItem.PIRATE_ANIMATED_EMOTE_3,
                        EventShopItem.PIRATE_GHOST_KILL_EFFECT,
                        EventShopItem.PIRATE_ATTACK_KILL_EFFECT,
                        EventShopItem.PIRATE_LOBBY_GADGET_1,
                        EventShopItem.PIRATE_DAVEY_GHOST_SKIN
                    }
                }
            },
            missionGenerators = {}
        },
        [EventType.SUMMER_2025] = {
            name = "🏖️ Summer 2025 🏖️",
            active = false,
            alwaysActiveInDevTesting = false,
            endDate = 1754647200,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Chill out and enjoy the summer sun!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "tidal_wren"
            },
            navbarImage = images.events.summer_2025.tidal_wren_event_banner,
            lobbyButtonConfig = {
                bannerImage = images.events.summer_2025.tidal_wren_event_banner,
                icon = images.kits.black_market_trader.skins.kit_skin_tidal_wren_render
            },
            currencies = { EventCurrencyType.SUMMER_2025_CURRENCY },
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1751061600 or 1751666400,
            checkInSystem = CheckInSystem.SUMMER_2025,
            shops = {
                {
                    name = "Summer 2025 Event Shop",
                    items = {
                        EventShopItem.SUMMER_25_EMOTE_1,
                        EventShopItem.SUMMER_25_EMOTE_2,
                        EventShopItem.SUMMER_25_EMOTE_3,
                        EventShopItem.SUMMER_25_EMOTE_4,
                        EventShopItem.SUMMER_25_EMOTE_5,
                        EventShopItem.SUMMER_25_EMOTE_6,
                        EventShopItem.SUMMER_25_KIT_SKIN_1,
                        EventShopItem.SUMMER_25_KIT_SKIN_2,
                        EventShopItem.SUMMER_25_KIT_SKIN_3,
                        EventShopItem.SUMMER_25_ANIMATED_EMOTE_1,
                        EventShopItem.SUMMER_25_ANIMATED_EMOTE_2,
                        EventShopItem.SUMMER_25_KILL_EFFECT_1,
                        EventShopItem.SUMMER_25_BED_BREAK_EFFECT_1,
                        EventShopItem.SUMMER_25_WATER_GUN_LOBBY_GADGET,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.DIAMOND_LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_NORMAL_3,
                        EventShopItem.BATTLE_PASS_2X,
                        EventShopItem.BATTLE_PASS_3X,
                        EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                        EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                        EventShopItem.SUMMER_25_TITLE_1,
                        EventShopItem.SUMMER_25_TITLE_2,
                        EventShopItem.SUMMER_25_TITLE_3
                    }
                }
            },
            customPagesConfig = {
                infoPage = {}
            },
            globalTeamEventKey = GlobalTeamEventKey.SUMMER_2025,
            missionGenerators = {}
        },
        [EventType.SKULL_DROP_1] = {
            name = "The Harvest",
            active = false,
            startDate = 1758931200,
            endDate = 1759183200,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "grim_reaper"
            },
            currencies = { EventCurrencyType.SKULLS },
            navbarImage = images.events.winter.winter_event_banner,
            shops = {
                {
                    name = "Souls Shop",
                    items = {
                        EventShopItem.INCARNATION_GRIM_REAPER,
                        EventShopItem.UNDERWORLD_ENVOY_INTERN,
                        EventShopItem.UNDERWORLD_ENVOY_AGENT,
                        EventShopItem.UNDERWORLD_ENVOY_EMISSARY,
                        EventShopItem.GRIM_REAPER_RENTAL,
                        EventShopItem.SKULL_DROP_LUCKY_CRATE,
                        EventShopItem.EMOTE_GRIM_SKULL_EMOJI,
                        EventShopItem.EMOTE_GRIM_SKULL_HARVESTER,
                        EventShopItem.BED_COIN_100,
                        EventShopItem.BED_COIN_1000
                    }
                }
            },
            missionGenerators = {},
            customPagesConfig = {
                infoPage = {
                    description = "Grim Reaper is out on vacation this weekend... He is looking for people to do his job while he is gone. \n Every kill in game gives a Soul, use soul to purchase items in the event shop! \n Top Players will also get unique titles!\n Event is active in all queues"
                }
            }
        },
        [EventType.HALLOWEEN_2025] = {
            name = "🎃 Halloween 2025",
            subtitle = "Event!",
            active = false,
            alwaysActiveInDevTesting = false,
            endDate = 1763061200,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "demon_triton_big",
                NpcScale = 1
            },
            navbarImage = images.events.halloween.halloween_event_background,
            lobbyButtonConfig = {
                bannerImage = images.events.halloween.halloween_event_background,
                icon = images.events.halloween.candy_2023_icon,
                backgroundGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(219, 109, 49)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(61, 31, 80))
                })
            },
            currencies = {
                EventCurrencyType.CANDY_2025,
                EventCurrencyType.RARE_CANDY_2025
            },
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1759877023 or 1760738400,
            checkInSystem = CheckInSystem.HW_2025,
            shops = {
                {
                    name = "Halloween 2025 Event Shop",
                    items = {
                        EventShopItem.HALLOWEEN_2025_ANIMATED_EMOTE_1,
                        EventShopItem.HALLOWEEN_2025_ANIMATED_EMOTE_2,
                        EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_1,
                        EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_2,
                        EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_3,
                        EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_4,
                        EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_5,
                        EventShopItem.HALLOWEEN_2025_TITLE_1,
                        EventShopItem.HALLOWEEN_2025_TITLE_2,
                        EventShopItem.HALLOWEEN_2025_TITLE_3,
                        EventShopItem.HALLOWEEN_2025_BATEXPLOSION_KILLEFFECT,
                        EventShopItem.HALLOWEEN_2025_BATEXPLOSION_BEDBREAKEFFECT,
                        EventShopItem.HALLOWEEN_2025_WITCHPOLYMOPRH_KILLEFFECT,
                        EventShopItem.HALLOWEEN_2025_CENTIPEDE_BEDBREAKEFFECT,
                        EventShopItem.HALLOWEEN_2025_JIANG_SHI_LIAN_KIT_SKIN,
                        EventShopItem.HALLOWEEN_2025_DEMON_TRITON_KIT_SKIN,
                        EventShopItem.HALLOWEEN_2025_SKELETON_KIT,
                        EventShopItem.LUCKY_CRATE,
                        EventShopItem.DIAMOND_LUCKY_CRATE,
                        EventShopItem.KIT_RENTAL_NORMAL_3,
                        EventShopItem.BED_COIN_100
                    }
                }
            },
            missionGenerators = {}
        },
        [EventType.METEOR_LOBBY_EVENT] = {
            name = "🔥 Meteor Shower",
            subtitle = "Event Shop",
            active = false,
            endDate = 1763359800,
            npcCollectionTag = "EventNPC",
            npcConfig = {
                NpcName = "ember"
            },
            currencies = { EventCurrencyType.METEOR_SHARD },
            navbarImage = BedwarsImageId.METEOR,
            startDate = PlaceUtil.isProduction() and 1763164800 or 1762509623,
            shops = {
                {
                    name = "Infernal Shop",
                    items = {
                        EventShopItem.METEOR_LUCKY_CRATE_1,
                        EventShopItem.AGNI_RENTAL_TICKET,
                        EventShopItem.SHIELDER_RENTAL_TICKET,
                        EventShopItem.PYRO_RENTAL_TICKET,
                        EventShopItem.METEOR_STAFF_LOBBY_GADGET,
                        EventShopItem.METEOR_BED_COIN_50,
                        EventShopItem.METEOR_KILL_EFFECT
                    }
                }
            },
            missionGenerators = {},
            customPagesConfig = {
                infoPage = {
                    description = "The Infernal World Emerging! Meteors rain down from the sky! Collect meteor shards for rewards! "
                }
            }
        },
        [EventType.PENGUIN_CATCHING_LOBBY_EVENT] = {
            name = "Catch the Penguins",
            subtitle = "Event Shop",
            active = false,
            endDate = 1770681600,
            npcCollectionTag = "EventNPC",
            eventInterval = 7200,
            npcConfig = {
                NpcName = "taliyah_penguin_queen"
            },
            currencies = { EventCurrencyType.PENGUIN_COIN },
            navbarImage = BedwarsImageId.PENGUIN_CRUSH,
            startDate = PlaceUtil.isProduction() and 1770422400 or 1770336000,
            shops = {
                {
                    name = "Penguin Shop",
                    items = {
                        EventShopItem.BABY_PENGUIN_PET,
                        EventShopItem.PENGUIN_CATCHING_BED_COIN_50,
                        EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_1,
                        EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_2,
                        EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_3,
                        EventShopItem.WEB_SHOOTER_LOBBY_GADGET,
                        EventShopItem.YETI_RENTAL_TICKET,
                        EventShopItem.FREIYA_RENTAL_TICKET,
                        EventShopItem.FROSTY_RENTAL_TICKET
                    }
                }
            },
            missionGenerators = {},
            customPagesConfig = {
                infoPage = {
                    description = "The baby penguins are naughty and they are running around! Bring them back to Taliyah for reward! Don't hurt them tho"
                }
            }
        },
        [EventType.XMAS_2025] = {
            name = "❄️ Holiday Event 2025 🎄",
            subtitle = "Event NPC",
            active = false,
            endDate = 1767999600,
            npcCollectionTag = "EventNPC",
            lobbyButtonConfig = {
                icon = images.kits.adetunde.kit_adetunde_render,
                bannerImage = images.events.winter.winter_event_banner
            },
            npcConfig = {
                NpcName = "subzeroexpedition_marcel_big",
                NpcLookAtPlayer = true
            },
            navbarImage = images.events.winter.winter_event_banner,
            currencies = {},
            startDate = (not PlaceUtil.isProduction() or RunService:IsStudio()) and 1764630000 or 1764975600,
            shops = {},
            checkInSystem = CheckInSystem.XMAS_2025,
            missionGenerators = {
                {
                    id = "event",
                    name = "Event",
                    layoutOrder = 2,
                    selectAmount = #XMAS_2025_Special_Missions,
                    pool = XMAS_2025_Special_Missions
                }
            }
        },
        [EventType.LNY_2026] = {
            name = "Lunar New Year 2026",
            subtitle = "Event",
            active = false,
            navbarImage = "",
            endDate = 1773698400,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "",
            disableMissionsSort = true,
            lobbyButtonConfig = {
                bannerImage = images.events.lunar.lunar_hannah_render,
                backgroundGradient = ColorSequence.new(Color3.fromRGB(252, 222, 61), Color3.fromRGB(255, 18, 74))
            },
            npcConfig = {
                NpcName = "barbarian_dynasty_big"
            },
            currencies = { EventCurrencyType.LNY_2026_CURRENCY },
            startDate = (PlaceUtil.isStaging() or RunService:IsStudio()) and 1770023000 or 1771023600,
            shops = {
                {
                    name = "LNY 2026 Event Shop",
                    items = {
                        EventShopItem.LNY_2026_ENVELOPE,
                        EventShopItem.LNY_2026_ENVELOPE_2,
                        EventShopItem.LNY_2026_ENVELOPE_3
                    }
                }
            },
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 3,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = LNY_2026_Missions
                }
            }
        },
        [EventType.EGG_HUNT_2026] = {
            name = "Egg Hunt Event 2026",
            subtitle = "🥚 Limited Time Event",
            active = false,
            endDate = 1778882400,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Collect eggs to earn rewards!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "grim_reaper_easter"
            },
            navbarImage = images.ui.common.navbar_image_2,
            lobbyButtonConfig = {
                icon = images.events.egg_hunt.egg_hunt_2026_lobby_button_config_icon,
                backgroundGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(249, 150, 174)),
                    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(159, 244, 223)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(246, 240, 163)),
                    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(107, 206, 238)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(217, 182, 253))
                })
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1773701653 or 1775253600,
            shops = {},
            missionGenerators = {
                {
                    id = "egg_hunt",
                    name = "Egg Hunt",
                    layoutOrder = 1,
                    selectAmount = #EggHuntEvent_2026_Missions,
                    pool = EggHuntEvent_2026_Missions
                }
            }
        },
        [EventType.HALLOWEEN_2026] = {
            name = "🎃 Halloween 2026",
            subtitle = "Event!",
            active = false,
            endDate = 1794006000,
            npcCollectionTag = "EventNPC",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "big_infected_prowler",
                NpcScale = 1
            },
            navbarImage = images.events.halloween.halloween_event_background,
            lobbyButtonConfig = {
                bannerImage = images.events.halloween.halloween_event_background,
                icon = images.events.halloween.candy_2023_icon,
                backgroundGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(219, 109, 49)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(61, 31, 80))
                })
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1791583200 or 1792188000,
            shops = {},
            missionGenerators = {
                {
                    id = "special",
                    name = "Special",
                    layoutOrder = 1,
                    selectAmount = #Halloween_2026_Special_Missions,
                    pool = Halloween_2026_Special_Missions
                }
            }
        },
        [EventType.THANKSGIVING_2026] = {
            name = "🦃 Thanksgiving 2026",
            subtitle = "Cornucopia Event",
            active = false,
            endDate = 1796111940,
            npcCollectionTag = "EventNPC",
            missionPageDesc = "Earn Food and donate it to the Cornucopia in the lobby!",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "baker"
            },
            lobbyButtonConfig = {
                icon = images.events.thanksgiving_2026.veggies,
                backgroundGradient = ColorSequence.new(Color3.fromRGB(245, 166, 35), Color3.fromRGB(140, 62, 20))
            },
            currencies = { EventCurrencyType.THANKSGIVING_2026_FOOD },
            startDate = if PlaceUtil.isStaging(true) then (math.floor(os.time() / 86400) - 1) * 86400 else 1795215600,
            shops = {},
            missionGenerators = {
                {
                    id = "daily",
                    name = "Daily",
                    selectAmount = 3,
                    layoutOrder = 1,
                    resetTime = {
                        intervalSeconds = 86400
                    },
                    pool = Thanksgiving_2026_Missions
                }
            },
            globalTeamEventKey = GlobalTeamEventKey.THANKSGIVING_2026
        },
        [EventType.XMAS_2026] = {
            name = "❄️ Holiday Event 2026 🎄",
            subtitle = "Advent Calendar",
            active = true,
            endDate = 1798790340,
            npcCollectionTag = "EventNPC",
            disableMissionsSort = true,
            npcConfig = {
                NpcName = "subzeroexpedition_marcel_big",
                NpcLookAtPlayer = true
            },
            navbarImage = images.events.winter.winter_event_banner,
            lobbyButtonConfig = {
                icon = images.kits.adetunde.kit_adetunde_render,
                bannerImage = images.events.winter.winter_event_banner
            },
            currencies = {},
            startDate = (RunService:IsStudio() or PlaceUtil.isDevTesting()) and 1795820400 or 1796425200,
            shops = {},
            checkInSystem = CheckInSystem.XMAS_2026,
            missionGenerators = {
                {
                    id = "special",
                    name = "Special",
                    layoutOrder = 1,
                    selectAmount = #XMAS_2026_Special_Missions,
                    pool = XMAS_2026_Special_Missions
                }
            }
        }
    }
}
