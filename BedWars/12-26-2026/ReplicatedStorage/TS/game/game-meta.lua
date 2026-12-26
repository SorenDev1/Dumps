-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local t1 = {
    [GameType.BEDWARS] = {
        title = "Bedwars",
        image = BedwarsImageId.BED_RED_RENDER
    },
    [GameType.INFECTED] = {
        title = "Infected",
        image = BedwarsImageId.INFECTED_RENDER
    },
    [GameType.SKYWARS] = {
        title = "Skywars",
        image = BedwarsImageId.SKYWARS_CHEST_RENDER,
        excludedStats = {
            TrackType.BEDBREAKS,
            TrackType.IRONCOLLECTED,
            TrackType.DIAMONDCOLLECTED,
            TrackType.EMERALDCOLLECTED,
            TrackType.ENCHANTS,
            TrackType.TITANKILLS,
            TrackType.DIAMONDGUARDIANKILLS
        }
    },
    [GameType.SURVIVAL] = {
        title = "Penguin Survival",
        image = BedwarsImageId.PENGUIN_SNIPER_RENDER
    },
    [GameType.JUGGERNAUT] = {
        title = "Juggernaut TDM",
        image = BedwarsImageId.JUGGERNAUT_ARMOR_RENDER
    },
    [GameType.JUGGERNAUT_V2] = {
        title = "Juggernaut",
        image = BedwarsImageId.JUGGERNAUT_ARMOR_RENDER
    },
    [GameType.GUN_GAME] = {
        title = "Gun Game",
        image = BedwarsImageId.KNIFE_RAIN,
        excludedStats = {
            TrackType.BEDBREAKS,
            TrackType.BLOCKBREAKS,
            TrackType.BLOCKSPLACED,
            TrackType.IRONCOLLECTED,
            TrackType.DIAMONDCOLLECTED,
            TrackType.EMERALDCOLLECTED,
            TrackType.ENCHANTS,
            TrackType.TITANKILLS,
            TrackType.DIAMONDGUARDIANKILLS,
            TrackType.TELEPEARLSUSED,
            TrackType.TELEPEARLBLOCKSTRAVELLED
        }
    },
    [GameType.FLAG_CAPTURE] = {
        title = "Capture The Flag",
        image = BedwarsImageId.DEFENSE_FLAG_RENDER
    },
    [GameType.TNT_WARS] = {
        title = "TNT Wars",
        image = BedwarsImageId.TNT_TEXTURE
    },
    [GameType.HALLOWEEN_EVENT] = {
        title = "Halloween Event 2022"
    },
    [GameType.WINTER_EVENT] = {
        title = "Winter Event 2022"
    },
    [GameType.MURDERER_GAME] = {
        title = "Murderer"
    },
    [GameType.SKULL_DROP] = {
        title = "Hunter"
    },
    [GameType.SANDBOX] = {
        title = "Sandbox",
        image = BedwarsImageId.BED_RED_RENDER
    },
    [GameType.BLOCK_HUNT] = {
        title = "Block Hunt"
    },
    [GameType.BRIDGE_DUEL] = {
        title = "Bridge Battle",
        excludedStats = {
            TrackType.IRONCOLLECTED,
            TrackType.DIAMONDCOLLECTED,
            TrackType.EMERALDCOLLECTED,
            TrackType.ENCHANTS,
            TrackType.TITANKILLS,
            TrackType.DIAMONDGUARDIANKILLS,
            TrackType.TELEPEARLSUSED,
            TrackType.TELEPEARLBLOCKSTRAVELLED
        }
    },
    [GameType.CAPTURE_THE_POINTS] = {
        title = "Capture the Points"
    },
    [GameType.ONE_IN_THE_CHAMBER] = {
        title = "One In The Chamber"
    },
    [GameType.TRAINING_ROOM] = {
        title = "Training Room"
    },
    [GameType.EGG_HUNT] = {
        title = "Egg Hunt"
    },
    [GameType.LASSO_WARS] = {
        title = "Lasso Wars",
        excludedStats = {
            TrackType.BEDBREAKS,
            TrackType.BLOCKBREAKS,
            TrackType.BLOCKSPLACED,
            TrackType.IRONCOLLECTED,
            TrackType.DIAMONDCOLLECTED,
            TrackType.EMERALDCOLLECTED,
            TrackType.ENCHANTS,
            TrackType.TITANKILLS,
            TrackType.DIAMONDGUARDIANKILLS,
            TrackType.TELEPEARLSUSED,
            TrackType.TELEPEARLBLOCKSTRAVELLED
        }
    },
    [GameType.HOT_POTATO] = {
        title = "TNT Run",
        image = BedwarsImageId.TNT_TEXTURE
    },
    [GameType.FAST_CASUAL] = {
        title = "Fast & Casual"
    },
    [GameType.PVP_ARENA] = {
        title = "Arena Duels",
        image = BedwarsImageId.PVP_ARENA_ICON,
        excludedStats = {
            TrackType.IRONCOLLECTED,
            TrackType.DIAMONDCOLLECTED,
            TrackType.EMERALDCOLLECTED,
            TrackType.ENCHANTS
        }
    },
    [GameType.BATTLE_ROYALE] = {
        title = "Battle Royale",
        image = BedwarsImageId.PVP_ARENA_ICON
    },
    [GameType.HALLOWEEN_2024_EVENT] = {
        title = "Halloween 2024 Event"
    },
    [GameType.HALLOWEEN_2025_EVENT_PVE] = {
        title = "Halloween 2025 Event"
    },
    [GameType.LB_ONEBLOCK] = {
        title = "Luckyblock Towers"
    },
    [GameType.COMBINED_KIT] = {
        title = "Kit Fusion"
    },
    [GameType.CUSTOM_KIT] = {
        title = "Custom Kit"
    },
    [GameType.CUSTOM_KIT_CREATOR] = {
        title = "Custom Kit Creator"
    },
    [GameType.MINE_WARS] = {
        title = "Mine Wars"
    },
    [GameType.OVERPOWERED] = {
        title = "Overpowered"
    },
    [GameType.SUMMER_WARS] = {
        title = "Summer Wars"
    }
}

return {
    getGameMeta = function(p1) -- getGameMeta | line: 128
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    GameMeta = t1
}
