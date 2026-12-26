-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-type")
local BedwarsMapType, DominationMapType, MapType = v1.BedwarsMapType, v1.DominationMapType, v1.MapType
local t1 = {
    [MapType.SKYWARS] = {
        {
            mapName = "sw_Reef",
            weight = 1
        },
        {
            mapName = "sw_Cistern",
            weight = 1
        },
        {
            mapName = "sw_Wasteland",
            weight = 1
        },
        {
            mapName = "sw_Volatile",
            weight = 1
        },
        {
            mapName = "sw_Tundra",
            weight = 1
        },
        {
            mapName = "sw_Bamboo-Garden",
            weight = 1
        },
        {
            mapName = "sw_Bloom",
            weight = 1
        },
        {
            mapName = "sw_Palace",
            weight = 1
        },
        {
            mapName = "sw_Sandy-Cove",
            weight = 1
        },
        {
            mapName = "sw_Pinewood",
            weight = 1
        },
        {
            mapName = "sw_Desert-Shrine",
            weight = 1
        },
        {
            mapName = "sw_Cobblestone-Gardens",
            weight = 1
        },
        {
            mapName = "sw_Blossom",
            weight = 1
        },
        {
            mapName = "sw_Swamp",
            weight = 1
        },
        {
            mapName = "sw_Glade",
            weight = 1
        },
        {
            mapName = "sw_Pumpkin-Patch",
            weight = 1
        },
        {
            mapName = "sw_Frosty-Woods",
            weight = 1
        },
        {
            mapName = "sw_Snowman-Park",
            weight = 1
        }
    },
    [MapType.SKYWARS_SQUADS] = {
        {
            mapName = "sw4_Wasteland",
            weight = 1
        },
        {
            mapName = "sw4_Volatile",
            weight = 1
        },
        {
            mapName = "sw4_Tundra",
            weight = 1
        },
        {
            mapName = "sw4_Glade",
            weight = 1
        },
        {
            mapName = "sw4_Cistern",
            weight = 1
        },
        {
            mapName = "sw4_BambooGarden",
            weight = 1
        }
    },
    [MapType.SKYWARS_ROYALE] = {
        {
            mapName = "swroyale_Skyfield",
            weight = 1
        }
    }
}
local t2 = {
    [MapType.BEDWARS_RANKED_S18] = {
        {
            mapName = "to4_Fountain-Peaks",
            weight = 1
        },
        {
            mapName = "to4_Farmland",
            weight = 1
        },
        {
            mapName = "to4_Aztec",
            weight = 1
        },
        {
            mapName = "to4_Dome",
            weight = 1
        },
        {
            mapName = "to4_Creek",
            weight = 1
        },
        {
            mapName = "to4_Pinefall",
            weight = 1
        },
        {
            mapName = "to4_Citadel",
            weight = 1
        },
        {
            mapName = "to4_Atlantic-Ruins",
            weight = 1
        },
        {
            mapName = "to4_Cobblestone-Gardens",
            weight = 1
        },
        {
            mapName = "to4_Nordic",
            weight = 1
        },
        {
            mapName = "to4_Blossom_RANKED",
            weight = 1
        },
        {
            mapName = "to4_Swamp",
            weight = 1
        },
        {
            mapName = "to4_Sanctum",
            weight = 1
        },
        {
            mapName = "to4_Canyon",
            weight = 1
        },
        {
            mapName = "to4_Seasonal",
            weight = 1
        },
        {
            mapName = "to4_Workshop",
            weight = 1
        },
        {
            mapName = "to4_Forest",
            weight = 1
        },
        {
            mapName = "to4_Pond",
            weight = 1
        }
    },
    [MapType.BEDWARS_SQUADS] = {
        {
            mapName = "to4_Coliseum",
            weight = 1
        },
        {
            mapName = "to4_Sandbox",
            weight = 1
        },
        {
            mapName = "to4_Enchanted-Forest",
            weight = 1
        },
        {
            mapName = "to4_Bloom",
            weight = 1
        },
        {
            mapName = "to4_Winter-Pagoda",
            weight = 1
        },
        {
            mapName = "to4_Atlantic-Ruins",
            weight = 1
        },
        {
            mapName = "to4_Cobblestone-Gardens",
            weight = 1
        },
        {
            mapName = "to4_Creek",
            weight = 1
        },
        {
            mapName = "to4_Desert-Shrine",
            weight = 1
        },
        {
            mapName = "to4_Dome",
            weight = 1
        },
        {
            mapName = "to4_Farmland",
            weight = 1
        },
        {
            mapName = "to4_Farmland-V2",
            weight = 1
        },
        {
            mapName = "to4_Fountain-Peaks",
            weight = 1
        },
        {
            mapName = "to4_Grand-Pass",
            weight = 1
        },
        {
            mapName = "to4_Rooftops",
            weight = 1
        },
        {
            mapName = "to4_Sanctuary",
            weight = 1
        },
        {
            mapName = "to4_Sanctum",
            weight = 1
        },
        {
            mapName = "to4_Sand-Temple",
            weight = 1
        },
        {
            mapName = "to4_Seasonal",
            weight = 1
        },
        {
            mapName = "to4_Skull-Island",
            weight = 1
        },
        {
            mapName = "to4_Underworld",
            weight = 1
        },
        {
            mapName = "to4_Santa's-Workshop",
            weight = 1
        },
        {
            mapName = "to4_Castle-Grounds",
            weight = 1
        },
        {
            mapName = "to4_Crystalmount",
            weight = 1
        },
        {
            mapName = "to4_Volcano",
            weight = 1
        },
        {
            mapName = "to4_Canyon",
            weight = 1
        },
        {
            mapName = "to4_Citadel",
            weight = 1
        },
        {
            mapName = "to4_Desert-Oasis",
            weight = 1
        },
        {
            mapName = "to4_Swamp",
            weight = 1
        },
        {
            mapName = "to4_Volatile",
            weight = 1
        },
        {
            mapName = "to4_Atlantic-Temple",
            weight = 1
        },
        {
            mapName = "to4_Airship",
            weight = 1
        },
        {
            mapName = "to4_Reef",
            weight = 1
        },
        {
            mapName = "to4_Pond",
            weight = 1
        },
        {
            mapName = "to4_Glacier",
            weight = 1
        },
        {
            mapName = "to4_Forest",
            weight = 1
        },
        {
            mapName = "to4_Ruins",
            weight = 1
        },
        {
            mapName = "to4_Gold-Rush",
            weight = 1
        },
        {
            mapName = "to4_Honey-Falls",
            weight = 1
        },
        {
            mapName = "to4_Irongate",
            weight = 1
        },
        {
            mapName = "to4_Winter-Forest",
            weight = 1
        },
        {
            mapName = "to4_Bayou",
            weight = 1
        },
        {
            mapName = "to4_Citadel-Towers",
            weight = 1
        },
        {
            mapName = "to4_Western",
            weight = 1
        },
        {
            mapName = "to4_Aztec-V2",
            weight = 1
        },
        {
            mapName = "to4_Winter-Aztec",
            weight = 1
        },
        {
            mapName = "to4_Snowy-Nordic",
            weight = 1
        },
        {
            mapName = "to4_Winter-Blossom",
            weight = 1
        },
        {
            mapName = "to4_Frost-Invasion",
            weight = 1
        },
        {
            mapName = "to4_Fairgreen",
            weight = 1
        },
        {
            mapName = "to4_Stonefield",
            weight = 1
        },
        {
            mapName = "to4_Candy-Mountain",
            weight = 1
        },
        {
            mapName = "to4_Mushroom-Meadows",
            weight = 1
        },
        {
            mapName = "to4_Sky-Temple",
            weight = 1
        },
        {
            mapName = "to4_Spirit-Isles",
            weight = 1
        },
        {
            mapName = "to4_Crypt",
            weight = 1
        },
        {
            mapName = "to4_Voidlands",
            weight = 1
        },
        {
            mapName = "to4_Astral-Shrine",
            weight = 1
        },
        {
            mapName = "to4_Glacial-Fort",
            weight = 1
        },
        {
            mapName = "to4_Christmas-Square",
            weight = 1
        },
        {
            mapName = "to4_Festive-Falls",
            weight = 1
        },
        {
            mapName = "to4_Bank",
            weight = 1
        }
    },
    [MapType.BEDWARS_DOUBLES] = {
        {
            mapName = "to2_Western",
            weight = 1
        },
        {
            mapName = "to2_Ruins",
            weight = 1
        },
        {
            mapName = "to2_Secret-Gardens",
            weight = 1
        },
        {
            mapName = "to2_Aquatic-Base",
            weight = 1
        },
        {
            mapName = "to2_Autumn",
            weight = 1
        },
        {
            mapName = "to2_Cobblestone-Gardens",
            weight = 1
        },
        {
            mapName = "to2_Creek",
            weight = 1
        },
        {
            mapName = "to2_Coastal-Front",
            weight = 1
        },
        {
            mapName = "to2_Darkholm",
            weight = 1
        },
        {
            mapName = "to2_Desert-Shrine",
            weight = 1
        },
        {
            mapName = "to2_Desert-Storm",
            weight = 1
        },
        {
            mapName = "to2_Fountain-Peaks",
            weight = 1
        },
        {
            mapName = "to2_Sand-Temple",
            weight = 1
        },
        {
            mapName = "to2_Skull-Island",
            weight = 1
        },
        {
            mapName = "to2_Volcano",
            weight = 1
        },
        {
            mapName = "to2_Canyon",
            weight = 1
        },
        {
            mapName = "to2_Festive-Falls",
            weight = 1
        },
        {
            mapName = "to2_Forest",
            weight = 1
        },
        {
            mapName = "to2_Citadel",
            weight = 1
        },
        {
            mapName = "to2_Desert-Oasis",
            weight = 1
        },
        {
            mapName = "to2_Atlantic-Temple",
            weight = 1
        },
        {
            mapName = "to2_Dome",
            weight = 1
        },
        {
            mapName = "to2_Oriental",
            weight = 1
        },
        {
            mapName = "to2_Farmland",
            weight = 1
        },
        {
            mapName = "to2_Seasonal",
            weight = 1
        },
        {
            mapName = "to2_Reef",
            weight = 1
        },
        {
            mapName = "to2_Pond",
            weight = 1
        },
        {
            mapName = "to2_Crystalmount",
            weight = 1
        },
        {
            mapName = "to2_Fusion",
            weight = 1
        },
        {
            mapName = "to2_Bayou",
            weight = 1
        },
        {
            mapName = "to2_Catacombs",
            weight = 1
        },
        {
            mapName = "to2_Fairgreen",
            weight = 1
        },
        {
            mapName = "to2_Frost-Castle",
            weight = 1
        },
        {
            mapName = "to2_Mineshaft",
            weight = 1
        },
        {
            mapName = "to2_Sanctum",
            weight = 1
        },
        {
            mapName = "to2_Shadowfall",
            weight = 1
        },
        {
            mapName = "to2_Winter-Aztec",
            weight = 1
        },
        {
            mapName = "to2_Winter-Blossom",
            weight = 1
        },
        {
            mapName = "to2_Snowy-Nordic",
            weight = 1
        },
        {
            mapName = "to2_Windfall",
            weight = 1
        },
        {
            mapName = "to2_Shrine",
            weight = 1
        },
        {
            mapName = "to2_Swamp",
            weight = 1
        },
        {
            mapName = "to2_Bloom",
            weight = 1
        },
        {
            mapName = "to2_Sky-Temple",
            weight = 1
        },
        {
            mapName = "to2_Winter-Pagoda",
            weight = 1
        },
        {
            mapName = "to2_Santa's-Workshop",
            weight = 1
        },
        {
            mapName = "to2_Crypt",
            weight = 1
        },
        {
            mapName = "to2_Glacial-Fort",
            weight = 1
        },
        {
            mapName = "to2_Grotto",
            weight = 1
        }
    },
    [MapType.BEDWARS_DUELS] = {
        {
            mapName = "duels_Frost-Valley",
            weight = 1
        },
        {
            mapName = "duels_Frozen-Sanctuary",
            weight = 1
        },
        {
            mapName = "duels_Abandoned-Cabin",
            weight = 1
        },
        {
            mapName = "duels_Bloom",
            weight = 1
        },
        {
            mapName = "duels_Voidlands",
            weight = 1
        },
        {
            mapName = "duels_Enchanted-Forest",
            weight = 1
        },
        {
            mapName = "duels_Winter-Pagoda",
            weight = 1
        },
        {
            mapName = "duels_Volatile",
            weight = 1
        },
        {
            mapName = "duels_Volatile-Wastelands",
            weight = 1
        },
        {
            mapName = "duels_Winter-Ruins",
            weight = 1
        },
        {
            mapName = "duels_Glacier",
            weight = 1
        },
        {
            mapName = "duels_Winter-Blossom",
            weight = 1
        },
        {
            mapName = "duels_Sand-Temple",
            weight = 1
        },
        {
            mapName = "duels_Canyon",
            weight = 1
        },
        {
            mapName = "duels_Creek",
            weight = 1
        },
        {
            mapName = "duels_Mystical-Christmas",
            weight = 1
        },
        {
            mapName = "duels_Farmland",
            weight = 1
        },
        {
            mapName = "duels_Desert-Shrine",
            weight = 1
        },
        {
            mapName = "duels_Ships-Ahoy",
            weight = 1
        },
        {
            mapName = "duels_SteamPunk",
            weight = 1
        },
        {
            mapName = "duels_Darkholm",
            weight = 1
        },
        {
            mapName = "duels_Swamp",
            weight = 1
        },
        {
            mapName = "duels_Autumn",
            weight = 1
        },
        {
            mapName = "duels_Jollymount",
            weight = 1
        },
        {
            mapName = "duels_Grand-Ice",
            weight = 1
        },
        {
            mapName = "duels_Skull-Island",
            weight = 1
        },
        {
            mapName = "duels_Fountain-Peaks",
            weight = 1
        },
        {
            mapName = "duels_Seasonal",
            weight = 1
        },
        {
            mapName = "duels_Candyland",
            weight = 1
        },
        {
            mapName = "duels_Glade",
            weight = 1
        },
        {
            mapName = "duels_Oriental",
            weight = 1
        },
        {
            mapName = "duels_Spirit-Valley",
            weight = 1
        },
        {
            mapName = "duels_Spirit-Ruins",
            weight = 1
        },
        {
            mapName = "duels_Red-Cliff",
            weight = 1
        },
        {
            mapName = "duels_Lighthouse",
            weight = 1
        },
        {
            mapName = "duels_Sky-Temple",
            weight = 1
        },
        {
            mapName = "duels_Frozen-Forest",
            weight = 1
        },
        {
            mapName = "duels_Snow-Lodge",
            weight = 1
        },
        {
            mapName = "duels_Nordic-Snowy",
            weight = 1
        }
    },
    [MapType.BEDWARS_THIRTY_VS_THIRTY] = {
        {
            mapName = "to30_Bloom",
            weight = 1
        },
        {
            mapName = "to30_Skull-Island",
            weight = 1
        },
        {
            mapName = "to30_Desert-Shrine",
            weight = 1
        },
        {
            mapName = "to30_Sanctuary",
            weight = 1
        },
        {
            mapName = "to30_Silent-Shrine",
            weight = 1
        },
        {
            mapName = "to30_Iced-Out",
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
            mapName = "to30_Rabbits-Pass",
            weight = 1
        },
        {
            mapName = "to30_Castle",
            weight = 1
        },
        {
            mapName = "to30_Campsite",
            weight = 1
        },
        {
            mapName = "to30_Desert-Oasis",
            weight = 1
        },
        {
            mapName = "to30_Grand-Ice",
            weight = 1
        },
        {
            mapName = "to30_Kingdom-Gardens",
            weight = 1
        },
        {
            mapName = "to30_Aztec",
            weight = 1
        },
        {
            mapName = "to30_Deserted-Ruins",
            weight = 1
        },
        {
            mapName = "to30_Festive-Falls",
            weight = 1
        },
        {
            mapName = "to30_Honey-Falls",
            weight = 1
        },
        {
            mapName = "to30_Irongate",
            weight = 1
        },
        {
            mapName = "to30_Crystalmount",
            weight = 1
        },
        {
            mapName = "to30_Volcano",
            weight = 1
        },
        {
            mapName = "to30_Voidlands",
            weight = 1
        },
        {
            mapName = "to30_Christmas",
            weight = 1
        },
        {
            mapName = "to30_Fortress-Winter",
            weight = 1
        }
    },
    [BedwarsMapType.BEDWARS_FIVE_VS_FIVE] = {
        {
            mapName = "to5_Snowy-Nordic",
            weight = 1
        },
        {
            mapName = "to5_Castle-Grounds-Winter",
            weight = 1
        },
        {
            mapName = "to5_Glacier",
            weight = 1
        },
        {
            mapName = "to5_Shadowfall-Winter",
            weight = 1
        },
        {
            mapName = "to5_Seclude",
            weight = 1
        },
        {
            mapName = "to5_Jollymount",
            weight = 1
        },
        {
            mapName = "to5_Christmas-Valley",
            weight = 1
        },
        {
            mapName = "to5_Frozen-Sanctuary",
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
            mapName = "to5_Summit",
            weight = 1
        },
        {
            mapName = "to5_Blossom",
            weight = 1
        },
        {
            mapName = "to5_Cherry-Hills",
            weight = 1
        },
        {
            mapName = "to5_Farmland",
            weight = 1
        },
        {
            mapName = "to5_Farmland-V2",
            weight = 1
        },
        {
            mapName = "to5_Desert-Oasis",
            weight = 1
        },
        {
            mapName = "to5_Bastion",
            weight = 1
        },
        {
            mapName = "to5_Volatile",
            weight = 1
        },
        {
            mapName = "to5_Winter-Forest",
            weight = 1
        },
        {
            mapName = "to5_Pinewood",
            weight = 1
        },
        {
            mapName = "to5_Sky-Temple",
            weight = 1
        },
        {
            mapName = "to5_Abandoned-Cabin",
            weight = 1
        },
        {
            mapName = "to5_Candy-Mountain",
            weight = 1
        },
        {
            mapName = "to5_Kings-Canyon",
            weight = 1
        },
        {
            mapName = "to5_Winter-Pagoda",
            weight = 1
        }
    },
    [BedwarsMapType.OG_BEDWARS] = {
        {
            mapName = "to4OG_Old-Airship",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Aztec",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Blossom",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Checkmate",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Factory",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Forest",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Glacier",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Mini-Golf",
            weight = 1
        },
        {
            mapName = "to4OG_Old-Sand-Temple",
            weight = 1
        }
    },
    [BedwarsMapType.BEDWARS_NO_BUILD_4] = {
        {
            mapName = "nb4_Aztec",
            weight = 1
        },
        {
            mapName = "nb4_Blossom",
            weight = 1
        },
        {
            mapName = "nb4_Sanctum",
            weight = 1
        },
        {
            mapName = "nb4_Shrine",
            weight = 1
        },
        {
            mapName = "nb4_Dome",
            weight = 1
        }
    }
}
local t3 = {
    [MapType.FLAG_CAPTURE_MAP_TYPE] = {
        {
            mapName = "to30_Castle",
            weight = 1
        },
        {
            mapName = "to30_Fortress",
            weight = 1
        }
    }
}
local t4 = {
    [DominationMapType.DOMINATION_MAP_TYPE] = {
        {
            mapName = "dom_Valley",
            weight = 1
        },
        {
            mapName = "dom_Grand-Pass",
            weight = 1
        }
    }
}
local t5 = {
    [MapType.JUGGERNAUT_TDM] = t2[MapType.BEDWARS_THIRTY_VS_THIRTY],
    [MapType.JUGGERNAUT_FFA] = {
        {
            mapName = "jugg_Outskirts",
            weight = 1
        }
    }
}
local t6 = {}

