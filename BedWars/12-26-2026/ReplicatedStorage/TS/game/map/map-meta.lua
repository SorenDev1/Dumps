-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local getMapAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-assets").getMapAsset
local MapType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-type").MapType
local t1 = {
    OldAirship = {},
    OldCheckmate = {},
    OldFactory = {},
    OldForest = {},
    OldSandTemple = {},
    DuneFortress = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapDuneFortress_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        }
    },
    Arena = {
        mapImage = {
            [MapType.PVP_ARENA] = getMapAsset("MapArena_pvpArena")
        }
    },
    SteamPunk = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSteamPunk_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "Skyliertz" }
        }
    },
    EnchantedForest = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapEnchantedForest_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapEnchantedForest_duels"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapEnchantedForest_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.VoidSky
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "OuterDaily", "som3t8ing" },
            [MapType.BEDWARS_DUELS] = { "dust4wes", "Thyst" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes", "Asoliux" }
        }
    },
    SecretGardens = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSecretGardens_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        lights = {},
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "helperoy " }
        }
    },
    Sanctuary = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSanctuary_duels"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSanctuary_to5"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapSanctuaryV2_to30"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSanctuary_to4")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DUELS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            },
            [MapType.BEDWARS_FIVE_VS_FIVE] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = {
                preset = EnvironmentPreset.Forest
            }
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux", "Thyst", "some3t8ing" },
            [MapType.BEDWARS_DUELS] = { "YoRylan", "OuterDaily", "DV_Vector" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OuterDaily", "FireFlame" },
            [MapType.BEDWARS_SQUADS] = { "Zephrus" }
        }
    },
    SilentShrine = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapSanctuary_to30")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "Guavacado" }
        }
    },
    SanctuaryWinter = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSanctuary_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Mine = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapMine_to2")
        }
    },
    AtlanticTemple = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAtlanticTemple_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAtlanticTemple_to4")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets", "Rascal" }
        }
    },
    Darkholm = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapDarkholm_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapDarkholm_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OrionYeets" }
        }
    },
    DesertStorm = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapDesertStorm_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        }
    },
    DesertOasis = {
        disableDodoBirds = true,
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapDesertOasis_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapDesertOasis_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapDesertOasis_to5"),
            [MapType.SKYWARS] = getMapAsset("MapDesertOasis_sw"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapDesertOasis_to30")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "som3t8ing", "OuterDaily", "Thyst", "OrionYeets" },
            [MapType.SKYWARS] = { "OrionYeets" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "OrionYeets" }
        }
    },
    SkullIsland = {
        enableGoldShop = true,
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSkullIsland_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSkullIsland_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSkullIsland_duels"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapSkullIsland_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "antphm", "som3t8ing", "Beethelagguy", "Peterphm62" }
        }
    },
    Bastion = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapBastion_to5")
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux", "Thyst" }
        }
    },
    Sanctum = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSanctum_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSanctum_to4")
        }
    },
    SanctumHW = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSanctum-HW_to4")
        }
    },
    Nordic = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapNordic_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapNordic_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapNordic_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapNordic_duels")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                disablePassiveWeatherEffects = true,
                preset = EnvironmentPreset.Forest
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux", "yhpro1230", "dust4wes", "som3t8ing" }
        }
    },
    SpookyNordic = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapNordic_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapNordic_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapNordic_duels")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                disablePassiveWeatherEffects = true,
                preset = EnvironmentPreset.Forest
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily" }
        }
    },
    NordicSnowy = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapNordic_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapNordic_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapNordicSnowy_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OrionYeets" },
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" },
            [MapType.BEDWARS_DUELS] = { "OrionYeets" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DUELS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Winter
            }
        }
    },
    NordicHalloween = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapNordicHalloween_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OrionYeets" }
        }
    },
    FountainPeaks = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFountainPeaks_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFountainPeaks_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapFountainPeaks_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "Thyst", "Asoliux", "som3t8ing" }
        }
    },
    Farmland = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFarmland_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFarmland_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapFarmland_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapFarmland_duels")
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "GorillaWithASuit" },
            [MapType.BEDWARS_DOUBLES] = { "GorillaWithASuit" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DOUBLES] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            }
        }
    },
    DesertShrine = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapDesertShrine_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapDesertShrine_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapDesertShrine_to5"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapDesertShrine_to30"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapDesertShrine_duels"),
            [MapType.SKYWARS] = getMapAsset("MapDesertShrine_sw")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "Asoliux", "dust4wes" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux", "Thyst" }
        }
    },
    Creek = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCreek_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCreek_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapCreek_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "YoRylan", "DV_Vector", "OuterDaily" }
        }
    },
    HauntedCreek = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHauntedCreek_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    Reef = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapReef_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapReef_to2"),
            [MapType.SKYWARS] = getMapAsset("MapReef_sw")
        },
        credits = {
            [MapType.SKYWARS] = { "OrionYeets" }
        }
    },
    AtlanticRuins = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAtlanticRuins_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAtlanticRuins_to2")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "Thyst", "som3t8ing", "Rascal" }
        }
    },
    CobblestoneGardens = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCobblestoneGardens_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCobblestoneGardens_to2"),
            [MapType.SKYWARS] = getMapAsset("MapCobblestoneGardens_sw")
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "hamed_burger", "Asoliux", "Thyst", "flare" }
        }
    },
    Voidlands = {
        disableGolemBoss = true,
        disableMonarchBoss = true,
        disableDiamondGuards = true,
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapVoidlands_to30"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapVoidlands_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapVoidlands_duels"),
            [MapType.GUN_GAME] = getMapAsset("MapVoidlands_gg")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.VoidSky
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OuterDaily", "dust4wes", "FireFlame" },
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "FireFlame" },
            [MapType.GUN_GAME] = { "OuterDaily" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OuterDaily" }
        }
    },
    Sandbox = {
        disableOres = true,
        disableGolemBoss = true,
        disableMonarchBoss = true,
        disableDiamondGuards = true,
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSandbox_to4")
        }
    },
    Aztec = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAztec_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapAztec_to30"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAztec_to2"),
            [MapType.INFECTED] = getMapAsset("MapAztec_infected")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "Thyst", "Asoliux" }
        }
    },
    AztecV2 = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAztecV2_to4")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "Lord_Rascal", "dust4wes" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            }
        }
    },
    AztecRuins = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAztecRuins_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapAztec_to30"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAztec_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal" }
        }
    },
    AztecWinter = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAztec_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapAztec_to30"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAztec_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OrionYeets" }
        }
    },
    AztecHalloween = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAztecHalloween_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapAztecHalloween_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OrionYeets" },
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OrionYeets" }
        }
    },
    Blossom = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapBlossom_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapBlossom_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapBlossom_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapBlossom_duels"),
            [MapType.SKYWARS] = getMapAsset("MapBlossom_sw"),
            [MapType.GUN_GAME] = getMapAsset("MapBlossom_gg"),
            [MapType.BRIDGE_DUEL] = getMapAsset("MapBlossom_bridgeDuel")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "dust4wes", "OuterDaily" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "dust4wes" },
            [MapType.GUN_GAME] = { "OuterDaily", "som3t8ing" },
            [MapType.SKYWARS] = { "OrionYeets" }
        }
    },
    OniTemple = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapOni-Temple_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapOni-Temple_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapBlossom_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapBlossom_duels"),
            [MapType.SKYWARS] = getMapAsset("MapBlossom_sw")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "dust4wes", "OuterDaily" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "dust4wes" },
            [MapType.GUN_GAME] = { "OuterDaily", "som3t8ing" },
            [MapType.SKYWARS] = { "OrionYeets" }
        }
    },
    BlossomWinter = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapBlossom_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapBlossom_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapBlossom_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapBlossom_duels"),
            [MapType.SKYWARS] = getMapAsset("MapBlossom_sw")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Forest = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapForest_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapForest_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets", "Rascal" },
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "Rascal" }
        }
    },
    AutumnForest = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAutumnForest_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets", "Rascal" },
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "Rascal" }
        }
    },
    ForestHalloween = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapForestHalloween_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapForestHalloween_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OrionYeets" },
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" }
        }
    },
    Park = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapPark_to2")
        }
    },
    Western = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWestern_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapWestern_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing" },
            [MapType.BEDWARS_DOUBLES] = { "OuterDaily" }
        }
    },
    Autumn = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAutumn_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapAutumnV2_duels")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DOUBLES] = {
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            },
            [MapType.BEDWARS_DUELS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            }
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "OuterDaily" },
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "som3t8ing" }
        }
    },
    AutumnV2 = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapAutumnV2_duels")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "som3t8ing" }
        }
    },
    Pinewood = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapPinewood_sw"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapPinewood_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPinewood_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "OuterDaily", "som3t8ing" }
        }
    },
    Pinefall = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPinefall_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapPinefall_to2"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapPinefall_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal", "OuterDaily", "som3t8ing" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes", "OuterDaily" }
        }
    },
    Pinedawn = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPinedawn_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapPinedawn_to2"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapPinefall_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal", "OuterDaily", "som3t8ing" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes", "OuterDaily" }
        }
    },
    Fairgreen = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFairgreen_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFairgreen_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "Lord_Rascal", "Koshabi" },
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal", "Koshabi" }
        }
    },
    Spookgreen = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSpookgreen_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSpookgreen_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "Lord_Rascal", "Koshabi" },
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal", "Koshabi" }
        }
    },
    PinefallHalloween = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPinefallHalloween_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OrionYeets" },
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" },
            [MapType.BEDWARS_DUELS] = { "OrionYeets" }
        }
    },
    Candyland = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapCandyland_duels"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCandyland_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCandyland_to5")
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "GorillaWithASuit" },
            [MapType.BEDWARS_DUELS] = { "GorillaWithASuit" }
        }
    },
    Castle = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapCastle_oitc"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapCastle_to30"),
            [MapType.SKULL_DROP] = getMapAsset("MapCastle_sd")
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OuterDaily", "som3t8ing" }
        }
    },
    CastleWinter = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapCastle_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Campsite = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapCampsite_to30")
        }
    },
    Construction = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapConstruction_to4"),
            [MapType.INFECTED] = getMapAsset("MapConstruction_infected")
        }
    },
    Factory = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFactory_to4")
        }
    },
    Catacombs = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapCatacombs_oitc"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCatacombs_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.ONE_IN_THE_CHAMBER] = { "Lord_Rascal" }
        }
    },
    Runekeep = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapRunekeep_oitc")
        },
        credits = {
            [MapType.ONE_IN_THE_CHAMBER] = { "Lord_Rascal" }
        }
    },
    Ridgepath = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapRidgepath_oitc")
        },
        credits = {
            [MapType.ONE_IN_THE_CHAMBER] = { "Lord_Rascal" }
        }
    },
    Glacier = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapGlacier_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGlacier_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapGlacier_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGlacier_duels"),
            [MapType.GUN_GAME] = getMapAsset("MapGlacier_gg")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DUELS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Winter
            }
        },
        lighting = {
            Brightness = 2
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "dust4wes", "Asoliux" },
            [MapType.BEDWARS_DUELS] = { "som3t8ing" },
            [MapType.GUN_GAME] = { "SimplyPanda", "Thyst", "OuterDaily" }
        }
    },
    GlacialFort = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGlacialFort_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapGlacialFort_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    ForestCamp = {
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Rascal", "Thyst", "som3t8ing" }
        }
    },
    Sandstorm = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSandstorm_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        lighting = {
            Brightness = 2.2
        }
    },
    SandyCove = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapSandyCove_sw")
        }
    },
    SpiritBlossom = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSpiritBlossom_to4")
        }
    },
    Dome = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapDome_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapDome_to2")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Lord_Rascal", "OuterDaily", "som3t8ing" }
        },
        lighting = {
            Brightness = 2.6
        }
    },
    SandTemple = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSandTemple_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSandTemple_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSandTemple_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSandTemple_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "Lord_Rascal", "som3t8ing" },
            [MapType.BEDWARS_SQUADS] = { "lord_Rascal", "som3t8ing", "dust4wes", "Asoliux" }
        },
        lighting = {
            Brightness = 2.2
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DOUBLES] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Desert
            },
            [MapType.BEDWARS_SQUADS] = {
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Desert
            }
        }
    },
    Volcano = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapVolcano_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapVolcano_to2"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapVolcano_to30")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Rain
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                disablePassiveWeatherEffects = false,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Rain
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "Lord_Rascal" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "OuterDaily" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "SimplyPanda", "OuterDaily", "som3t8ing" }
        }
    },
    Egypt = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapEgypt_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        }
    },
    Farm = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFarm_to2")
        }
    },
    ShipsAhoy = {
        enableGoldShopByMapType = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = true
        },
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapShipsAhoy_to30"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapShipsAhoy_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "SimplyPanda", "OuterDaily" }
        }
    },
    Spring = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapSpring_to30")
        }
    },
    TeaTime = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapTeaTime_to2")
        }
    },
    Airship = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAirship_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        }
    },
    MegaPlains = {
        mapImage = {
            [MapType.ROYALE] = getMapAsset("MapMegaPlains_royale")
        }
    },
    Gorge = {
        mapImage = {
            [MapType.ROYALE] = getMapAsset("MapGorge_royale")
        }
    },
    MegaTundra = {
        mapImage = {
            [MapType.ROYALE] = getMapAsset("MapMegaTundra_royale")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Launch = {
        lighting = {
            Brightness = 2.2
        }
    },
    Christmas = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapChristmas_to30")
        },
        lighting = {
            Brightness = 1
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Winter
            }
        }
    },
    ChristmasSquare = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapChristmasSquare_to4")
        },
        lighting = {
            Brightness = 1
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Winter
            }
        }
    },
    Bank = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapBank_to4")
        },
        defaultEnvironment = {
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "dust4wes", "OuterDaily", "yhpro1230" }
        }
    },
    Bayou = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapBayou_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapBayou_to4")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "Rascal", "Asoliux" },
            [MapType.BEDWARS_SQUADS] = { "Rascal", "Asoliux" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                preset = EnvironmentPreset.Rain
            }
        }
    },
    Citadel = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCitadel_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCitadel_to2")
        }
    },
    CitadelTowers = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCitadelTowers_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCitadelTowers_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCitadelTowers_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "som3t8ing", "Thyst" }
        }
    },
    SpookyTowers = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSpookyTowers_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCitadel_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = {
                preset = EnvironmentPreset.Night
            }
        }
    },
    Crypt = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCrypt_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCrypt_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    FootballField = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFootballField_to4")
        }
    },
    Highschool = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHighschool_to4")
        }
    },
    Irongate = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapIrongate_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapIrongate_to4")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes" }
        }
    },
    SkyTemple = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSkyTemple_to5"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSkyTemple_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSkyTemple_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSkyTemple_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "OuterDaily", "SimplyPanda", "FireFlame", "YoAyyStar", "som3t8ing" },
            [MapType.BEDWARS_SQUADS] = { "OuterDaily", "FireFlame" },
            [MapType.BEDWARS_DOUBLES] = { "OuterDaily", "FireFlame" },
            [MapType.BEDWARS_DUELS] = { "FireFlame" }
        }
    },
    Lighthouse = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapLighthouse_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "Trollman_6579", "som3t8ing", "OuterDaily" }
        }
    },
    MilitaryBase = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapMilitaryBase_to4")
        }
    },
    MiniGolf = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapMiniGolf_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapMiniGolf_to2")
        }
    },
    Mystic = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapMystic_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapMystic_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapMystic_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "som3t8ing", "OuterDaily", "YoRylan" }
        }
    },
    SpookyMystic = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapMystic_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapMystic_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapMystic_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "som3t8ing", "OuterDaily", "YoRylan" }
        }
    },
    Oriental = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapOriental_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapOriental_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapOriental_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "som3t8ing", "Rascal", "darkhold2000", "Asoliux" }
        }
    },
    Pond = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPond_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapPond_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing" }
        }
    },
    HauntedPond = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHauntedPond_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing" }
        }
    },
    Quarry = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapQuarry_to4")
        }
    },
    Shrine = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapShrine_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapShrine_to2")
        }
    },
    Swamp = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSwamp_to4"),
            [MapType.SKYWARS] = getMapAsset("MapSwamp_sw"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSwamp_duels"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSwamp_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing" },
            [MapType.SKYWARS] = { "OrionYeets" },
            [MapType.BEDWARS_DUELS] = { "OrionYeets", "OuterDaily" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing" }
        }
    },
    Windfall = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWindfall_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapWindfall_to2")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OuterDaily" }
        }
    },
    Coast = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCoast_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCoast_to2"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapCoast_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OuterDaily", "dust4wes" }
        }
    },
    HoneyFalls = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHoneyFalls_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapHoneyFalls_to30")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "som3t8ing" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes" },
            [MapType.LASSO_WARS] = { "dust4wes" }
        }
    },
    VoidInvasion = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapVoidInvasion_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.VoidSky
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "som3t8ing" }
        }
    },
    SlimeInvasion = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSlime-Invasion_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.VoidSky
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "som3t8ing" }
        }
    },
    CoastalFront = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCoastalFront_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "dust4wes", "OuterDaily" }
        }
    },
    AquaticBase = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapAquatic_to2")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "dust4wes" }
        }
    },
    Grotto = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapGrotto_to2")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DOUBLES] = {
                preset = EnvironmentPreset.Rain
            }
        }
    },
    Colosseum = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapColosseum_to4")
        }
    },
    Fortress = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapFortress_to30")
        }
    },
    FortressWinter = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapFortress_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    Reservoir = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapReservoir_to30")
        }
    },
    RabbitsField = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapRabbitsField_to30")
        }
    },
    BambooGarden = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapBambooGarden_sw")
        }
    },
    Bloom = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapBloom_duels"),
            [MapType.SKYWARS] = getMapAsset("MapBloom_sw"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapBloom_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapBloom_to30"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapBloom_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily", "dust4wes" },
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "OrionYeets" },
            [MapType.BEDWARS_DOUBLES] = { "dust4wes", "OuterDaily" }
        }
    },
    Cistern = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapCistern_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapCistern_sw4")
        }
    },
    Coliseum = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapColiseum_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.None
        }
    },
    Glade = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapGlade_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapGlade_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGlade_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        }
    },
    GrimGlade = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGrimGlade_duels"),
            [MapType.SKYWARS] = getMapAsset("MapGrimGlade_sw")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.SKYWARS] = { "OrionYeets" }
        }
    },
    GladeWinter = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapGlade_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapGlade_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGlade_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Tundra = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapTundra_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapTundra_sw4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Volatile = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapVolatile_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapVolatile_sw4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapVolatile_duels"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapVolatile_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapVolatile_to5"),
            [MapType.GUN_GAME] = getMapAsset("MapVolatile_gg")
        },
        credits = {
            [MapType.GUN_GAME] = { "SimplyPanda", "OuterDaily" },
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "YoRylan" },
            [MapType.BEDWARS_DUELS] = { "Asoliux" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Rascal", "OrionYeets" },
            [MapType.INFECTED] = { "yhpro1230", "dust4wes", "som3t8ing", "OuterDaily" }
        }
    },
    VolatileWastelands = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapVolatileWastelands_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "som3t8ing", "yhpro1230", "dust4wes" }
        }
    },
    Wasteland = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapWasteland_sw"),
            [MapType.SKYWARS_SQUADS] = getMapAsset("MapWasteland_sw4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        }
    },
    Mineshaft = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapMineshaft_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "dust4wes" }
        }
    },
    Plaza = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapPlaza_to2")
        }
    },
    Canyon = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapCanyon_duels"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCanyon_to2"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCanyon_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OrionYeets" }
        }
    },
    GoldRush = {
        enableGoldShop = true,
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGoldRush_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "Thyst" }
        }
    },
    Fusion = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFusion_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "Thyst", "Asoliux" }
        }
    },
    Ruins = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapRuins_oitc"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapRuins_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapRuins_duels"),
            [MapType.GUN_GAME] = getMapAsset("MapRuins_gg"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapRuins_to2")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                preset = EnvironmentPreset.Rain
            },
            [MapType.BEDWARS_DOUBLES] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Rain
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OuterDaily" },
            [MapType.BEDWARS_DUELS] = { "Rascal" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "OuterDaily" }
        }
    },
    RuinsV2 = {
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "som3t8ing", "OuterDaily" }
        }
    },
    GrimRuins = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapRuins_oitc"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGrim-Ruins_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapRuins_duels"),
            [MapType.GUN_GAME] = getMapAsset("MapRuins_gg"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapRuins_to2")
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                preset = EnvironmentPreset.Night
            },
            [MapType.BEDWARS_DUELS] = {
                preset = EnvironmentPreset.Night
            }
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OuterDaily", "Asoliux", "Thyst" },
            [MapType.BEDWARS_DUELS] = { "Rascal" },
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "OuterDaily" }
        }
    },
    Harbour = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapHarbour_gg")
        }
    },
    Hydroplant = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapHydroplant_gg")
        }
    },
    Siege = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapSiege_gg")
        }
    },
    SpookySiege = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapSiege_gg")
        }
    },
    Treetop = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapTreetop_gg")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        }
    },
    TreetopPark = {},
    AutumnTreetop = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapTreetop_gg")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        }
    },
    Industry = {
        mapImage = {
            [MapType.INFECTED] = getMapAsset("MapIndustry_infected")
        }
    },
    FrostSite = {
        mapImage = {
            [MapType.INFECTED] = getMapAsset("MapFrostSite_infected")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    PlaguedOutpost = {
        mapImage = {
            [MapType.INFECTED] = getMapAsset("MapPlaguedOutpost_infected")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.INFECTED] = { "dust4wes" }
        }
    },
    FrozenPond = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Frostbite = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    FestiveFalls = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFestiveFalls_to4"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapFestiveFalls_to30"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFestiveFalls_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    Festive = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Winter = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Iceberg = {
        mapImage = {
            [MapType.PVE] = getMapAsset("MapIceberg_pve")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Craglands = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCraglands_to4")
        }
    },
    GrandPass = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGrandPass_to4")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "FireFlame" }
        }
    },
    Grandpeak = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGrandpeak_duels"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapGrandpeak_to30"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGrandpeak_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "YoRylan", "OuterDaily", "Turtlemon_25" },
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "YoRylan" }
        }
    },
    Grimpeak = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGrandpeak_duels"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapGrandpeak_to30"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapGrandpeak_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Rain
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "YoRylan", "OuterDaily", "Turtlemon_25" },
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "YoRylan" }
        }
    },
    GrandpeakWinter = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapGrandpeak_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    KingdomGardens = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapKingdomGardens_to30")
        }
    },
    KingdomGardensWinter = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapKingdomGardens_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    IcyKingdom = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapIcy-Castle_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OuterDaily", "Thyst" }
        }
    },
    SandShrine = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSandShrine_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSandShrine_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        }
    },
    CherryHills = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCherryHills_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCherryHills_to5")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "YoRylan", "Asoliux" }
        }
    },
    Pagoda = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapPagoda_to30"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapPagoda_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPagoda_to4"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapPagoda_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "SimplyPanda" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "SimplyPanda", "Asoliux", "som3t8ing" },
            [MapType.BEDWARS_SQUADS] = { "SimplyPanda" },
            [MapType.BEDWARS_DUELS] = { "SimplyPanda", "OuterDaily" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "Lord_Rascal", "som3t8ing", "OuterDaily" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = {
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Forest
            }
        }
    },
    Seasonal = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSeasonal_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSeasonal_to2"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSeasonal_duels")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes", "som3t8ing" },
            [MapType.BEDWARS_DUELS] = { "hamed_burger", "Asoliux", "Thyst", "flareiea" }
        }
    },
    TreasureIsles = {},
    Treehouse = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapTreehouse_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        }
    },
    ChampionsValley = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapChampionsValley_to5")
        }
    },
    SpookyValley = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSpookyValley_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    ChampionsValleyWinter = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapChampionsValley_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    Summit = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSummit_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.None
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "OuterDaily", "som3t8ing" }
        }
    },
    Vineyard = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapVineyard_to2")
        }
    },
    SnowLodge = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSnowLodge_duels")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    SnowmanPark = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OrionYeets" },
            [MapType.SKYWARS] = { "OrionYeets" },
            [MapType.BEDWARS_DUELS] = { "OrionYeets" }
        },
        defaultEnvironmentByMapType = {
            [MapType.SKYWARS] = {
                applyOutsideBedwars = true,
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Winter
            }
        }
    },
    Underworld = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapUnderworld_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_SQUADS] = {
                preset = EnvironmentPreset.None
            }
        }
    },
    Workshop = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWorkshop_to4")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing" }
        }
    },
    CastleGrounds = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCastle-Grounds_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCastle-Grounds_to5")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Koshabi", "som3t8ing" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Koshabi", "som3t8ing", "OuterDaily" }
        }
    },
    Crystalmount = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapCrystalmount_to30"),
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapCrystalmount_oitc"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCrystalmount_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCrystalmount_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapCrystalmount_duels"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapCrystalmount_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.None
        },
        defaultEnvironmentByMapType = {
            [MapType.ONE_IN_THE_CHAMBER] = {
                preset = EnvironmentPreset.Cave
            }
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "Thyst", "Asoliux" },
            [MapType.BEDWARS_DOUBLES] = { "Thyst", "Asoliux" },
            [MapType.ONE_IN_THE_CHAMBER] = { "dust4wes" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "dust4wes", "som3t8ing" }
        }
    },
    ElderWoods = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapElderWoods_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing", "Asoliux" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux" }
        }
    },
    HauntedWoods = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapHauntedWoods_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Asoliux" }
        }
    },
    StoneFortress = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapStoneFortress_to5")
        }
    },
    Stonefield = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapStonefield_to4")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily", "dust4wes" }
        }
    },
    RedCliff = {
        enableGoldShop = true,
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapRedCliff_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OuterDaily", "som3t8ing" },
            [MapType.BEDWARS_DOUBLES] = { "OuterDaily", "som3t8ing" },
            [MapType.BEDWARS_DUELS] = { "OuterDaily" }
        }
    },
    CandyMountain = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapCandyMountain_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCandyMountain_to5")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing", "OuterDaily" }
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = {
                preset = EnvironmentPreset.None
            }
        }
    },
    SpiritValley = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSpiritValley_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "OuterDaily" }
        }
    },
    SpiritIsles = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSpiritIsles_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "OuterDaily", "som3t8ing" }
        }
    },
    SpiritRuins = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapSpiritRuins_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "dust4wes" }
        }
    },
    WinterForest = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapWinterForest_oitc"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapWinterForest_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWinterForest_to4"),
            [MapType.SKULL_DROP] = getMapAsset("MapWinterForest_sd")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "Asoliux", "Thyst", "som3t8ing" },
            [MapType.ONE_IN_THE_CHAMBER] = { "OuterDaily" }
        }
    },
    Palace = {
        mapImage = {
            [MapType.SKYWARS] = getMapAsset("MapPalace_sw")
        }
    },
    HauntedManor = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHauntedManor_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    HauntedMansion = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    SpookMansion = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSpookyMansion_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    Pumpkin = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPumpkin_to4")
        }
    },
    PumpkinManor = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        }
    },
    PumpkinPatch = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapPumpkinPatch_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapPumpkinPatch_to5"),
            [MapType.BEDWARS_DUELS] = getMapAsset("MapPumpkinPatch_duels"),
            [MapType.SKYWARS] = getMapAsset("MapPumpkinPatch_sw"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapPumpkinPatch_to30")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        credits = {
            [MapType.SKYWARS] = { "OrionYeets" },
            [MapType.BEDWARS_DUELS] = { "OrionYeets" },
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "OrionYeets" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "GorillaWithASuit" }
        }
    },
    HalloweenMap2025 = {
        description = "A spooky map for night time Halloween 2025 that evolves as the game progresses.",
        defaultEnvironment = {
            preset = EnvironmentPreset.Night
        },
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapHalloweenMap2025_to4")
        }
    },
    Mines = {
        mapImage = {
            [MapType.MINE_WARS] = getMapAsset("MapMines_mw")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Cave
        }
    },
    Shadowfall = {
        mapImage = {
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapShadowfall_oitc"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapShadowfall_to2"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapShadowfall_to5")
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "som3t8ing" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "som3t8ing", "Asoliux" }
        }
    },
    DesertedRuins = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapDesertedRuins_to30"),
            [MapType.ONE_IN_THE_CHAMBER] = getMapAsset("MapDesertedRuins_oitc")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Desert
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "yhpro1230", "Asoliux", "OuterDaily", "som3t8ing" },
            [MapType.ONE_IN_THE_CHAMBER] = { "yhpro1230", "dust4wes" }
        }
    },
    RockPools = {
        mapImage = {
            [MapType.SUMMER_WARS] = getMapAsset("MapRockPools_summerWars")
        },
        credits = {
            [MapType.SUMMER_WARS] = { "Lord_Rascal", "koshabi" }
        }
    },
    Seclude = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSeclude_to5")
        },
        credits = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "Lord_Rascal", "Koshabi", "Asoliux" }
        }
    },
    EmberWoods = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapEmberWoods_gg")
        },
        credits = {
            [MapType.GUN_GAME] = { "OuterDaily" }
        }
    },
    AbandonedCabin = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapAbandonedCabin_duels"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapAbandonedCabin_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Rain
        },
        defaultEnvironmentByMapType = {
            [MapType.BEDWARS_DUELS] = {
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Rain
            }
        }
    },
    Ironcliff = {
        mapImage = {
            [MapType.GUN_GAME] = getMapAsset("MapIroncliff_gg")
        },
        credits = {
            [MapType.GUN_GAME] = { "dust4wes" }
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Cave
        }
    },
    FarmlandV2 = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapFarmlandV2_to5"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFarmlandV2_to4")
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "som3t8ing" },
            [MapType.BEDWARS_FIVE_VS_FIVE] = { "som3t8ing", "dust4wes" }
        }
    },
    RabbitsPass = {
        mapImage = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapRabbitsPass_to30")
        },
        credits = {
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = { "Callum" }
        }
    },
    KingsCanyon = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapKingsCanyon_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.None
        }
    },
    MushroomMeadows = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapMushroomMeadows_to4")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        }
    },
    Desert = {
        mapImage = {
            [MapType.BRIDGE_DUEL] = getMapAsset("MapDesert_bridgeDuel")
        },
        defaultEnvironmentByMapType = {
            [MapType.BRIDGE_DUEL] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Desert
            }
        }
    },
    Dunes = {
        mapImage = {
            [MapType.BRIDGE_DUEL] = getMapAsset("MapDunes_bridgeDuel")
        },
        defaultEnvironmentByMapType = {
            [MapType.BRIDGE_DUEL] = {
                disablePassiveWeatherEffects = true,
                disableMajorWeatherEvents = true,
                preset = EnvironmentPreset.Desert
            }
        }
    },
    WinterRuins = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapWinterRuins_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        },
        defaultEnvironmentByMapType = {
            [MapType.GUN_GAME] = {
                applyOutsideBedwars = true,
                preset = EnvironmentPreset.WinterSky
            }
        }
    },
    FrozenSanctuary = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapFrozenSanctuary_duels"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapFrozenSanctuary_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    GrandIce = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapGrandIce_duels"),
            [MapType.BEDWARS_THIRTY_VS_THIRTY] = getMapAsset("MapGrandIce_to30")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    Jollymount = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapJollymount_duels"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapJollymount_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    MysticalChristmas = {
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    WinterBlossom = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapWinterBlossom_duels"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWinterBlossom_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapWinterBlossom_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    WinterPagoda = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapWinterPagoda_duels"),
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWinterPagoda_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapWinterPagoda_to5"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapWinterPagoda_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    IcedOut = {
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    ["Santa'sWorkshop"] = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSantasWorkshop_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSantasWorkshop_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    SnowyNordic = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapSnowyNordic_to4"),
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapSnowyNordic_to5"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapSnowyNordic_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    WinterAztec = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapWinterAztec_to4"),
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapWinterAztec_to2")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    FrostInvasion = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapFrostInvasion_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    CastleGroundsWinter = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapCastleGroundsWinter_to5")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    ChristmasValley = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapChristmasValley_to5")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    ShadowfallWinter = {
        mapImage = {
            [MapType.BEDWARS_FIVE_VS_FIVE] = getMapAsset("MapShadowfallWinter_to5")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    Range = {
        defaultEnvironment = {
            applyOutsideBedwars = true,
            preset = EnvironmentPreset.WinterSky
        }
    },
    Academy = {
        defaultEnvironment = {
            preset = EnvironmentPreset.WinterSky
        }
    },
    Wonderland = {
        mapImage = {
            [MapType.BRIDGE_DUEL] = getMapAsset("MapWonderland_bridgeDuel")
        },
        defaultEnvironment = {
            applyOutsideBedwars = true,
            preset = EnvironmentPreset.WinterSky
        }
    },
    FrozenForest = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapFrozenForest_duels")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Cave
        }
    },
    Rooftops = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapRooftops_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_SQUADS] = { "dust4wes" }
        }
    },
    Verdant = {
        defaultEnvironment = {
            preset = EnvironmentPreset.Forest
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "FireFlame" }
        }
    },
    FrostyWoods = {
        defaultEnvironment = {
            applyOutsideBedwars = true,
            preset = EnvironmentPreset.WinterSky
        }
    },
    AstralShrine = {
        mapImage = {
            [MapType.BEDWARS_SQUADS] = getMapAsset("MapAstralShrine_to4")
        },
        defaultEnvironment = {
            disablePassiveWeatherEffects = true,
            disableMajorWeatherEvents = true,
            preset = EnvironmentPreset.Winter
        }
    },
    FrostValley = {
        mapImage = {
            [MapType.BEDWARS_DUELS] = getMapAsset("MapFrostValley_duels")
        },
        credits = {
            [MapType.BEDWARS_DUELS] = { "SkyMathilde", "OuterDaily" }
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        }
    },
    FrostCastle = {
        mapImage = {
            [MapType.BEDWARS_DOUBLES] = getMapAsset("MapFrostCastle_to2")
        },
        defaultEnvironment = {
            preset = EnvironmentPreset.Winter
        },
        credits = {
            [MapType.BEDWARS_DOUBLES] = { "OuterDaily", "som3t8ing" }
        }
    }
}

return {
    getMapMeta = function(p1) -- getMapMeta | line: 2481
        -- upvalues: t1 (copy)
        local _ = string.split(p1, "_")
        local v1 = _[2]

        if v1 == "" or not v1 then
            return {}
        end

        local v3 = t1[string.gsub(v1, "-", "")]

        if not v3 then
            return nil
        end

        local defaultEnvironmentByMapType = v3.defaultEnvironmentByMapType

        if defaultEnvironmentByMapType ~= nil then
            defaultEnvironmentByMapType = defaultEnvironmentByMapType[_[1]]
        end

        if not defaultEnvironmentByMapType then
            return v3
        end

        local t2 = {}

        for v4, v5 in v3 do
            t2[v4] = v5
        end

        t2.defaultEnvironment = defaultEnvironmentByMapType

        return t2
    end,
    getMapType = function(p2) -- getMapType | line: 2510
        return string.split(p2, "_")[1]
    end,
    getMapName = function(p3) -- getMapName | line: 2513
        return string.split(p3, "_")[2]
    end
}
