-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local t1 = {
    QueueType.BEDWARS_5v5,
    QueueType.BEDWARS_TO2,
    QueueType.BEDWARS_TO4,
    QueueType.BEDWARS_20v20,
    QueueType.BEDWARS_16v16,
    QueueType.BEDWARS_DUELS,
    RankUtil.activeRankMeta.queueType,
    QueueType.BEDWARS_NB4,
    QueueType.BEDWARS_VOICE_CHAT,
    QueueType.HYPER_GEN_TO4,
    QueueType.ALL_SAME_KIT_TO4,
    QueueType.BEDWARS_OG_TO4
}

return {
    CLAN_WAR_MISSIONS = {
        {
            metricType = "BedBreaks",
            clanMembersRequired = 2,
            completionValue = 3,
            allowOnlyInQueues = t1
        },
        {
            metricType = "FinalKills",
            clanMembersRequired = 2,
            completionValue = 5,
            allowOnlyInQueues = t1
        },
        {
            metricType = "EntityKills",
            clanMembersRequired = 2,
            completionValue = 10,
            allowOnlyInQueues = t1
        },
        {
            metricType = "DamageDealt",
            clanMembersRequired = 2,
            completionValue = 1500,
            disallowInQueues = { ClanWarUtils.activeQueue }
        },
        {
            metricType = "StandardWins",
            clanMembersRequired = 2,
            completionValue = 5,
            allowOnlyInQueues = t1
        },
        {
            metricType = "SkyWarsWins",
            clanMembersRequired = 2,
            completionValue = 2,
            overrideDescription = "Win 2 SkyWars Doubles matches with a full team of clan members.",
            allowOnlyInQueues = { QueueType.SKYWARS_TO2 }
        },
        {
            metricType = "DoublesWins",
            clanMembersRequired = 2,
            completionValue = 3,
            overrideDescription = "Win 3 BedWars Doubles matches with a full team of clan members.",
            allowOnlyInQueues = { QueueType.BEDWARS_TO2 }
        },
        {
            metricType = "LuckyBlockWins",
            clanMembersRequired = 2,
            completionValue = 2,
            overrideDescription = "Win 2 Lucky Block Doubles matches with a full team of clan members.",
            allowOnlyInQueues = { QueueType.BEDWARS_LUCKY_BLOCK_TO2 }
        },
        {
            metricType = "BedBreaks",
            clanMembersRequired = 3,
            completionValue = 2,
            allowOnlyInQueues = t1
        },
        {
            metricType = "FinalKills",
            clanMembersRequired = 3,
            completionValue = 4,
            allowOnlyInQueues = t1
        },
        {
            metricType = "EntityKills",
            clanMembersRequired = 3,
            completionValue = 6,
            allowOnlyInQueues = t1
        },
        {
            metricType = "DamageDealt",
            clanMembersRequired = 3,
            completionValue = 1500,
            disallowInQueues = { ClanWarUtils.activeQueue }
        },
        {
            metricType = "StandardWins",
            clanMembersRequired = 3,
            completionValue = 3,
            allowOnlyInQueues = t1
        },
        {
            metricType = "SquadsWins",
            clanMembersRequired = 4,
            completionValue = 3,
            overrideDescription = "Win 3 Squads matches with a full team of clan members.",
            allowOnlyInQueues = { QueueType.BEDWARS_TO4 }
        },
        {
            metricType = "BedBreaks",
            clanMembersRequired = 4,
            completionValue = 2,
            allowOnlyInQueues = t1
        },
        {
            metricType = "FinalKills",
            clanMembersRequired = 4,
            completionValue = 3,
            allowOnlyInQueues = t1
        },
        {
            metricType = "EntityKills",
            clanMembersRequired = 4,
            completionValue = 5,
            allowOnlyInQueues = t1
        },
        {
            metricType = "DamageDealt",
            clanMembersRequired = 4,
            completionValue = 1200,
            disallowInQueues = { ClanWarUtils.activeQueue }
        }
    }
}