for v2, v3 in t2 do
    t6[v2] = v3
end

for v4, v5 in t1 do
    t6[v4] = v5
end

for v6, v7 in t3 do
    t6[v6] = v7
end

for v8, v9 in t5 do
    t6[v8] = v9
end

for v10, v11 in t4 do
    t6[v10] = v11
end

t6[MapType.ROYALE] = {
    {
        mapName = "royale_Mega-Plains",
        weight = 1
    },
    {
        mapName = "royale_Mega-Tundra",
        weight = 1
    },
    {
        mapName = "royale_Gorge",
        weight = 1
    }
}
t6[MapType.BLOCK_HUNT] = {
    {
        mapName = "BH_Kingdom",
        weight = 1
    },
    {
        mapName = "BH_Excavation",
        weight = 1
    }
}
t6[MapType.EGG_HUNT] = {
    {
        mapName = "egg_Shrine",
        weight = 1
    },
    {
        mapName = "egg_Sanctum",
        weight = 1
    }
}
t6[MapType.INFECTED] = {
    {
        mapName = "infected_Construction",
        weight = 1
    },
    {
        mapName = "infected_Plagued-Outpost",
        weight = 1
    },
    {
        mapName = "infected_Aztec",
        weight = 1
    },
    {
        mapName = "infected_Volatile",
        weight = 1
    }
}
t6[MapType.ONE_IN_THE_CHAMBER] = {
    {
        mapName = "oitc_Castle",
        weight = 0.6
    },
    {
        mapName = "oitc_Ruins",
        weight = 0.4
    },
    {
        mapName = "oitc_Runekeep",
        weight = 1
    },
    {
        mapName = "oitc_Catacombs",
        weight = 1
    },
    {
        mapName = "oitc_Crystalmount",
        weight = 1
    },
    {
        mapName = "oitc_Deserted-Ruins",
        weight = 1
    },
    {
        mapName = "oitc_Winter-Forest",
        weight = 1
    },
    {
        mapName = "oitc_Ridgepath",
        weight = 1
    },
    {
        mapName = "oitc_Shadowfall",
        weight = 1
    }
}
t6[MapType.PVE] = {
    {
        mapName = "pve_Tropica",
        weight = 1
    },
    {
        mapName = "pve_Iceberg",
        weight = 1
    },
    {
        mapName = "pve_TreasureIsles",
        weight = 1
    }
}
t6[MapType.GUN_GAME] = {
    {
        mapName = "gg_Blossom",
        weight = 1
    },
    {
        mapName = "gg_Ember-Woods",
        weight = 1
    },
    {
        mapName = "gg_Ironcliff",
        weight = 1
    },
    {
        mapName = "gg_Volatile",
        weight = 1
    },
    {
        mapName = "gg_Siege",
        weight = 1
    },
    {
        mapName = "gg_Winter-Ruins",
        weight = 1
    },
    {
        mapName = "gg_Treetop",
        weight = 1
    },
    {
        mapName = "gg_Hydroplant",
        weight = 1
    },
    {
        mapName = "gg_Harbour",
        weight = 1
    },
    {
        mapName = "gg_Glacier",
        weight = 1
    }
}
t6[MapType.TNT_WARS] = {
    {
        mapName = "tnt_Ruins",
        weight = 1
    },
    {
        mapName = "tnt_Shore",
        weight = 1
    },
    {
        mapName = "tnt_Plaza",
        weight = 1
    }
}
t6[MapType.MURDER_GAME] = {
    {
        mapName = "nm_Castle-Grounds",
        weight = 1
    }
}
t6[MapType.BRIDGE_DUEL] = {
    {
        mapName = "bridgeDuel_Dunes",
        weight = 1
    },
    {
        mapName = "bridgeDuel_Wonderland",
        weight = 1
    },
    {
        mapName = "bridgeDuel_Blossom",
        weight = 1
    },
    {
        mapName = "bridgeDuel_Desert",
        weight = 1
    }
}
t6[MapType.LASSO_WARS] = {
    {
        mapName = "LassoWars_Treetop-Park",
        weight = 1
    },
    {
        mapName = "LassoWars_Honey-Falls",
        weight = 1
    }
}
t6[MapType.PVP_ARENA] = {
    {
        mapName = "pvpArena_Arena",
        weight = 1
    }
}
t6[MapType.BED_ROYALE] = {
    {
        mapName = "bedRoyale_Kingdom",
        weight = 1
    }
}
t6[MapType.MINE_WARS] = {
    {
        mapName = "mw_Mines",
        weight = 1
    }
}
t6[MapType.SUMMER_WARS] = {
    {
        mapName = "summerWars_Rock-Pools",
        weight = 1
    }
}
t6[MapType.SKULL_DROP] = {
    {
        mapName = "sd_Castle",
        weight = 1
    },
    {
        mapName = "sd_Winter-Forest",
        weight = 1
    }
}

return {
    SkywarsMaps = t1,
    BedwarsMaps = t2,
    FlagCaptureMaps = t3,
    DominationMaps = t4,
    JuggernautMaps = t5,
    Maps = t6
}
