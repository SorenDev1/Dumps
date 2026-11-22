-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local GameHudWidget = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-hud", "game-hud-widget").GameHudWidget
local BedTeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-type").BedTeamUpgrade
local TeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-type").TeamUpgrade
local BlockHuntTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-team-id").BlockHuntTeamId
local HotPotatoConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "hot-potato", "hot-potato-config").HotPotatoConfig
local HotPotatoTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "hot-potato", "hot-potato-team-id").HotPotatoTeamId
local LassoWarsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-util").LassoWarsUtil
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local HostPanelToggle = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto").HostPanelToggle
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local KeyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-meta").KeyMeta
local KeyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-type").KeyType
local MatchDraftMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-mode").MatchDraftMode
local PlaceId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "place-id").PlaceId
local QueueDodgePenaltyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "queue-dodge", "queue-dodge-configs").QueueDodgePenaltyType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "glicko-category")
local GlickoCategory, GlickoCategoryType = v1.GlickoCategory, v1.GlickoCategoryType
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local OG_ENVIRONMENT = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "og-environment").OG_ENVIRONMENT
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getMapAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-assets").getMapAsset
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-list")
local JuggernautMaps, Maps = v2.JuggernautMaps, v2.Maps
local MapType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-type").MapType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local t1 = {
    [QueueType.MINE_WARS] = {
        title = "Mine Wars",
        enableTeamCrates = true,
        disableRecalling = true,
        enableWormholeItem = true,
        noKits = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        matchStartTime = 45,
        backgroundImageRender = { getMapAsset("MapMines_mw") },
        teams = {
            {
                id = "1",
                maxPlayers = 6,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 6,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.MINE_WARS],
        queueSize = {
            min = 1,
            max = 6
        },
        placeId = PlaceId.GAME,
        game = GameType.MINE_WARS,
        glickoCategory = GlickoCategory.NORMALS,
        teamGenSpeedMultipliers = {
            all = 0.7
        },
        bedwars = {
            reconnectEnabled = true
        },
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.ALL_RANDOM_KIT_TO4] = {
        kitModelPreloadTime = 10,
        title = "All Random Kit (Squads)",
        killBounties = true,
        disabled = true,
        hyperGenGamemode = true,
        matchStartTime = 45,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        description = {
            text = "Everyone plays with random kits!"
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        bedwars = {
            reconnectEnabled = true
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.TOURNAMENT] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars Tournament (5v5)",
        disabled = false,
        disableLimitedTimeItems = true,
        killBounties = true,
        disableInCustom = true,
        tournament = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 5,
            max = 5
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        bedwars = {
            reconnectEnabled = true
        },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.ALL_RANDOM_KIT,
        disabledFeatures = {
            disableTeamBuff = true
        }
    },
    [QueueType.LB_ONEBLOCK] = {
        title = "LuckyBlock Oneblock",
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        enablePregameVoting = false,
        disableCharacterReset = false,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.lb_oneblock_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_lb_oneblock_background_render },
        description = {
            text = "Start on a single Lucky Block and break it to get random items! Use what you get to survive, fight, and grow stronger."
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🤠 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        matchStartTime = RunService:IsStudio() and 5 or 30,
        maps = {
            {
                mapName = "lbob_Sky",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 1
        },
        placeId = PlaceId.GAME,
        game = GameType.LB_ONEBLOCK,
        luckyBlock = {
            luckSystem = true
        },
        bedwars = {
            disableSpawnDenyRegion = true,
            disableGiveStarterItems = true
        },
        hudWidgets = { GameHudWidget.BEDS },
        disabledFeatures = {
            disableDiamondGuardians = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        customMatchConfig = {
            hostPanel = {
                disabledPanelTabs = {},
                disabledToggles = {
                    HostPanelToggle.SpawnGuardians,
                    HostPanelToggle.SpawnOres,
                    HostPanelToggle.SpawnTitan
                }
            }
        }
    },
    [QueueType.LB_ONEBLOCK_TO2] = {
        title = "LuckyBlock Oneblock (Doubles)",
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        enablePregameVoting = false,
        disableCharacterReset = false,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.lb_oneblock_to2_game_icon,
        eventText = "🤠 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        backgroundImageRender = { images.queue.backgrounds.queue_lb_oneblock_background_render },
        helperIcons = {
            text = {
                { "⏰", "Limited Time Mode" },
                { "2️⃣", "Doubles" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        matchStartTime = RunService:IsStudio() and 5 or 30,
        maps = {
            {
                mapName = "lbob_to2_Sky",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 2
        },
        placeId = PlaceId.GAME,
        game = GameType.LB_ONEBLOCK,
        luckyBlock = {
            luckSystem = true
        },
        bedwars = {
            disableSpawnDenyRegion = true,
            disableGiveStarterItems = true,
            reconnectEnabled = true
        },
        hudWidgets = { GameHudWidget.BEDS },
        disabledFeatures = {
            disableDiamondGuardians = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        customMatchConfig = {
            hostPanel = {
                disabledPanelTabs = {},
                disabledToggles = {
                    HostPanelToggle.SpawnGuardians,
                    HostPanelToggle.SpawnOres,
                    HostPanelToggle.SpawnTitan
                }
            }
        }
    },
    [QueueType.PVP_ARENA] = {
        title = "Arena Duels",
        matchStartTime = 60,
        disabled = false,
        disableLeaderboardProgression = true,
        noKits = true,
        allowMultipleKits = true,
        defaultNoneKitProgression = true,
        disableRecalling = true,
        killBounties = false,
        enablePregameVoting = false,
        disableCharacterReset = false,
        enableBedwarsShopAnywhere = true,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.pvp_arena_game_icon,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        backgroundImageRender = { images.queue.backgrounds.queue_pvp_arena_background_render },
        eventText = "🤠 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 2,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 2,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 2,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 2,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.PVP_ARENA],
        queueSize = {
            min = 1,
            max = 2
        },
        placeId = PlaceId.GAME,
        game = GameType.PVP_ARENA,
        bedwars = {
            reconnectEnabled = true
        },
        disabledFeatures = {
            disableDiamondGuardians = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        customMatchConfig = {
            hostPanel = {
                disabledPanelTabs = {},
                disabledToggles = {
                    HostPanelToggle.SpawnGuardians,
                    HostPanelToggle.SpawnOres,
                    HostPanelToggle.SpawnTitan
                }
            }
        },
        hudWidgets = { GameHudWidget.PVP_ARENA },
        glickoCategory = GlickoCategoryType.PVP_ARENA,
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.PVP_ARENA_SOLO] = {
        title = "Arena Solo",
        matchStartTime = 60,
        allowMultipleKits = true,
        defaultNoneKitProgression = true,
        disabled = true,
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        enablePregameVoting = false,
        disableCharacterReset = false,
        enableBedwarsShopAnywhere = true,
        icon = images.queue.icons.pvp_arena_solo_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_pvp_arena_background_render },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🤠 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 1,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 1,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 1,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 1,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.PVP_ARENA],
        queueSize = {
            min = 1,
            max = 3
        },
        placeId = PlaceId.GAME,
        game = GameType.PVP_ARENA,
        disabledFeatures = {
            disableDiamondGuardians = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        customMatchConfig = {
            hostPanel = {
                disabledPanelTabs = {},
                disabledToggles = {
                    HostPanelToggle.SpawnGuardians,
                    HostPanelToggle.SpawnOres,
                    HostPanelToggle.SpawnTitan
                }
            }
        },
        hudWidgets = { GameHudWidget.PVP_ARENA },
        glickoCategory = GlickoCategoryType.PVP_ARENA,
        teamGenSpeedMultipliers = {
            diamond = 0.5
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.HOT_POTATO] = {
        title = "Hot Potato",
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        disableDamageHighlight = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        killBounties = false,
        disableRecalling = true,
        disableInCustom = false,
        disableCharacterReset = true,
        noKits = true,
        ignoreBoundaryDamage = true,
        icon = images.queue.icons.hot_potato_game_icon,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🥳 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🥳",
        teams = {
            {
                maxPlayers = 16,
                displayName = "Cold",
                id = HotPotatoTeamId.COLD,
                colorHex = TeamColorHex.lightBlue
            },
            {
                maxPlayers = 2,
                displayName = "Hot",
                id = HotPotatoTeamId.HOT,
                colorHex = TeamColorHex.red
            }
        },
        maps = {
            {
                mapName = "BH_Castle",
                weight = 0.5
            },
            {
                mapName = "HP_Plaza",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 10
        },
        winConInfoHud = "Last " .. tostring(if HotPotatoConfig.MAX_NUM_WINNERS > 1 then HotPotatoConfig.MAX_NUM_WINNERS else "Man") .. " Standing",
        placeId = PlaceId.GAME_MEGA,
        game = GameType.HOT_POTATO,
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            hideHpBar = true,
            disableVoidInvasion = true
        },
        disabledMatchEndScreens = { 2 },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        }
    },
    [QueueType.BLOCK_HUNT] = {
        title = "Block Hunt",
        winConInfoHud = "Win at 8:45",
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        killBounties = false,
        disableRecalling = true,
        disableInCustom = false,
        noKits = true,
        ignoreBoundaryDamage = true,
        icon = images.queue.icons.block_hunt_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_block_hunt_background_render },
        description = {
            text = "Hiders disguise as blocks, seekers hunt them down! If a hider is killed, they join the seekers."
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🥳 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🥳",
        teams = {
            {
                maxPlayers = 20,
                displayName = "Hiders",
                id = BlockHuntTeamId.HIDERS,
                colorHex = TeamColorHex.lightBlue
            },
            {
                maxPlayers = 2,
                displayName = "Hunter",
                id = BlockHuntTeamId.HUNTERS,
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.BLOCK_HUNT],
        queueSize = {
            min = 1,
            max = 22
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BLOCK_HUNT,
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            hideHpBar = true,
            disableTeamBuff = true,
            disableVoidInvasion = true
        },
        disabledMatchEndScreens = {},
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        }
    },
    [QueueType.SANDBOX] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Sandbox",
        disableMatchStatsProgression = true,
        disabled = false,
        teams = {
            {
                id = "1",
                maxPlayers = 32,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 32,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 32,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 32,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = {
            {
                mapName = "to4_Sandbox",
                weight = 1
            }
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.SANDBOX,
        queueSize = {
            min = 1,
            max = 1
        }
    },
    [QueueType.BEDWARS_TEST] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars (Testing)",
        disableInCustom = true,
        disableMatchStatsProgression = true,
        disabled = true,
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>POPULAR!!</b></font>",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = {
            {
                mapName = "to4_Aztec",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 4
        },
        placeId = PlaceId.GAME_MEGA,
        hudWidgets = { GameHudWidget.BEDS },
        game = GameType.BEDWARS
    },
    [QueueType.BEDWARS_TO1] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars (Solo)",
        beginnerQueue = true,
        disableInCustom = true,
        killBounties = true,
        enablePregameVoting = false,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_to1_background_render },
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 1,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 1,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 1,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 1,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.BEDWARS_DOUBLES],
        queueSize = {
            min = 1,
            max = 1
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        teamGenSpeedMultipliers = {
            diamond = 0.5
        }
    },
    [QueueType.BEDWARS_TO2] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars (Doubles)",
        beginnerQueue = true,
        disabled = false,
        disabledMessage = "DISABLED",
        enablePregameVoting = false,
        killBounties = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_to2_background_render },
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 2,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 2,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 2,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 2,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.BEDWARS_DOUBLES],
        queueSize = {
            min = 1,
            max = 2
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        teamGenSpeedMultipliers = {
            diamond = 0.5
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_TO4] = {
        kitModelPreloadTime = 10,
        title = "BedWars (Squads)",
        beginnerQueue = true,
        killBounties = true,
        enablePregameVoting = true,
        matchStartTime = RunService:IsStudio() and 25 or 50,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_to4_background_render },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>POPULAR!!</b></font>",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_20v20] = {
        kitModelPreloadTime = 10,
        title = "BedWars (30v30)",
        matchStartTime = 45,
        beginnerQueue = true,
        disabled = true,
        killBounties = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_20v20_background_render },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">FUN!</font>",
        teams = {
            {
                id = "1",
                maxPlayers = 16,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 16,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 1,
            max = 16
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        teamGenSpeedMultipliers = {
            all = 2
        },
        globalGenSpeedMultipliers = {
            diamond = 1.6,
            emerald = 2
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_16v16] = {
        kitModelPreloadTime = 10,
        title = "BedWars (16v16)",
        matchStartTime = 40,
        beginnerQueue = true,
        disabled = false,
        killBounties = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_20v20_background_render },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">FUN!</font>",
        teams = {
            {
                id = "1",
                maxPlayers = 16,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 16,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 1,
            max = 16
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        teamGenSpeedMultipliers = {
            all = 2
        },
        globalGenSpeedMultipliers = {
            diamond = 1.6,
            emerald = 2
        }
    },
    [QueueType.BEDWARS_5v5] = {
        title = "BedWars (5v5)",
        disabled = false,
        disableLimitedTimeItems = true,
        killBounties = true,
        playerLevelReq = 3,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_5v5_background_render },
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        disabledFeatures = {
            disableTeamBuff = true
        },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        drafting = {
            enabled = false,
            mode = MatchDraftMode.TWO_TEAMS
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_20v20_LB] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Lucky Block (30v30)",
        beginnerQueue = true,
        disabled = true,
        killBounties = true,
        eventText = "✨ <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">LIMITED TIME MODE!</font> ✨",
        teams = {
            {
                id = "1",
                maxPlayers = 30,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 30,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 1,
            max = 30
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BEDWARS,
        luckyBlock = {
            spawnLuckyblocks = true,
            luckSystem = true
        },
        glickoCategory = GlickoCategory.LUCKY_BLOCK,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        teamGenSpeedMultipliers = {
            all = 2
        },
        globalGenSpeedMultipliers = {
            diamond = 1.6,
            emerald = 2
        }
    },
    [QueueType.BEDWARS_DISASTERS_20v20] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Disasters (30v30)",
        disasters = true,
        disabled = true,
        killBounties = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 30,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 30,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 1,
            max = 30
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.BEDWARS_MEGA] = {
        kitModelPreloadTime = 10,
        title = "Bed Royale (48 PLAYERS)",
        disabled = false,
        killBounties = true,
        queueFromPlaylistOnly = true,
        matchStartTime = 45,
        icon = images.queue.icons.bedwars_mega_game_icon,
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">Doubles</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Brown Alpha",
                colorHex = TeamColorHex.brown
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Green Alpha",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 2,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 2,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 2,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 2,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 2,
                displayName = "Black Alpha",
                colorHex = TeamColorHex.black
            },
            {
                id = "10",
                maxPlayers = 2,
                displayName = "Gray Alpha",
                colorHex = TeamColorHex.gray
            },
            {
                id = "11",
                maxPlayers = 2,
                displayName = "Lime Alpha",
                colorHex = TeamColorHex.lime
            },
            {
                id = "12",
                maxPlayers = 2,
                displayName = "White Alpha",
                colorHex = TeamColorHex.white
            },
            {
                id = "13",
                maxPlayers = 2,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "14",
                maxPlayers = 2,
                displayName = "Brown Beta",
                colorHex = TeamColorHex.brown + 10
            },
            {
                id = "15",
                maxPlayers = 2,
                displayName = "Green Beta",
                colorHex = TeamColorHex.green + 10
            },
            {
                id = "16",
                maxPlayers = 2,
                displayName = "Yellow Beta",
                colorHex = TeamColorHex.yellow + 10
            },
            {
                id = "17",
                maxPlayers = 2,
                displayName = "Orange Beta",
                colorHex = TeamColorHex.orange + 10
            },
            {
                id = "18",
                maxPlayers = 2,
                displayName = "Pink Beta",
                colorHex = TeamColorHex.pink + 10
            },
            {
                id = "19",
                maxPlayers = 2,
                displayName = "Cyan Beta",
                colorHex = TeamColorHex.cyan + 10
            },
            {
                id = "20",
                maxPlayers = 2,
                displayName = "Purple Beta",
                colorHex = TeamColorHex.purple + 10
            },
            {
                id = "21",
                maxPlayers = 2,
                displayName = "Black Beta",
                colorHex = TeamColorHex.black + 10
            },
            {
                id = "22",
                maxPlayers = 2,
                displayName = "Gray Beta",
                colorHex = TeamColorHex.gray + 10
            },
            {
                id = "23",
                maxPlayers = 2,
                displayName = "Lime Beta",
                colorHex = TeamColorHex.lime + 10
            },
            {
                id = "24",
                maxPlayers = 2,
                displayName = "White Beta",
                colorHex = TeamColorHex.white + 10
            }
        },
        maps = Maps[MapType.ROYALE],
        queueSize = {
            min = 1,
            max = 2
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true,
            options = {
                autoAssignPartiesToTeams = true
            }
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.BEDWARS_DUELS] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Duels (2v2)",
        disabled = false,
        killBounties = true,
        playerLevelReq = 3,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_duels_background_render },
        eventText = "🥳 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🥳",
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_DUELS],
        queueSize = {
            min = 1,
            max = 2
        },
        bedwars = {
            reconnectEnabled = true
        },
        disabledFeatures = {
            disableBedPlating = true,
            disableTeamBuff = true
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.DUELS,
        hudWidgets = { GameHudWidget.BEDS },
        globalGenSpeedMultipliers = {
            all = 2
        }
    },
    [QueueType.BEDWARS_LUCKY_BLOCK] = {
        kitModelPreloadTime = 10,
        title = "Lucky Block (Squads)",
        beginnerQueue = true,
        enablePregameVoting = true,
        killBounties = true,
        matchStartTime = RunService:IsStudio() and 25 or 50,
        backgroundImageRender = {
            images.queue.backgrounds.queue_bedwars_lucky_block_background_render,
            images.queue.backgrounds.queue_bedwars_lucky_block_background_render_2
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        luckyBlock = {
            spawnLuckyblocks = true,
            luckSystem = true
        },
        glickoCategory = GlickoCategory.LUCKY_BLOCK,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        teamGenSpeedMultipliers = {
            all = 1.25
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_LUCKY_BLOCK_TO2] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Lucky Block (Doubles)",
        beginnerQueue = true,
        killBounties = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_lucky_block_to2_background_render },
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 2,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 2,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 2,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 2,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.BEDWARS_DOUBLES],
        queueSize = {
            min = 1,
            max = 2
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        luckyBlock = {
            spawnLuckyblocks = true,
            luckSystem = true
        },
        glickoCategory = GlickoCategory.LUCKY_BLOCK,
        hudWidgets = { GameHudWidget.BEDS },
        playfabMatchMakingRules = {
            partyLevel = true
        },
        teamGenSpeedMultipliers = {
            all = 1.25
        },
        revealEnemies = {
            revealTeamOnBedBreak = {
                enabled = true,
                delaySec = 60
            }
        }
    },
    [QueueType.BEDWARS_RANKED_BETA] = {
        title = "Ranked Beta (Squads)",
        eventText = "BETA SEASON",
        disableInCustom = true,
        partyGlickoFunction = "max",
        disabled = true,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        glickoCategory = GlickoCategory.RANKED_BETA,
        rankCategory = RankCategory.RANKED_BETA,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true
        }
    },
    [QueueType.BEDWARS_RANKED_S4] = {
        title = "Ranked S4 (Squads)",
        eventText = "SEASON 4",
        disableInCustom = true,
        partyGlickoFunction = "max",
        disabled = true,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        glickoCategory = GlickoCategory.RANKED_S4,
        rankCategory = RankCategory.RANKED_S4,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true
        }
    },
    [QueueType.BEDWARS_RANKED_S5] = {
        title = "Ranked S5 (Squads)",
        eventText = "SEASON 5",
        disableInCustom = true,
        minWinReq = 100,
        partyGlickoFunction = "max",
        disabled = true,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        glickoCategory = GlickoCategory.RANKED_S5,
        rankCategory = RankCategory.RANKED_S5,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S6] = {
        title = "Ranked S6 (Squads)",
        eventText = "SEASON 6",
        disableInCustom = true,
        minWinReq = 100,
        partyGlickoFunction = "max",
        disabled = true,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        glickoCategory = GlickoCategory.RANKED_S6,
        rankCategory = RankCategory.RANKED_S6,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S7] = {
        title = "Ranked S7 (5v5)",
        eventText = "SEASON 7",
        disableInCustom = true,
        playerLevelReq = 10,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S7,
        rankCategory = RankCategory.RANKED_S7,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S8] = {
        title = "Ranked S8 (5v5)",
        eventText = "Season 8 (ENDED)",
        disableInCustom = true,
        playerLevelReq = 10,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S8,
        rankCategory = RankCategory.RANKED_S8,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S9] = {
        title = "Ranked S9 (5v5)",
        eventText = "Season 9",
        disableInCustom = true,
        playerLevelReq = 10,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S9,
        rankCategory = RankCategory.RANKED_S9,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S10] = {
        title = "Ranked S10 (Squads)",
        eventText = "Season 10",
        disableInCustom = true,
        playerLevelReq = 10,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        glickoCategory = GlickoCategory.RANKED_S10,
        rankCategory = RankCategory.RANKED_S10,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S11] = {
        title = "Ranked S11 (5v5)",
        eventText = "Season 11",
        disableInCustom = true,
        playerLevelReq = 10,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S11,
        rankCategory = RankCategory.RANKED_S11,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_RANKED_S12] = {
        title = "Ranked S12 (5v5)",
        eventText = "Season 12",
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_FIVE_VS_FIVE],
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S12,
        rankCategory = RankCategory.RANKED_S12,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true
        }
    },
    [QueueType.BEDWARS_RANKED_S13] = {
        title = "Ranked S13 (5v5)",
        eventText = "Season 13",
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_ranked_s13_background_render },
        helperIcons = {
            text = {
                { "🏆", "End-of-season rewards for players ranked Gold or higher" },
                { "ℹ️", "Player Level 20 Required" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = {
            {
                mapName = "to5_Crystalmount",
                weight = 1
            },
            {
                mapName = "to5_Champions-Valley",
                weight = 1
            },
            {
                mapName = "to5_Sanctuary",
                weight = 1
            },
            {
                mapName = "to5_Desert-Shrine",
                weight = 1
            },
            {
                mapName = "to5_Citadel-Towers",
                weight = 1
            },
            {
                mapName = "to5_Elder-Woods",
                weight = 1
            },
            {
                mapName = "to5_Stone-Fortress",
                weight = 1
            },
            {
                mapName = "to5_Blossom",
                weight = 1
            },
            {
                mapName = "to5_Winter-Forest",
                weight = 1
            },
            {
                mapName = "to5_Desert-Oasis",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 5
        },
        glickoCategory = GlickoCategory.RANKED_S13,
        rankCategory = RankCategory.RANKED_S13,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true
        },
        drafting = {
            enabled = true,
            mode = MatchDraftMode.TWO_TEAMS
        }
    },
    [QueueType.BEDWARS_RANKED_S14] = {
        title = "Ranked S14 (5v5)",
        eventText = "Season 14",
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "max",
        disabled = false,
        killBounties = true,
        lobbyDelaySecs = 40,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_ranked_s13_background_render },
        helperIcons = {
            text = {
                { "🏆", "End-of-season rewards for players ranked Gold or higher" },
                { "ℹ️", "Player Level 20 Required" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = {
            {
                mapName = "to5_Crystalmount",
                weight = 1
            },
            {
                mapName = "to5_Desert-Shrine",
                weight = 1
            },
            {
                mapName = "to5_Spooky-Towers",
                weight = 1
            },
            {
                mapName = "to5_Elder-Woods",
                weight = 1
            },
            {
                mapName = "to5_Stone-Fortress",
                weight = 1
            },
            {
                mapName = "to5_Winter-Forest",
                weight = 1
            },
            {
                mapName = "to5_Winter-Forest",
                weight = 1
            },
            {
                mapName = "to5_Farmland",
                weight = 1
            },
            {
                mapName = "to5_Volatile",
                weight = 1
            },
            {
                mapName = "to5_Sanctuary-Winter",
                weight = 1
            },
            {
                mapName = "to5_Champions-Valley-Winter",
                weight = 1
            },
            {
                mapName = "to5_Blossom-Winter",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 5
        },
        bedwars = {
            reconnectEnabled = true
        },
        glickoCategory = GlickoCategory.RANKED_S14,
        rankCategory = RankCategory.RANKED_S14,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true
        },
        drafting = {
            enabled = true,
            mode = MatchDraftMode.TWO_TEAMS
        }
    },
    [QueueType.BEDWARS_RANKED_S15] = {
        title = "Ranked S15 (Squads)",
        eventText = "Season 15",
        endTime = 1778223600,
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "max",
        disabled = true,
        killBounties = true,
        lobbyDelaySecs = 40,
        enableAntiTeaming = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_ranked_s13_background_render },
        helperIcons = {
            text = {
                { "🏆", "End-of-season rewards for players ranked Gold or higher" },
                { "ℹ️", "Player Level 20 Required" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = {},
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        glickoCategory = GlickoCategory.RANKED_S15,
        rankCategory = RankCategory.RANKED_S15,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.75
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true,
            disableMajorWeatherEvents = true
        },
        drafting = {
            enabled = true,
            mode = MatchDraftMode.MULTI_TEAM
        },
        blockDecay = {
            enabled = true
        }
    },
    [QueueType.BEDWARS_RANKED_S16] = {
        title = "Ranked S16 (5v5)",
        eventText = "Season 16",
        startTime = 1778277600,
        endTime = 1787349600,
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "mean",
        disabled = true,
        killBounties = true,
        bedInvulnerabilityDuration = 30,
        lobbyDelaySecs = 40,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_ranked_s13_background_render },
        helperIcons = {
            text = {
                { "🏆", "End-of-season rewards for players ranked Gold or higher" },
                { "ℹ️", "Player Level 20 Required" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = {},
        queueSize = {
            min = 1,
            max = 5
        },
        bedwars = {
            reconnectEnabled = true
        },
        glickoCategory = GlickoCategory.RANKED_S16,
        rankCategory = RankCategory.RANKED_S16,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true,
            disableMajorWeatherEvents = true
        },
        drafting = {
            enabled = true,
            mode = MatchDraftMode.TWO_TEAMS
        },
        blockDecay = {
            enabled = true
        }
    },
    [QueueType.BEDWARS_RANKED_S17] = {
        title = "Ranked S17 (5v5)",
        eventText = "Season 17",
        endTime = 1796425200,
        disableInCustom = true,
        playerLevelReq = 20,
        partyGlickoFunction = "mean",
        disabled = false,
        killBounties = true,
        bedInvulnerabilityDuration = 30,
        lobbyDelaySecs = 40,
        forceKitSkins = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_ranked_s13_background_render },
        helperIcons = {
            text = {
                { "🏆", "End-of-season rewards for players ranked Gold or higher" },
                { "ℹ️", "Player Level 20 Required" }
            }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_RANKED_S17],
        queueSize = {
            min = 1,
            max = 5
        },
        bedwars = {
            reconnectEnabled = true
        },
        glickoCategory = GlickoCategory.RANKED_S17,
        rankCategory = RankCategory.RANKED_S17,
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.8
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED,
        disabledFeatures = {
            disableTeamBuff = true,
            disableMajorWeatherEvents = true,
            disablePassiveWeatherEffectsForMaps = { "to5_Winter-Forest" }
        },
        drafting = {
            enabled = true,
            mode = MatchDraftMode.TWO_TEAMS
        },
        blockDecay = {
            enabled = true
        }
    },
    [QueueType.BEDWARS_VOICE_CHAT] = {
        kitModelPreloadTime = 10,
        title = "BedWars Voice Chat (Squads)",
        eventText = "🔊 VOICE CHAT ONLY 🔊",
        voiceChatOnly = true,
        enablePregameVoting = true,
        killBounties = true,
        matchStartTime = RunService:IsStudio() and 25 or 50,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_to4_background_render },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        game = GameType.BEDWARS,
        placeId = PlaceId.GAME,
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.INFECTED] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "⚠ Infected ⚠",
        defaultTeamId = "1",
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        winConInfoHud = "Win at 10:00",
        disableRecalling = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.infected_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_infected_background_render },
        description = {
            text = "Survivors vs. Infected! Infected choose from 3 classes and try to wipe out the survivors. Last team standing wins!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🧟‍♀️ <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🧟‍♂️",
        teams = {
            {
                id = "1",
                maxPlayers = 24,
                displayName = "Humans",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 0,
                displayName = "Infected",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.INFECTED],
        queueSize = {
            min = 1,
            max = 24
        },
        game = GameType.INFECTED,
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        teamGenSpeedMultipliers = {
            all = 2
        },
        globalGenSpeedMultipliers = {
            diamond = 1.6,
            emerald = 2
        },
        disabledFeatures = {
            disableVoidInvasion = true
        }
    },
    [QueueType.SKYWARS_TO2] = {
        title = "SkyWars (Doubles)",
        disabled = false,
        noKits = true,
        disableRecalling = true,
        autoQueue = false,
        disableLeaderboardProgression = true,
        disableSummer2025TreasureMap = true,
        backgroundImageRender = { images.queue.backgrounds.queue_skywars_to2_background_render },
        description = {
            text = "Team up in pairs and fight to be the last duo standing on floating islands!"
        },
        eventText = "⚔️ <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">FAST PACED!</font> ⚔️",
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 2,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 2,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 2,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "6",
                maxPlayers = 2,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "7",
                maxPlayers = 2,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 2,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 2,
                displayName = "Black",
                colorHex = TeamColorHex.black
            },
            {
                id = "10",
                maxPlayers = 2,
                displayName = "Gray",
                colorHex = TeamColorHex.gray
            },
            {
                id = "11",
                maxPlayers = 2,
                displayName = "Lime",
                colorHex = TeamColorHex.lime
            },
            {
                id = "12",
                maxPlayers = 2,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.SKYWARS],
        queueSize = {
            min = 1,
            max = 2
        },
        bedwars = {
            reconnectEnabled = true
        },
        game = GameType.SKYWARS,
        hudWidgets = { GameHudWidget.ALIVE_PLAYERS },
        placeId = PlaceId.GAME,
        glickoCategory = GlickoCategoryType.SKYWARS,
        teamGenSpeedMultipliers = {
            diamond = 0.5
        },
        disabledFeatures = {
            disableVoidInvasion = true
        },
        revealEnemies = {
            globalRevealOnPlayerPercent = {
                enabled = true,
                percent = 0.20833333333333334
            }
        }
    },
    [QueueType.SKYWARS_TO4] = {
        title = "SkyWars (Squads)",
        noKits = true,
        disableRecalling = true,
        disabled = true,
        disableLeaderboardProgression = true,
        disableSummer2025TreasureMap = true,
        eventText = "⚔️ <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">FAST PACED!</font> ⚔️",
        description = {
            text = "Battle on floating islands with your team of four. Last team standing wins!"
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Brown",
                colorHex = TeamColorHex.brown
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "White",
                colorHex = TeamColorHex.white
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 4,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 4,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = Maps[MapType.SKYWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        game = GameType.SKYWARS,
        hudWidgets = { GameHudWidget.ALIVE_PLAYERS },
        placeId = PlaceId.GAME,
        glickoCategory = GlickoCategoryType.SKYWARS,
        disabledFeatures = {
            disableVoidInvasion = true
        },
        revealEnemies = {
            globalRevealOnPlayerPercent = {
                enabled = true,
                percent = 0.3333333333333333
            }
        }
    },
    [QueueType.SURVIVAL] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Penguin Survival",
        disabled = true,
        noKits = false,
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        winConInfoHud = "Win at Wave 10",
        enableTeamCrates = true,
        backgroundImageRender = { images.queue.backgrounds.queue_survival_background_render },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🐧 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">Limited Time Event!</font> 🐧",
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Alive",
                colorHex = TeamColorHex.lightBlue
            }
        },
        maps = Maps[MapType.PVE],
        queueSize = {
            min = 1,
            max = 5
        },
        game = GameType.SURVIVAL,
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME,
        disableInCustom = not PlaceUtil.isStaging(),
        globalGenSpeedMultipliers = {
            diamond = 0.4,
            emerald = 0.5
        },
        disabledBedTeamUpgrades = {
            BedTeamUpgrade.BED_ALARM,
            BedTeamUpgrade.BED_SHIELD
        }
    },
    [QueueType.JUGGERNAUT_TDM] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Juggernaut TDM",
        winConInfoHud = "Ends in 10:00!",
        disableInCustom = true,
        disabled = true,
        eventText = "🚨 <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">LIMITED TIME MODE!</font> 🚨",
        teams = {
            {
                id = "1",
                maxPlayers = 30,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 30,
                displayName = "Red",
                colorHex = TeamColorHex.red
            }
        },
        maps = JuggernautMaps.jugg_ffa,
        queueSize = {
            min = 1,
            max = 8
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.JUGGERNAUT,
        hudWidgets = { GameHudWidget.SCORE },
        teamGenSpeedMultipliers = {
            all = 1.6
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.BEDWARS_DISASTERS_TO4] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Disasters (Squads)",
        disasters = true,
        disabled = true,
        killBounties = true,
        description = {
            text = "Survive random disasters while battling other players. Stay alive and win!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">LIMITED TIME MODE!</font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.FLAG_CAPTURE] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Capture the Flag",
        noKits = false,
        winConInfoHud = "Ends at 15:00",
        disabled = false,
        queueFromPlaylistOnly = true,
        killBounties = true,
        enableTeamCrates = true,
        eventText = "🚨 <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">LIMITED TIME MODE!</font> 🚨",
        description = {
            text = "Protect your own flag and capture the enemy’s flag 3 times to win."
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        teams = {
            {
                id = "1",
                maxPlayers = 12,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 12,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.FLAG_CAPTURE_MAP_TYPE],
        queueSize = {
            min = 1,
            max = 12
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.FLAG_CAPTURE,
        hudWidgets = {},
        teamGenSpeedMultipliers = {
            all = 2
        },
        globalGenSpeedMultipliers = {
            diamond = 1.6,
            emerald = 2
        },
        disabledFeatures = {
            disableTitan = true,
            disableVoidInvasion = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.GUN_GAME] = {
        title = "Gun Game",
        noKits = true,
        autoQueue = false,
        disableRecalling = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.gun_game_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_gun_game_background_render },
        description = {
            text = "Start with a weapon and swap your weapon by getting kills. Be the first to reach 15 kills to win!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>LIMITED TIME MODE!</b></font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Red Alpha",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Green Alpha",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 1,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 1,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 1,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 1,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 1,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "10",
                maxPlayers = 1,
                displayName = "Red Beta",
                colorHex = TeamColorHex.red + 10
            },
            {
                id = "11",
                maxPlayers = 1,
                displayName = "Green Beta",
                colorHex = TeamColorHex.green + 10
            },
            {
                id = "12",
                maxPlayers = 1,
                displayName = "Yellow Beta",
                colorHex = TeamColorHex.yellow + 10
            }
        },
        maps = Maps[MapType.GUN_GAME],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        queueSize = {
            min = 1,
            max = 6
        },
        bedwars = {
            disableGiveStarterItems = true
        },
        placeId = PlaceId.GAME,
        game = GameType.GUN_GAME,
        hudWidgets = {},
        disabledFeatures = {
            disableVoidInvasion = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.JUGGERNAUT_V2] = {
        title = "Juggernaut",
        noKits = true,
        winConInfoHud = "First to 20 Kills",
        autoQueue = false,
        disabled = true,
        disableDamageHighlight = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>LIMITED TIME MODE!</b></font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 16,
                displayName = "Players",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 0,
                displayName = "Juggernaut",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.JUGGERNAUT_FFA],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        queueSize = {
            min = 1,
            max = 12
        },
        placeId = PlaceId.GAME,
        game = GameType.JUGGERNAUT_V2,
        hudWidgets = {},
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.MURDER_GAME] = {
        noKits = true,
        autoQueue = false,
        disabled = true,
        disableDamageHighlight = true,
        disableRecalling = true,
        disableKillFeed = true,
        ignoreBoundaryDamage = true,
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        enableFriendlyFire = true,
        disableKillEffects = true,
        disableTablistStats = true,
        title = MurderGameConstants.GAME_NAME,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>LIMITED TIME MODE!</b></font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 12,
                displayName = "Innocent",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 0,
                displayName = "Murderer",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.MURDER_GAME],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        queueSize = {
            min = 1,
            max = 10
        },
        placeId = PlaceId.GAME,
        game = GameType.MURDERER_GAME,
        hudWidgets = {},
        disabledMatchEndScreens = { 2 }
    },
    [QueueType.MURDER_GAME_VC] = {
        eventText = "🔊 VOICE CHAT ONLY 🔊",
        noKits = true,
        voiceChatOnly = true,
        autoQueue = false,
        disabled = true,
        disableDamageHighlight = true,
        disableRecalling = true,
        disableKillFeed = true,
        ignoreBoundaryDamage = true,
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        enableFriendlyFire = true,
        disableKillEffects = true,
        disableTablistStats = true,
        title = MurderGameConstants.GAME_NAME .. " (Voice Chat)",
        teams = {
            {
                id = "1",
                maxPlayers = 12,
                displayName = "Innocent",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 0,
                displayName = "Murderer",
                colorHex = TeamColorHex.red
            }
        },
        maps = Maps[MapType.MURDER_GAME],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        queueSize = {
            min = 1,
            max = 12
        },
        placeId = PlaceId.GAME,
        game = GameType.MURDERER_GAME,
        hudWidgets = {},
        disabledMatchEndScreens = { 2 }
    },
    [QueueType.ROYALE] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Battle Royale",
        disableInCustom = true,
        disableLeaderboardProgression = true,
        disableMatchStatsProgression = true,
        disabled = true,
        eventText = "🚧 <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">PUBLIC BETA!</font> 🚧",
        teams = {},
        maps = {},
        queueSize = {
            min = 1,
            max = 4
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.ROYALE,
        game = GameType.BEDWARS
    },
    [QueueType.TNT_WARS] = {
        title = "TNT Wars",
        noKits = true,
        disabled = false,
        killBounties = true,
        queueFromPlaylistOnly = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>LIMITED TIME MODE!</b></font> 🔥",
        placeId = PlaceId.GAME,
        game = GameType.TNT_WARS,
        teams = {
            {
                id = "1",
                maxPlayers = 8,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 8,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.TNT_WARS],
        queueSize = {
            min = 1,
            max = 8
        },
        hudWidgets = {},
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true,
            disableVoidInvasion = true
        },
        teamGenSpeedMultipliers = {
            all = 1.2
        },
        globalGenSpeedMultipliers = {
            emerald = 1.2
        }
    },
    [QueueType.WINTER_EVENT] = {
        title = "Minigame Mountain",
        noKits = true,
        disabled = true,
        disableMatchStatsProgression = true,
        disableSpectatePlatform = true,
        ignoreBoundaryDamage = true,
        disableFreecam = true,
        disableRecalling = true,
        disableEmotes = true,
        lobbyDelaySecs = 60,
        backgroundImageRender = {
            images.queue.backgrounds.queue_winter_event_background_render_3,
            images.queue.backgrounds.queue_winter_event_background_render_2,
            images.queue.backgrounds.queue_winter_event_background_render
        },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">Fun!</font>",
        helperIcons = {
            text = {
                { "⏰", "Limited Time Mode" },
                { "🎁", "Free Kit For Winning!" }
            }
        },
        placeId = PlaceId.GAME,
        game = GameType.WINTER_EVENT,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 4,
                displayName = "Cyan",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 4,
                displayName = "Purple",
                colorHex = TeamColorHex.purple
            }
        },
        maps = {},
        queueSize = {
            min = 1,
            max = 4
        },
        disableInCustom = not PlaceUtil.isStaging(),
        scene = { SceneKey.WINTER_MINIGAME_MOUNTAIN },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        hudWidgets = {},
        disabledFeatures = {
            disableVoidInvasion = true,
            disableEnchantTable = true,
            disableTitan = true,
            disableBedPlating = true,
            disableDiamondGuardians = true,
            disableGenerators = true,
            disableGoldenGoose = true
        },
        bedwars = {
            disableGiveStarterItems = true
        }
    },
    [QueueType.SKULL_DROP] = {
        title = "Skull Drop",
        disabled = false,
        queueFromPlaylistOnly = true,
        killBounties = false,
        disableBlockPlace = true,
        ignoreBoundaryDamage = true,
        disableKillEffects = true,
        disableRecalling = true,
        disableMatchStatsProgression = true,
        noKits = true,
        backgroundImageRender = { images.queue.backgrounds.queue_gun_game_background_render },
        description = {
            text = "Collect skulls and loot to upgrade your gear. The most skulls wins!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "White Alpha",
                colorHex = TeamColorHex.white
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Brown Alpha",
                colorHex = TeamColorHex.brown
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 1,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 1,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 1,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 1,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 1,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "10",
                maxPlayers = 1,
                displayName = "Orange Beta",
                colorHex = TeamColorHex.orange + 10
            }
        },
        queueSize = {
            min = 1,
            max = 10
        },
        maps = Maps[MapType.SKULL_DROP],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MEGA,
        game = GameType.SKULL_DROP,
        glickoCategory = GlickoCategory.NORMALS,
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true
        }
    },
    [QueueType.SKYWARS_ROYALE] = {
        title = "SkyWars Royale (Trios)",
        matchStartTime = 60,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        autoQueue = false,
        disableLeaderboardProgression = true,
        disabled = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">50 PLAYER ROYALE</font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 3,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 3,
                displayName = "Red Alpha",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 3,
                displayName = "Green Alpha",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 3,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 3,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 3,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 3,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 3,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 3,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "10",
                maxPlayers = 3,
                displayName = "Red Beta",
                colorHex = TeamColorHex.red + 10
            },
            {
                id = "11",
                maxPlayers = 3,
                displayName = "Green Beta",
                colorHex = TeamColorHex.green + 10
            },
            {
                id = "12",
                maxPlayers = 3,
                displayName = "Yellow Beta",
                colorHex = TeamColorHex.yellow + 10
            },
            {
                id = "13",
                maxPlayers = 3,
                displayName = "Orange Beta",
                colorHex = TeamColorHex.orange + 10
            },
            {
                id = "14",
                maxPlayers = 3,
                displayName = "Pink Beta",
                colorHex = TeamColorHex.pink + 10
            },
            {
                id = "15",
                maxPlayers = 3,
                displayName = "Cyan Beta",
                colorHex = TeamColorHex.cyan + 10
            },
            {
                id = "16",
                maxPlayers = 3,
                displayName = "Purple Beta",
                colorHex = TeamColorHex.purple + 10
            },
            {
                id = "17",
                maxPlayers = 3,
                displayName = "Blue Charlie",
                colorHex = TeamColorHex.lightBlue + 20
            },
            {
                id = "18",
                maxPlayers = 3,
                displayName = "Red Charlie",
                colorHex = TeamColorHex.red + 20
            },
            {
                id = "19",
                maxPlayers = 3,
                displayName = "Green Charlie",
                colorHex = TeamColorHex.green + 20
            },
            {
                id = "20",
                maxPlayers = 3,
                displayName = "Yellow Charlie",
                colorHex = TeamColorHex.yellow + 20
            },
            {
                id = "21",
                maxPlayers = 3,
                displayName = "Orange Charlie",
                colorHex = TeamColorHex.orange + 20
            },
            {
                id = "22",
                maxPlayers = 3,
                displayName = "Pink Charlie",
                colorHex = TeamColorHex.pink + 20
            },
            {
                id = "23",
                maxPlayers = 3,
                displayName = "Cyan Charlie",
                colorHex = TeamColorHex.cyan + 20
            },
            {
                id = "24",
                maxPlayers = 3,
                displayName = "Purple Charlie",
                colorHex = TeamColorHex.purple + 20
            }
        },
        maps = Maps[MapType.SKYWARS_ROYALE],
        queueSize = {
            min = 1,
            max = 3
        },
        game = GameType.SKYWARS,
        hudWidgets = { GameHudWidget.ALIVE_PLAYERS },
        placeId = PlaceId.GAME_MEGA,
        glickoCategory = GlickoCategoryType.SKYWARS,
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        }
    },
    [QueueType.HYPER_GEN_TO4] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Hyper Gen (Squads)",
        killBounties = true,
        hyperGenGamemode = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.hyper_gen_to4_game_icon,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        backgroundImageRender = { images.queue.backgrounds.queue_hyper_gen_to4_background_render },
        description = {
            text = "Fast, intense classic squads with nonstop action!"
        },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>Fast!</b></font>",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        teamGenSpeedMultipliers = {
            all = 1.66
        },
        globalGenSpeedMultipliers = {
            all = 1.33
        }
    },
    [QueueType.ALL_SAME_KIT_TO4] = {
        title = "All Same Kit (Squads)",
        killBounties = true,
        disabled = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        description = {
            text = "Everyone plays with the same kit—equal gear, equal chance!"
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        bedwars = {
            reconnectEnabled = true
        },
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS }
    },
    [QueueType.BEDWARS_OG_TO4] = {
        title = "OG BedWars",
        killBounties = false,
        disabled = true,
        noKits = true,
        disableRecalling = true,
        ogTeamUpgradeOverride = true,
        helperIcons = {
            text = {
                { "🛏️", "Old School" },
                { "⏰", "Limited Time Mode" }
            }
        },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>OG!</b></font>",
        description = {
            text = "Classic 2021 BedWars gameplay—nostalgia and pure fun!"
        },
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Red",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Green",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.OG_BEDWARS],
        queueSize = {
            min = 1,
            max = 4
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        bedwars = {
            reconnectEnabled = true
        },
        hudWidgets = { GameHudWidget.BEDS },
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            hideHpBar = true,
            disableVoidInvasion = true,
            disableTeamBuff = true,
            disableBedPlating = true,
            disableDiamondGuardians = true,
            disableBedTeamUpgrades = true
        },
        environment = OG_ENVIRONMENT
    },
    [QueueType.BEDWARS_NB4] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "No-Build BedWars (Squads)",
        killBounties = true,
        autoBedDefense = true,
        disabled = false,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.bedwars_nb4_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_bedwars_nb4_background_render },
        description = {
            text = "No building allowed! Fight with classic squad BedWars rules — just without blocks."
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_NO_BUILD_4],
        queueSize = {
            min = 1,
            max = 4
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        teamGenSpeedMultipliers = {
            all = 1.25
        }
    },
    [QueueType.WINSTREAK_1v1] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Winstreak (1v1)",
        disabled = false,
        killBounties = true,
        playerLevelReq = 3,
        backgroundImageRender = { images.queue.backgrounds.queue_winstreak_1v1_background_render },
        eventText = "🥳 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🥳",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_DUELS],
        queueSize = {
            min = 1,
            max = 1
        },
        disabledFeatures = {
            disableBedPlating = true,
            disableVoidInvasion = true
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        glickoCategory = GlickoCategory.DUELS,
        teamGenSpeedMultipliers = {
            diamond = 0.5
        }
    },
    [QueueType.BRIDGE_DUEL] = {
        title = "Bridge Battle (1v1)",
        disabled = false,
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        disableCharacterReset = true,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.bridge_duel_game_icon,
        backgroundImageRender = { images.queue.backgrounds.queue_bridge_duel_background_render },
        description = {
            text = "Duel on a narrow bridge and be the last one standing!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BRIDGE_DUEL],
        queueSize = {
            min = 1,
            max = 1
        },
        bedwars = {
            reconnectEnabled = true
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BRIDGE_DUEL,
        glickoCategory = GlickoCategory.BRIDGE_DUELS,
        hudWidgets = { GameHudWidget.BRIDGE_DUEL_SCORE },
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        teamGenSpeedMultipliers = {
            diamond = 0.5
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.BRIDGE_DUEL_TO2] = {
        title = "Bridge Battle (2v2)",
        disabled = false,
        queueFromPlaylistOnly = true,
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        disableCharacterReset = true,
        backgroundImageRender = { images.queue.backgrounds.queue_bridge_duel_background_render },
        description = {
            text = "Team up and duel on a narrow bridge and be the last team standing!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 2,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 2,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BRIDGE_DUEL],
        queueSize = {
            min = 2,
            max = 2
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BRIDGE_DUEL,
        glickoCategory = GlickoCategory.BRIDGE_DUELS,
        hudWidgets = { GameHudWidget.BRIDGE_DUEL_SCORE },
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            disableVoidInvasion = true,
            disableTeamBuff = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.CAPTURE_POINTS] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "Domination",
        noKits = false,
        winConInfoHud = "First team get 2500 pts Wins",
        disabled = false,
        queueFromPlaylistOnly = true,
        killBounties = false,
        disableLeaderboardProgression = true,
        ignoreBoundaryDamage = true,
        disableKillEffects = true,
        disableRecalling = false,
        disableLimitedTimeItems = true,
        icon = images.queue.icons.capture_points_game_icon,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚨 <font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">LIMITED TIME MODE!</font> 🚨",
        teams = {
            {
                id = "1",
                maxPlayers = 8,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 8,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.DOMINATION_MAP_TYPE],
        queueSize = {
            min = 1,
            max = 8
        },
        placeId = PlaceId.GAME,
        game = GameType.CAPTURE_THE_POINTS,
        hudWidgets = {},
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true,
            disableVoidInvasion = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.ONE_IN_THE_CHAMBER] = {
        title = "One In The Chamber",
        disabled = false,
        killBounties = false,
        disableBlockPlace = true,
        disableLeaderboardProgression = true,
        ignoreBoundaryDamage = true,
        disableKillEffects = true,
        disableRecalling = true,
        noKits = true,
        disableMatchStatsProgression = true,
        disableCharacterReset = true,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.one_in_the_chamber_game_icon,
        description = {
            text = "One arrow, one shot! Miss and use your sword—get a kill to earn another. Most points wins!"
        },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Red Alpha",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 1,
                displayName = "Green Alpha",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 1,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 1,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 1,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 1,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 1,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 1,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "10",
                maxPlayers = 1,
                displayName = "Red Beta",
                colorHex = TeamColorHex.red + 10
            },
            {
                id = "11",
                maxPlayers = 1,
                displayName = "Green Beta",
                colorHex = TeamColorHex.green + 10
            },
            {
                id = "12",
                maxPlayers = 1,
                displayName = "Yellow Beta",
                colorHex = TeamColorHex.yellow + 10
            },
            {
                id = "13",
                maxPlayers = 1,
                displayName = "Orange Beta",
                colorHex = TeamColorHex.orange + 10
            },
            {
                id = "14",
                maxPlayers = 1,
                displayName = "Pink Beta",
                colorHex = TeamColorHex.pink + 10
            }
        },
        queueSize = {
            min = 1,
            max = 5
        },
        maps = Maps[MapType.ONE_IN_THE_CHAMBER],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME,
        game = GameType.ONE_IN_THE_CHAMBER,
        glickoCategory = GlickoCategory.NORMALS,
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true,
            disableVoidInvasion = true,
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true
        }
    },
    [QueueType.BEDWARS_CLAN_WAR_TO10] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars Clan War [BETA] (10v10)",
        disabled = true,
        disableLimitedTimeItems = true,
        killBounties = true,
        disableInCustom = true,
        playerLevelReq = 10,
        clanWar = true,
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>Clan War [BETA]</b></font>",
        teams = {
            {
                id = "1",
                displayName = "Blue",
                maxPlayers = PlaceUtil.isStaging() and 1 or 10,
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                displayName = "Orange",
                maxPlayers = PlaceUtil.isStaging() and 1 or 10,
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 10,
            max = 10
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_CLAN_WAR_TO8] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars Clan War [BETA] (8v8)",
        disabled = true,
        disableLimitedTimeItems = true,
        killBounties = true,
        disableInCustom = true,
        playerLevelReq = 10,
        clanWar = true,
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>Clan War [BETA]</b></font>",
        teams = {
            {
                id = "1",
                displayName = "Blue",
                maxPlayers = PlaceUtil.isStaging() and 1 or 8,
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                displayName = "Orange",
                maxPlayers = PlaceUtil.isStaging() and 1 or 8,
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.BEDWARS_THIRTY_VS_THIRTY],
        queueSize = {
            min = 8,
            max = 8
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.BEDWARS_CLAN_WAR_TO4] = {
        kitModelPreloadTime = 10,
        matchStartTime = 25,
        title = "BedWars Clan War",
        disabled = false,
        disableLimitedTimeItems = true,
        killBounties = true,
        disableInCustom = true,
        playerLevelReq = 10,
        clanWar = true,
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>Clan War!</b></font>",
        teams = {
            {
                id = "1",
                displayName = "Blue",
                maxPlayers = PlaceUtil.isStaging() and 1 or 4,
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                displayName = "Orange",
                maxPlayers = PlaceUtil.isStaging() and 1 or 4,
                colorHex = TeamColorHex.orange
            }
        },
        maps = {
            {
                mapName = "to30_Fortress",
                weight = 1
            },
            {
                mapName = "to30_Reservoir",
                weight = 1
            },
            {
                mapName = "to30_Ships-Ahoy",
                weight = 1
            },
            {
                mapName = "to30_Pagoda",
                weight = 1
            },
            {
                mapName = "to30_Rabbits-Field",
                weight = 1
            },
            {
                mapName = "to30_Castle",
                weight = 1
            },
            {
                mapName = "to30_Campsite",
                weight = 1
            }
        },
        queueSize = {
            min = 4,
            max = 4
        },
        placeId = PlaceId.GAME,
        game = GameType.BEDWARS,
        hudWidgets = { GameHudWidget.BEDS },
        matchValidator = {
            reqPlayersPerTeamPercentile = 0.7
        },
        queueDodgeConfig = QueueDodgePenaltyType.RANKED
    },
    [QueueType.TRAINING_ROOM] = {
        title = "Training Room",
        disabled = false,
        killBounties = false,
        disableMatchStatsProgression = true,
        disableLeaderboardProgression = true,
        disableMissionProgress = true,
        disableMatchXpProgress = true,
        disableTablistStats = true,
        ignoreBoundaryDamage = true,
        disableKillEffects = true,
        disableRecalling = true,
        disableTeamEventCollectable = true,
        disableSummer2025TreasureMap = true,
        disableGlobalTeamTimedGoals = true,
        disableCharacterReset = true,
        matchStartTime = 4,
        enableKitChangeDuringMatch = true,
        allowUnownedKits = true,
        backgroundImageRender = { images.queue.backgrounds.queue_training_room_background_render },
        description = {
            text = "Test weapons, build faster, and improve your aim with no pressure. Perfect for warming up or getting better.",
            overridePlayMenuDescription = true
        },
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">TRAINING AREA!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        queueSize = {
            min = 1,
            max = 1
        },
        maps = {
            {
                mapName = "tr_Range",
                weight = 1
            }
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.TRAINING_ROOM,
        disabledFeatures = {
            disableTitan = true,
            disableVoidInvasion = true
        }
    },
    [QueueType.BEGINNER_TUTORIAL] = {
        title = "Beginner Tutorial",
        disableInCustom = true,
        killBounties = false,
        disableMissionProgress = true,
        disableKillEffects = true,
        disableTeamEventCollectable = true,
        disableGlobalTeamTimedGoals = true,
        disableSummer2025TreasureMap = true,
        disableSpectatePlatform = true,
        enablePregameVoting = false,
        disableMatchStatsProgression = true,
        disableLeaderboardProgression = true,
        disableMatchXpProgress = true,
        disableTablistStats = true,
        ignoreBoundaryDamage = true,
        noKits = true,
        beginnerQueue = true,
        backgroundImageRender = { images.queue.backgrounds.queue_beginner_tutorial_background_render },
        description = {
            text = "Learn how to gather items, protect your bed, and fight other players. It’s a quick and easy way to get started before jumping into real matches.",
            overridePlayMenuDescription = true
        },
        teams = {
            {
                id = "1",
                maxPlayers = 1,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 1,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = {
            {
                mapName = "tutorial_Academy",
                weight = 1
            }
        },
        queueSize = {
            min = 1,
            max = 1
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.BEDWARS,
        glickoCategory = GlickoCategory.NORMALS,
        hudWidgets = { GameHudWidget.BEDS },
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true,
            disableVoidInvasion = true,
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true
        },
        disabledMatchEndScreens = { 2, 5, 6, 3, 7 }
    },
    [QueueType.EGG_HUNT] = {
        title = "Egg Hunt - THE HUNT!",
        disabled = true,
        killBounties = false,
        disableMissionProgress = false,
        disableBlockPlace = false,
        disableMatchStatsProgression = true,
        disableLeaderboardProgression = true,
        ignoreBoundaryDamage = true,
        disableKillEffects = true,
        disableRecalling = true,
        noKits = true,
        disableCharacterReset = true,
        disableInCustom = true,
        eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 8,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 8,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        queueSize = {
            min = 1,
            max = 8
        },
        maps = Maps[MapType.EGG_HUNT],
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        placeId = PlaceId.GAME,
        game = GameType.EGG_HUNT,
        glickoCategory = GlickoCategory.NORMALS,
        disabledFeatures = {
            disableTitan = true,
            disableEnchantTable = true,
            disableGenerators = true,
            disableVoidInvasion = true
        }
    },
    [QueueType.LASSO_WARS] = {
        title = "Lasso Wars",
        disabled = false,
        disableLeaderboardProgression = true,
        noKits = true,
        disableRecalling = false,
        killBounties = false,
        disableCharacterReset = true,
        queueFromPlaylistOnly = true,
        icon = images.queue.icons.lasso_wars_game_icon,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🤠 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 5,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 5,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            }
        },
        maps = Maps[MapType.LASSO_WARS],
        queueSize = {
            min = 1,
            max = 5
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.LASSO_WARS,
        winConInfoHud = "First team to " .. tostring(LassoWarsUtil.WIN_AMOUNT) .. " Kills",
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            disableGenerators = true,
            disableVoidInvasion = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.FAST_CASUAL] = {
        kitModelPreloadTime = 5,
        title = "Quick Play",
        disabled = true,
        disableLeaderboardProgression = true,
        noKits = false,
        disableRecalling = false,
        killBounties = false,
        disableCharacterReset = false,
        matchStartTime = 10,
        disableGeneratorWhenTeamIsEliminated = true,
        enablePregameVoting = false,
        enableTeamCrates = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🏃‍♂️ <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🚀",
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Blue",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 4,
                displayName = "Orange",
                colorHex = TeamColorHex.orange
            },
            {
                id = "3",
                maxPlayers = 4,
                displayName = "Pink",
                colorHex = TeamColorHex.pink
            },
            {
                id = "4",
                maxPlayers = 4,
                displayName = "Yellow",
                colorHex = TeamColorHex.yellow
            }
        },
        maps = Maps[MapType.BEDWARS_SQUADS],
        queueSize = {
            min = 1,
            max = 4
        },
        placeId = PlaceId.GAME_MICRO,
        game = GameType.FAST_CASUAL,
        globalGenSpeedMultipliers = {
            diamond = 2,
            emerald = 1.5
        },
        bedwars = {
            firstSpawnItems = {
                {
                    ItemType.MULTI_BREAK_TOOL,
                    1
                }
            },
            respawnItems = {
                {
                    ItemType.MULTI_BREAK_TOOL,
                    1
                }
            }
        },
        disabledFeatures = {
            disableTitan = true,
            disableDiamondGuardians = true,
            disableVoidInvasion = true
        },
        ltmCustomConfigs = {
            deathMatchStartTime = 600
        }
    },
    [QueueType.BATTLE_ROYALE] = {
        title = "Battle Royale (Trios)",
        matchStartTime = 60,
        noKits = true,
        disableRecalling = true,
        killBounties = false,
        autoQueue = false,
        disabled = true,
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        eventText = "🔥 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">45 PLAYER ROYALE</font> 🔥",
        teams = {
            {
                id = "1",
                maxPlayers = 3,
                displayName = "Blue Alpha",
                colorHex = TeamColorHex.lightBlue
            },
            {
                id = "2",
                maxPlayers = 3,
                displayName = "Red Alpha",
                colorHex = TeamColorHex.red
            },
            {
                id = "3",
                maxPlayers = 3,
                displayName = "Green Alpha",
                colorHex = TeamColorHex.green
            },
            {
                id = "4",
                maxPlayers = 3,
                displayName = "Yellow Alpha",
                colorHex = TeamColorHex.yellow
            },
            {
                id = "5",
                maxPlayers = 3,
                displayName = "Orange Alpha",
                colorHex = TeamColorHex.orange
            },
            {
                id = "6",
                maxPlayers = 3,
                displayName = "Pink Alpha",
                colorHex = TeamColorHex.pink
            },
            {
                id = "7",
                maxPlayers = 3,
                displayName = "Cyan Alpha",
                colorHex = TeamColorHex.cyan
            },
            {
                id = "8",
                maxPlayers = 3,
                displayName = "Purple Alpha",
                colorHex = TeamColorHex.purple
            },
            {
                id = "9",
                maxPlayers = 3,
                displayName = "Blue Beta",
                colorHex = TeamColorHex.lightBlue + 10
            },
            {
                id = "10",
                maxPlayers = 3,
                displayName = "Red Beta",
                colorHex = TeamColorHex.red + 10
            },
            {
                id = "11",
                maxPlayers = 3,
                displayName = "Green Beta",
                colorHex = TeamColorHex.green + 10
            },
            {
                id = "12",
                maxPlayers = 3,
                displayName = "Yellow Beta",
                colorHex = TeamColorHex.yellow + 10
            },
            {
                id = "13",
                maxPlayers = 3,
                displayName = "Orange Beta",
                colorHex = TeamColorHex.orange + 10
            },
            {
                id = "14",
                maxPlayers = 3,
                displayName = "Pink Beta",
                colorHex = TeamColorHex.pink + 10
            },
            {
                id = "15",
                maxPlayers = 3,
                displayName = "Cyan Beta",
                colorHex = TeamColorHex.cyan + 10
            }
        },
        maps = Maps[MapType.BED_ROYALE],
        queueSize = {
            min = 1,
            max = 3
        },
        game = GameType.BATTLE_ROYALE,
        hudWidgets = { GameHudWidget.ALIVE_PLAYERS },
        placeId = PlaceId.GAME_MEGA,
        glickoCategory = GlickoCategoryType.SKYWARS,
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        disabledFeatures = {
            disableHealthRegen = true,
            disableVoidInvasion = true
        },
        excludedStats = { TrackType.BEDBREAKS }
    },
    [QueueType.HALLOWEEN_EVENT] = {
        title = "Marrow's Madness",
        noKits = true,
        disableRecalling = true,
        disabled = true,
        disableMatchStatsProgression = true,
        disableSpectatePlatform = true,
        ignoreBoundaryDamage = true,
        disableFreecam = true,
        skipMatchStartEvent = true,
        lobbyDelaySecs = 60,
        backgroundImageRender = { BedwarsImageId.SKELETON_KIT_RENDER },
        helperIcons = {
            text = {
                { "⏰", "Limited Time Mode" },
                {
                    "🔑",
                    "Requires 1 " .. KeyMeta[KeyType.HALLOWEEN_LTM].name
                }
            }
        },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">FREE KIT!</font>",
        placeId = PlaceId.GAME,
        game = GameType.HALLOWEEN_EVENT,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Explorers",
                colorHex = TeamColorHex.lightBlue
            }
        },
        maps = {},
        queueSize = {
            min = 1,
            max = 4
        },
        hudWidgets = {},
        disableInCustom = not PlaceUtil.isStaging(),
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            hideHpBar = true
        },
        requiredKeys = {
            {
                amount = 1,
                partyLeaderOnly = true,
                keyType = KeyType.HALLOWEEN_LTM
            }
        },
        scene = {
            SceneKey.HALLOWEEN_GRAVEYARD,
            SceneKey.HALLOWEEN_GRAVEYARD_2023
        },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        },
        disabledMatchEndScreens = { 1 }
    },
    [QueueType.HALLOWEEN_2023_EVENT] = {
        title = "Crypt's Coven",
        noKits = true,
        disableRecalling = true,
        disabled = true,
        disableMatchStatsProgression = true,
        disableSpectatePlatform = true,
        ignoreBoundaryDamage = true,
        disableFreecam = true,
        skipMatchStartEvent = true,
        helperIcons = {
            text = {
                { "⏰", "Limited Time Mode" },
                {
                    "🔑",
                    "Requires 1 " .. KeyMeta[KeyType.HALLOWEEN_LTM].name
                }
            }
        },
        eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">FREE KIT!</font>",
        placeId = PlaceId.GAME,
        game = GameType.HALLOWEEN_EVENT,
        teams = {
            {
                id = "1",
                maxPlayers = 4,
                displayName = "Explorers",
                colorHex = TeamColorHex.lightBlue
            }
        },
        maps = {},
        queueSize = {
            min = 1,
            max = 4
        },
        hudWidgets = {},
        disableInCustom = not PlaceUtil.isStaging(),
        disabledFeatures = {
            disableEnchantTable = true,
            disableTitan = true,
            hideHpBar = true
        },
        requiredKeys = {
            {
                amount = 1,
                partyLeaderOnly = true,
                keyType = KeyType.HALLOWEEN_LTM
            }
        },
        scene = { SceneKey.HALLOWEEN_GRAVEYARD_2023 },
        customTeamMatching = {
            ignorePlayFabTeamMatching = true
        }
    }
}
local HALLOWEEN_2024_EVENT = QueueType.HALLOWEEN_2024_EVENT
local t21 = {
    title = "Arachne's Lair",
    noKits = true,
    disableRecalling = true,
    disabled = true,
    disableInCustom = true,
    disableMatchStatsProgression = true,
    disableSpectatePlatform = true,
    ignoreBoundaryDamage = true,
    disableFreecam = true,
    skipMatchStartEvent = true,
    helperIcons = {
        text = {
            { "⏰", "Limited Time Mode" },
            {
                "🔑",
                "Requires 1 " .. KeyMeta[KeyType.HALLOWEEN_LTM].name
            }
        }
    },
    eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">Spooky!</font>",
    placeId = PlaceId.GAME,
    game = GameType.HALLOWEEN_2024_EVENT,
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Explorers",
            colorHex = TeamColorHex.lightBlue
        }
    },
    maps = {},
    queueSize = {
        min = 1,
        max = 4
    },
    hudWidgets = {},
    disabledFeatures = {
        disableEnchantTable = true,
        disableTitan = true,
        disableBedPlating = true,
        disableDiamondGuardians = true,
        disableGenerators = true,
        disableVoidInvasion = true
    },
    requiredKeys = {
        {
            amount = 1,
            partyLeaderOnly = true,
            keyType = KeyType.HALLOWEEN_LTM
        }
    }
}

