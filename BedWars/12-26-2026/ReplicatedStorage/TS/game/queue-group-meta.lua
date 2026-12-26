-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local QueueGroupType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-type").QueueGroupType
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType

setmetatable({}, {
    __index = {}
})

local t3 = {
    [QueueGroupType.BEDWARS_CLASSIC] = {
        title = "CLASSIC",
        description = "🛌 Protect your base. Once it's gone, you can no longer respawn!\n💎 Gather resources to purchase items and team upgrades\n🏹 Destroy enemy beds and eliminate players to win the game!",
        queues = {
            QueueType.BEDWARS_TO4,
            QueueType.BEDWARS_TO2,
            QueueType.BEDWARS_TO1,
            QueueType.BEDWARS_5v5,
            QueueType.BEDWARS_20v20,
            QueueType.BEDWARS_16v16,
            QueueType.BEDWARS_VOICE_CHAT
        },
        helperIcons = {
            text = { { "🔥", "Popular" } }
        },
        npcDisplay = {
            title = "⚔️ BedWars Classic",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">POPULAR!!</font>"
        }
    },
    [QueueGroupType.BEDWARS_LUCKY_BLOCK] = {
        title = "LUCKY BLOCK",
        description = "✨ Break lucky blocks for a chance at surprising rewards and sometimes deadly encounters.\n🪂 Look out for Lucky Air Drops that periodically fall from the sky for a better chance of high-tier rewards.",
        queues = {
            QueueType.BEDWARS_LUCKY_BLOCK,
            QueueType.BEDWARS_LUCKY_BLOCK_TO2
        },
        npcDisplay = {
            title = "✨ Lucky Block",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">FUN!</font>"
        }
    },
    [QueueGroupType.ARCADE] = {
        title = "ARCADE",
        description = "🛌 Fast pace modes!\n",
        queues = {
            QueueType.SKYWARS_TO2,
            QueueType.BLOCK_HUNT,
            QueueType.ROYALE,
            QueueType.BATTLE_ROYALE,
            QueueType.GUN_GAME,
            QueueType.INFECTED,
            QueueType.BEDWARS_NB4,
            QueueType.BEDWARS_OG_TO4,
            QueueType.SKULL_DROP,
            QueueType.HYPER_GEN_TO4,
            QueueType.COMBINED_KIT_TO4,
            QueueType.BRIDGE_DUEL,
            QueueType.BRIDGE_DUEL_TO2,
            QueueType.BEDWARS_DUELS,
            QueueType.WINSTREAK_1v1,
            QueueType.CUSTOM_KIT,
            QueueType.CUSTOM_KIT_CREATION,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    [QueueGroupType.SKY_WARS] = {
        title = "SKY WARS",
        subtitle = "Teams of 2 ",
        queues = {
            QueueType.SKYWARS_TO4,
            QueueType.SKYWARS_TO2
        }
    },
    [QueueGroupType.RANKED] = {
        title = "RANKED",
        subtitle = "5v5 ",
        queues = { RankUtil.activeRankMeta.queueType }
    },
    [QueueGroupType.LUCKYBLOCK_ONEBLOCK] = {
        title = "LB ONEBLOCK",
        subtitle = "SOLOS",
        description = "✨ Fastpaced LTM that merges BedWars, Lucky Block, and One Block into a single mode\n",
        queues = { QueueType.LB_ONEBLOCK },
        npcDisplay = {
            title = "✨ LB Oneblock",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">ONE BLOCK</font>"
        }
    },
    [QueueGroupType.LUCKYBLOCK_ONEBLOCK_TO2] = {
        title = "LB ONEBLOCK",
        subtitle = "DOUBLES",
        description = "✨ Fastpaced LTM that merges BedWars, Lucky Block, and One Block into a single mode\n",
        queues = { QueueType.LB_ONEBLOCK_TO2 },
        npcDisplay = {
            title = "✨ LB Oneblock",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">ONE BLOCK</font>"
        }
    },
    [QueueGroupType.GUN_GAME] = {
        title = "GUN GAME",
        subtitle = "FFA",
        description = "🏎️ Race against your enemies through a series of weapons in this fast paced FFA mode. \n🗡️ Each kill grants you a new weapon.  Be the first player to progress through all 15 weapons to win!\n",
        queues = { QueueType.GUN_GAME },
        npcDisplay = {
            title = "GUN GAME",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">FFA LTM</font>"
        }
    },
    [QueueGroupType.CTF] = {
        title = "CTF",
        subtitle = "Teams of " .. tostring(QueueMeta[QueueType.FLAG_CAPTURE].teams[1].maxPlayers),
        queues = { QueueType.FLAG_CAPTURE }
    },
    [QueueGroupType.HALLOWEEN] = {
        title = "CRYPT'S COVEN",
        subtitle = "EVENT",
        queues = { QueueType.HALLOWEEN_EVENT }
    },
    [QueueGroupType.INFECTED] = {
        title = "INFECTED",
        subtitle = "SURVIVE",
        queues = { QueueType.INFECTED }
    },
    [QueueGroupType.JUGGERNAUT_V2] = {
        title = "JUGGERNAUT",
        subtitle = "RAGE",
        queues = { QueueType.JUGGERNAUT_V2 }
    },
    [QueueGroupType.MURDERER_GAME] = {
        subtitle = "MURDER",
        title = MurderGameConstants.GAME_NAME,
        queues = {
            QueueType.MURDER_GAME,
            QueueType.MURDER_GAME_VC
        }
    },
    [QueueGroupType.WINTER] = {
        title = "MINIGAME MOUNTAIN",
        subtitle = "MINIGAMES",
        queues = { QueueType.WINTER_EVENT }
    },
    [QueueGroupType.BLOCK_HUNT] = {
        title = "BLOCK HUNT",
        subtitle = "HIDE AND SEEK",
        description = "🧐 Blend in as a block or hunt down hidden players!\n⏲️ Survive until the end of the game or eliminate all hiders to win!",
        queues = { QueueType.BLOCK_HUNT }
    },
    [QueueGroupType.EGG_HUNT] = {
        title = "EGG HUNT",
        subtitle = "THE HUNT CHALLENGE",
        description = "🪺 Collect eggs around the map and bring them back to your nest!\n🥚 Eliminate other players to steal their eggs! First to 100 eggs wins!",
        queues = { QueueType.EGG_HUNT },
        npcDisplay = {
            title = "🥚 EGG HUNT",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">THE HUNT CHALLENGE</font>"
        }
    },
    [QueueGroupType.SKULL_DROP] = {
        title = "SKULL DROP",
        subtitle = "FFA PVP",
        description = "🛌 Kill players to drop their skulls!\n💎 Turn in skulls at designated drop points, first to 20 wins!\n",
        queues = { QueueType.SKULL_DROP },
        npcDisplay = {
            title = "💀 SKULL DROP",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️ FFA PVP</font>"
        }
    },
    [QueueGroupType.SKYWARS_ROYALE] = {
        title = "SW ROYALE ",
        subtitle = "TRIOS",
        description = "🎮 72 players. Teams of 3.\n🏆 Win this Skywars variant to unlock the Royale badge!",
        queues = { QueueType.SKYWARS_ROYALE },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        },
        npcDisplay = {
            title = "⏰ SKYWARS ROYALE",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">TRIOS</font>"
        }
    },
    [QueueGroupType.BED_ROYALE] = {
        title = "Bed Royale ",
        subtitle = "Doubles",
        queues = { QueueType.BEDWARS_MEGA },
        npcDisplay = {
            title = "⏰ BED ROYALE",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">48 PLAYERS</font>"
        }
    },
    [QueueGroupType.HYPER_GEN] = {
        title = "HYPER GEN",
        subtitle = "SQUADS",
        description = "🤝 BedWars squads but faster\n💎 3x generator speed & forge experience\n🌟 Extreme team upgrades",
        queues = { QueueType.HYPER_GEN_TO4 },
        npcDisplay = {
            title = "💎 HYPER GEN",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">SQUADS</font>"
        }
    },
    [QueueGroupType.ALL_SAME_KIT] = {
        title = "ALL SAME KIT",
        subtitle = "SQUADS",
        description = "🤝 Everyone plays the same kit\n🌟 The kit rotates every hour",
        queues = { QueueType.ALL_SAME_KIT_TO4 },
        npcDisplay = {
            title = "⚔️ ALL SAME KIT",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">SQUADS</font>"
        }
    },
    [QueueGroupType.OG_BEDWARS] = {
        title = "OG BEDWARS",
        subtitle = "SQUADS",
        description = "No kits, no season mechanics, old maps, og feel",
        queues = { QueueType.BEDWARS_OG_TO4 }
    },
    [QueueGroupType.NO_BUILD_BEDWARS] = {
        title = "NO BUILD",
        subtitle = "SQUADS",
        description = "BedWars but no building!",
        queues = { QueueType.BEDWARS_NB4 }
    },
    [QueueGroupType.TNT_WARS] = {
        title = "TNT WARS",
        subtitle = "LTM",
        description = "",
        queues = { QueueType.TNT_WARS }
    },
    [QueueGroupType.BRIDGE_DUEL] = {
        title = "BRIDGE BATTLE",
        subtitle = "1v1",
        description = "🌉 Conquer the bridge, clash with your opponent, and score touchdowns in their base to emerge victorious!",
        queues = { QueueType.BRIDGE_DUEL }
    },
    [QueueGroupType.BRIDGE_DUEL_TO2] = {
        title = "BRIDGE BATTLE",
        subtitle = "2v2",
        description = "🌉 Conquer the bridge, clash with your opponents, and score touchdowns in their base to emerge victorious!",
        queues = { QueueType.BRIDGE_DUEL_TO2 }
    },
    [QueueGroupType.ONE_IN_THE_CHAMBER] = {
        title = "ONE IN THE CHAMBER ",
        subtitle = "LTM",
        description = "💯 Kill players to score points!\n🏹 Each kill gives you an extra arrow, first to 30 wins!\n",
        queues = { QueueType.ONE_IN_THE_CHAMBER },
        npcDisplay = {
            title = "🏹 ONE IN THE CHAMBER",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️ FFA PVP</font>"
        }
    },
    [QueueGroupType.DOMINATION] = {
        title = "Domination",
        subtitle = "LTM",
        description = "💯 Kill and Capture objectives to get Points!\nFirst to 2500 wins!\n",
        queues = { QueueType.CAPTURE_POINTS },
        npcDisplay = {
            title = "Domination",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️Group PVP</font>"
        }
    },
    [QueueGroupType.LASSO_WARS] = {
        title = "Lasso Wars",
        subtitle = "LTM",
        description = "🤠 Yeehaw! Use your lasso to yoink your team to victory.\nFirst team to 50 kills wins!",
        queues = { QueueType.LASSO_WARS },
        npcDisplay = {
            title = "🤠 Lasso Wars",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️Group PVP</font>"
        }
    },
    [QueueGroupType.HOT_POTATO] = {
        title = "Hot Potato",
        subtitle = "LTM",
        description = "🥔 Players scramble to pass a ticking potato bomb to opponents before it explodes.\nBe the last two standing to win!",
        queues = { QueueType.HOT_POTATO },
        npcDisplay = {
            title = "🥔 Hot Potato",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">FFA</font>"
        }
    },
    [QueueGroupType.SURVIVAL] = {
        title = "Penguin Survival",
        subtitle = "Roblox Classic",
        queues = { QueueType.SURVIVAL },
        npcDisplay = {
            title = "Penguin Survival (Roblox Classic)",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">EVENT</font>"
        }
    },
    [QueueGroupType.PVP_ARENA] = {
        title = "Arena Duels",
        subtitle = "NO KITS",
        queues = { QueueType.PVP_ARENA },
        helperIcons = {
            text = { { "⏰", "Limited Time Mode" } }
        }
    },
    [QueueGroupType.PVP_ARENA_SOLO] = {
        title = "Arena Solos",
        subtitle = "NO KITS",
        queues = { QueueType.PVP_ARENA_SOLO }
    },
    [QueueGroupType.FAST_CASUAL] = {
        title = "Quick Play",
        subtitle = "LTM",
        description = "🏃‍♂️ Play a fast, simplified, more casual-friendly mode with streamlined game mechanics.",
        queues = { QueueType.FAST_CASUAL },
        npcDisplay = {
            title = "🏃‍♂️ Quick Play",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️Group PVP</font>"
        }
    },
    [QueueGroupType.BATTLE_ROYALE] = {
        title = "Battle Royale",
        subtitle = "TRIOS",
        queues = { QueueType.BATTLE_ROYALE },
        npcDisplay = {
            title = "🏃‍♂️ Battle Royale",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">TRIOS</font>"
        }
    },
    [QueueGroupType.HALLOWEEN_2024] = {
        title = "Arachne's Lair",
        subtitle = "EVENT",
        queues = { QueueType.HALLOWEEN_2024_EVENT }
    },
    [QueueGroupType.DUELS] = {
        title = "DUELS",
        queues = {
            QueueType.BEDWARS_DUELS,
            QueueType.WINSTREAK_1v1
        }
    },
    [QueueGroupType.DISASTERS] = {
        title = "Disasters",
        subtitle = "LTM",
        queues = { QueueType.BEDWARS_DISASTERS_TO4 }
    },
    [QueueGroupType.COMBINED_KIT] = {
        title = "Kit Fusion",
        subtitle = "LTM",
        description = "",
        queues = { QueueType.COMBINED_KIT_TO4 },
        npcDisplay = {
            title = "Kit Fusion",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️Group PVP</font>"
        }
    },
    [QueueGroupType.CUSTOM_KIT] = {
        title = "Custom Kit",
        queues = {
            QueueType.CUSTOM_KIT,
            QueueType.CUSTOM_KIT_CREATION
        }
    },
    [QueueGroupType.OVERPOWERED] = {
        title = "Hyper Kits",
        subtitle = "LTM",
        description = "💪 Everything is fast, overpowered, and chaotic!",
        queues = { QueueType.OVERPOWERED },
        npcDisplay = {
            title = "Hyper Kits",
            subtitle = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">⚔️Group PVP</font>"
        }
    }
}

return {
    getQueueGroupMeta = function(p1) -- getQueueGroupMeta | line: 333
        -- upvalues: t3 (copy)
        return t3[p1]
    end,
    QueueGroupMeta = t3
}