if RunService:IsStudio() then
end

t21.scene = {
    SceneKey.HALLOWEEN_2024_STAGE_1
}
t21.customTeamMatching = {
    ignorePlayFabTeamMatching = true
}
t1[HALLOWEEN_2024_EVENT] = t21
t1[QueueType.COMBINED_KIT_TO4] = {
    kitModelPreloadTime = 10,
    title = "Kit Fusion (Squads)",
    matchStartTime = 45,
    killBounties = true,
    allowMultipleKits = true,
    enableTeamCrates = true,
    disabled = false,
    backgroundImageRender = { images.queue.backgrounds.queue_combined_kit_to4_background_render },
    helperIcons = {
        text = { { "⏰", "Limited Time Mode" } }
    },
    eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>POPULAR!!</b></font>",
    description = {
        text = "Choose two kits instead of one. Mix and match kit abilities, items, and mechanics to discover cool synergies and overpowered combos. Have fun and break the game!"
    },
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 4,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        },
        {
            id = "3",
            maxPlayers = 4,
            displayName = "Pink",
            colorHex = TeamColorHex.pink
        },
        {
            id = "4",
            maxPlayers = 4,
            displayName = "Yellow",
            colorHex = TeamColorHex.yellow
        }
    },
    maps = Maps[MapType.BEDWARS_SQUADS],
    queueSize = {
        min = 1,
        max = 4
    },
    bedwars = {
        reconnectEnabled = true
    },
    placeId = PlaceId.GAME,
    game = GameType.COMBINED_KIT,
    glickoCategory = GlickoCategory.NORMALS,
    hudWidgets = { GameHudWidget.BEDS },
    playfabMatchMakingRules = {
        partyLevel = true
    }
}
t1[QueueType.CUSTOM_KIT] = {
    title = "Custom Kit (Squads)",
    matchStartTime = 45,
    killBounties = true,
    allowMultipleKits = true,
    enableTeamCrates = true,
    disabled = true,
    backgroundImageRender = {},
    helperIcons = {
        text = { { "⏰", "Limited Time Mode" } }
    },
    eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>POPULAR!!</b></font>",
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 4,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        },
        {
            id = "3",
            maxPlayers = 4,
            displayName = "Pink",
            colorHex = TeamColorHex.pink
        },
        {
            id = "4",
            maxPlayers = 4,
            displayName = "Yellow",
            colorHex = TeamColorHex.yellow
        }
    },
    maps = Maps[MapType.BEDWARS_SQUADS],
    queueSize = {
        min = 1,
        max = 4
    },
    placeId = PlaceId.GAME,
    game = GameType.CUSTOM_KIT,
    glickoCategory = GlickoCategory.NORMALS,
    hudWidgets = { GameHudWidget.BEDS },
    playfabMatchMakingRules = {
        partyLevel = true
    }
}
t1[QueueType.CUSTOM_KIT_CREATION] = {
    title = "Custom Kit Creator",
    disabled = true,
    killBounties = false,
    disableMatchStatsProgression = true,
    disableLeaderboardProgression = true,
    disableMissionProgress = true,
    disableMatchXpProgress = true,
    disableTablistStats = true,
    ignoreBoundaryDamage = true,
    disableKillEffects = true,
    disableRecalling = true,
    disableTeamEventCollectable = true,
    disableSummer2025TreasureMap = true,
    disableGlobalTeamTimedGoals = true,
    disableCharacterReset = true,
    matchStartTime = 4,
    enableKitChangeDuringMatch = true,
    allowUnownedKits = true,
    backgroundImageRender = {},
    description = {
        text = "Create and customize your own kit for the Custom Kit LTM!",
        overridePlayMenuDescription = true
    },
    eventText = "🚀 <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">Custom Kit Creator!</font> 🚀",
    teams = {
        {
            id = "1",
            maxPlayers = 1,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 1,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        }
    },
    queueSize = {
        min = 1,
        max = 1
    },
    maps = {
        {
            mapName = "tr_Range",
            weight = 1
        }
    },
    customTeamMatching = {
        ignorePlayFabTeamMatching = true
    },
    placeId = PlaceId.GAME_MICRO,
    game = GameType.CUSTOM_KIT_CREATOR,
    disabledFeatures = {
        disableTitan = true,
        disableEnchantTable = true,
        disableVoidInvasion = true
    }
}
t1[QueueType.HALLOWEEN_2025_EVENT_PVE] = {
    title = "Arachne's Lair",
    noKits = true,
    disableRecalling = true,
    disabled = true,
    disableMatchStatsProgression = true,
    disableSpectatePlatform = true,
    ignoreBoundaryDamage = true,
    disableFreecam = true,
    skipMatchStartEvent = true,
    backgroundImageRender = { BedwarsImageId.SPIDER_QUEEN_ICON },
    helperIcons = {
        text = {
            { "⏰", "Limited Time Mode" },
            {
                "🔑",
                "Requires 1 " .. KeyMeta[KeyType.HALLOWEEN_LTM].name
            }
        }
    },
    eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">Spooky!</font>",
    placeId = PlaceId.GAME,
    game = GameType.HALLOWEEN_2025_EVENT_PVE,
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Explorers",
            colorHex = TeamColorHex.lightBlue
        }
    },
    maps = {},
    queueSize = {
        min = 1,
        max = 4
    },
    hudWidgets = {},
    disableInCustom = not PlaceUtil.isStaging(),
    disabledFeatures = {
        disableEnchantTable = true,
        disableTitan = true,
        disableBedPlating = true,
        disableDiamondGuardians = true,
        disableGenerators = true,
        disableVoidInvasion = true
    },
    requiredKeys = {
        {
            amount = 1,
            partyLeaderOnly = true,
            keyType = KeyType.HALLOWEEN_LTM
        }
    },
    scene = { SceneKey.HALLOWEEN_2024_STAGE_1 },
    customTeamMatching = {
        ignorePlayFabTeamMatching = true
    }
}
t1[QueueType.OVERPOWERED] = {
    disabled = true,
    kitModelPreloadTime = 10,
    title = "Hyper Kits (Squads)",
    disableMatchStatsProgression = true,
    enablePregameVoting = true,
    respawnTimerMultiplier = 0.7,
    enableTeamCrates = true,
    matchStartTime = RunService:IsStudio() and 25 or 50,
    backgroundImageRender = { images.queue.backgrounds.queue_overpowered_background_render },
    description = {
        text = "EVERYTHING is faster and overpowered! Item and abilities recharge super quick for nonstop action in this chaotic mode!"
    },
    eventText = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\"><b>POPULAR!!</b></font>",
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 4,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        },
        {
            id = "3",
            maxPlayers = 4,
            displayName = "Pink",
            colorHex = TeamColorHex.pink
        },
        {
            id = "4",
            maxPlayers = 4,
            displayName = "Yellow",
            colorHex = TeamColorHex.yellow
        }
    },
    maps = Maps[MapType.BEDWARS_SQUADS],
    queueSize = {
        min = 1,
        max = 4
    },
    bedwars = {
        reconnectEnabled = true,
        firstSpawnItems = {
            {
                ItemType.MULTI_BREAK_TOOL,
                1
            }
        },
        respawnItems = {
            {
                ItemType.MULTI_BREAK_TOOL,
                1
            }
        },
        disableSpecificStarterItems = {
            ItemType.WOOD_PICKAXE,
            ItemType.WOOD_AXE,
            ItemType.SHEARS
        }
    },
    placeId = PlaceId.GAME,
    game = GameType.OVERPOWERED,
    hudWidgets = { GameHudWidget.BEDS },
    playfabMatchMakingRules = {
        partyLevel = true
    },
    oreBlockOverrides = {
        initialSpawnCount = 4,
        spawnInterval = 120,
        diamondChances = {
            { 3, 0.3 },
            { 480, 0.6 },
            { 780, 0.8 }
        },
        emeraldChances = {
            { 3, 0.25 },
            { 480, 0.5 },
            { 780, 0.7 }
        }
    },
    eventTimeOverrides = {
        diamondGuardians = { 60, 180, 360 },
        titan = {
            initialSpawnTime = 360,
            timeBetweenSpawns = 180
        }
    },
    shopPriceModifiers = {
        roundingMethod = "down",
        canGoToZero = false,
        ironMultiplier = RunService:IsStudio() and 0.1 or 0.75
    },
    oreGeneratorResourceSplitRatioOverrides = {
        [ItemType.IRON] = {
            splitRatio = 0.7
        }
    },
    startingTeamUpgrades = {
        {
            TeamUpgrade.TEAM_GENERATOR,
            3
        },
        {
            TeamUpgrade.DIAMOND_GENERATOR,
            1
        }
    }
}
t1[QueueType.SUMMER_WARS] = {
    title = "Summer Wars (Squads)",
    noKits = true,
    disableLeaderboardProgression = true,
    disableMatchStatsProgression = true,
    disabled = true,
    backgroundImageRender = { images.queue.backgrounds.queue_summer_wars_background_render },
    description = {
        text = "Summer-themed sqauds match with water guns and inflatable beds"
    },
    helperIcons = {
        text = { { "⏰", "Limited Time Mode" } }
    },
    eventText = "🔫 <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">LIMITED TIME MODE!</font> 🔫",
    teams = {
        {
            id = "1",
            maxPlayers = 4,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 4,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        },
        {
            id = "3",
            maxPlayers = 4,
            displayName = "Pink",
            colorHex = TeamColorHex.pink
        },
        {
            id = "4",
            maxPlayers = 4,
            displayName = "Yellow",
            colorHex = TeamColorHex.yellow
        }
    },
    maps = Maps[MapType.SUMMER_WARS],
    hudWidgets = { GameHudWidget.BEDS },
    queueSize = {
        min = 1,
        max = 4
    },
    bedwars = {
        reconnectEnabled = false,
        disableGiveStarterItems = true,
        disableSpecificStarterItems = {
            ItemType.WOOD_SWORD,
            ItemType.WOOD_PICKAXE,
            ItemType.WOOD_AXE,
            ItemType.SHEARS
        }
    },
    game = GameType.SUMMER_WARS,
    placeId = PlaceId.GAME,
    disableInCustom = not PlaceUtil.isStaging(),
    disabledFeatures = {
        disableVoidInvasion = true,
        disableDiamondGuardians = true,
        disableEnchantTable = true,
        disableGenerators = true,
        disableHealthRegen = true,
        disableMajorWeatherEvents = true,
        disablePassiveWeatherEffects = true,
        disableTeamBuff = true,
        disableBedPlating = true,
        disableTitan = true,
        disableMapBlockRegen = true
    }
}
t1[QueueType.BLITZ_RANKED_ONE_IN_THE_CHAMBER] = {
    customEloUpdates = true,
    title = "Ranked Blitz: One In The Chamber",
    endTime = 1789164000,
    disabled = true,
    killBounties = false,
    disableBlockPlace = true,
    disableLeaderboardProgression = true,
    ignoreBoundaryDamage = true,
    disableKillEffects = true,
    disableRecalling = true,
    noKits = true,
    disableInCustom = true,
    disableMatchStatsProgression = true,
    disableCharacterReset = true,
    playerLevelReq = 20,
    icon = images.queue.icons.one_in_the_chamber_game_icon,
    backgroundImageRender = { images.queue.backgrounds.queue_blitz_ranked_one_in_the_chamber_background_render },
    description = {
        text = "One arrow, one shot! Miss and use your sword—get a kill to earn another. Most points wins!"
    },
    helperIcons = {
        text = { { "⚡", "Blitz Ranked" } }
    },
    eventText = "⚡ <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">BLITZ RANKED MODE!</font> ⚡",
    teams = {
        {
            id = "1",
            maxPlayers = 1,
            displayName = "Blue Alpha",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 1,
            displayName = "Red Alpha",
            colorHex = TeamColorHex.red
        },
        {
            id = "3",
            maxPlayers = 1,
            displayName = "Green Alpha",
            colorHex = TeamColorHex.green
        },
        {
            id = "4",
            maxPlayers = 1,
            displayName = "Yellow Alpha",
            colorHex = TeamColorHex.yellow
        },
        {
            id = "5",
            maxPlayers = 1,
            displayName = "Orange Alpha",
            colorHex = TeamColorHex.orange
        },
        {
            id = "6",
            maxPlayers = 1,
            displayName = "Pink Alpha",
            colorHex = TeamColorHex.pink
        },
        {
            id = "7",
            maxPlayers = 1,
            displayName = "Cyan Alpha",
            colorHex = TeamColorHex.cyan
        },
        {
            id = "8",
            maxPlayers = 1,
            displayName = "Purple Alpha",
            colorHex = TeamColorHex.purple
        },
        {
            id = "9",
            maxPlayers = 1,
            displayName = "Blue Beta",
            colorHex = TeamColorHex.lightBlue + 10
        },
        {
            id = "10",
            maxPlayers = 1,
            displayName = "Red Beta",
            colorHex = TeamColorHex.red + 10
        },
        {
            id = "11",
            maxPlayers = 1,
            displayName = "Green Beta",
            colorHex = TeamColorHex.green + 10
        },
        {
            id = "12",
            maxPlayers = 1,
            displayName = "Yellow Beta",
            colorHex = TeamColorHex.yellow + 10
        },
        {
            id = "13",
            maxPlayers = 1,
            displayName = "Orange Beta",
            colorHex = TeamColorHex.orange + 10
        },
        {
            id = "14",
            maxPlayers = 1,
            displayName = "Pink Beta",
            colorHex = TeamColorHex.pink + 10
        }
    },
    queueSize = {
        min = 1,
        max = 1
    },
    maps = Maps[MapType.ONE_IN_THE_CHAMBER],
    customTeamMatching = {
        ignorePlayFabTeamMatching = true
    },
    placeId = PlaceId.GAME,
    game = GameType.ONE_IN_THE_CHAMBER,
    disabledFeatures = {
        disableTitan = true,
        disableEnchantTable = true,
        disableVoidInvasion = true,
        disablePassiveWeatherEffects = true,
        disableMajorWeatherEvents = true
    }
}
t1[QueueType.BLITZ_RANKED_TO2] = {
    kitModelPreloadTime = 10,
    matchStartTime = 25,
    title = "Ranked Blitz: BedWars (Doubles)",
    endTime = 1790978400,
    disabled = true,
    disabledMessage = "DISABLED",
    enablePregameVoting = false,
    killBounties = true,
    bedInvulnerabilityDuration = 20,
    disableInCustom = true,
    playerLevelReq = 20,
    disableFreecam = true,
    forceKitSkins = true,
    disableGeneratorWhenTeamIsEliminated = true,
    helperIcons = {
        text = { { "⚡", "Blitz Ranked" } }
    },
    eventText = "⚡ <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">BLITZ RANKED MODE!</font> ⚡",
    backgroundImageRender = { images.queue.backgrounds.queue_bedwars_to2_background_render },
    teams = {
        {
            id = "1",
            maxPlayers = 2,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 2,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        },
        {
            id = "3",
            maxPlayers = 2,
            displayName = "Pink",
            colorHex = TeamColorHex.pink
        },
        {
            id = "4",
            maxPlayers = 2,
            displayName = "Yellow",
            colorHex = TeamColorHex.yellow
        },
        {
            id = "5",
            maxPlayers = 2,
            displayName = "Brown",
            colorHex = TeamColorHex.brown
        },
        {
            id = "6",
            maxPlayers = 2,
            displayName = "White",
            colorHex = TeamColorHex.white
        },
        {
            id = "7",
            maxPlayers = 2,
            displayName = "Cyan",
            colorHex = TeamColorHex.cyan
        },
        {
            id = "8",
            maxPlayers = 2,
            displayName = "Purple",
            colorHex = TeamColorHex.purple
        }
    },
    maps = Maps[MapType.BEDWARS_DOUBLES],
    queueSize = {
        min = 1,
        max = 2
    },
    bedwars = {
        reconnectEnabled = true
    },
    placeId = PlaceId.GAME,
    game = GameType.BEDWARS,
    glickoCategory = GlickoCategory.NORMALS,
    hudWidgets = { GameHudWidget.BEDS },
    teamGenSpeedMultipliers = {
        diamond = 0.5
    },
    revealEnemies = {
        revealTeamOnBedBreak = {
            enabled = true,
            delaySec = 60
        }
    },
    disabledFeatures = {
        disableTeamBuff = true,
        disableMajorWeatherEvents = true
    },
    blockDecay = {
        enabled = true,
        startTime = 1020,
        timeToFinish = 480
    },
    ltmCustomConfigs = {
        deathMatchStartTime = 900
    },
    queueDodgeConfig = QueueDodgePenaltyType.RANKED,
    matchValidator = {
        reqPlayersPerTeamPercentile = 0.4
    }
}
t1[QueueType.BLITZ_RANKED_DUELS] = {
    kitModelPreloadTime = 10,
    matchStartTime = 25,
    title = "Ranked Blitz: Duels (2v2)",
    endTime = 1795820400,
    forceKitSkins = true,
    disabled = false,
    disableLimitedTimeItems = true,
    disableInCustom = true,
    killBounties = true,
    playerLevelReq = 20,
    partyEloFunction = "max",
    helperIcons = {
        text = { { "⚡", "Blitz Ranked" } }
    },
    eventText = "⚡ <font color=\"" .. ColorUtil.richTextColor(Theme.mcPink) .. "\">BLITZ RANKED MODE!</font> ⚡",
    backgroundImageRender = { images.queue.backgrounds.queue_bedwars_duels_background_render },
    teams = {
        {
            id = "1",
            maxPlayers = 2,
            displayName = "Blue",
            colorHex = TeamColorHex.lightBlue
        },
        {
            id = "2",
            maxPlayers = 2,
            displayName = "Orange",
            colorHex = TeamColorHex.orange
        }
    },
    maps = Maps[MapType.BEDWARS_DUELS],
    queueSize = {
        min = 1,
        max = 2
    },
    bedwars = {
        reconnectEnabled = true
    },
    revealEnemies = {
        revealTeamOnBedBreak = {
            enabled = true,
            delaySec = 60
        }
    },
    disabledFeatures = {
        disableBedPlating = true,
        disableTeamBuff = true,
        disableMajorWeatherEvents = true
    },
    placeId = PlaceId.GAME_MICRO,
    game = GameType.BEDWARS,
    glickoCategory = GlickoCategory.DUELS,
    hudWidgets = { GameHudWidget.BEDS },
    globalGenSpeedMultipliers = {
        all = 2
    },
    queueDodgeConfig = QueueDodgePenaltyType.RANKED,
    matchValidator = {
        timeTillLastValidate = 45,
        reqPlayersPerTeamPercentile = 0.6
    }
}

return {
    getQueueMeta = function(p1) -- getQueueMeta | line: 4888
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    QueueMeta = t1
}
