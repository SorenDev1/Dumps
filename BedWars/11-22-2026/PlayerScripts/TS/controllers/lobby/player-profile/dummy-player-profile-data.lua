-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local DummyMatchHistory = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "match-history", "ui", "dummy-match-history").DummyMatchHistory
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local QueueStatsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stats", "queue-stats-util").QueueStatsUtil
local UserInputType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "user-input", "user-input-type").UserInputType
local t1 = {}

for v2, v3 in QueueStatsUtil.makeStarterBedwarsQueueStats() do
    t1[v2] = v3
end

t1.firstPlayTime = 0
t1.lastPlayTime = 0
t1.wins = 18
t1.losses = 72
t1.ties = 0
t1.earlyLeaves = 0
t1.matches = 23
t1.kills = 56532
t1.deaths = 343
t1.currentWinStreak = 3
t1.highestWinStreak = 7
t1.bedBreaks = 3
t1.finalKills = 5
t1.damage = 0
t1.healing = 0
t1.totalPlayTime = 0
t1.damageTaken = 0
t1.knockIntoVoid = 0
t1.blockBreaks = 0
t1.blocksPlaced = 0
t1.projectilesUsed = 0
t1.projectileDamage = 0
t1.arrowDamage = 0
t1.ironCollected = 0
t1.diamondCollected = 0
t1.emeraldCollected = 0
t1.diamondGuardianKills = 0
t1.titanKills = 0
t1.telepearlsUsed = 0
t1.telepearlBlocksTravelled = 0
t1.enchants = 0
t1.multiKills = 0
t1.highestKillStreak = 0
t1.highestMultiKillChain = 0

local t2 = {}

for v4, v5 in QueueStatsUtil.makeStarterBedwarsQueueStats() do
    t2[v4] = v5
end

t2.firstPlayTime = 0
t2.lastPlayTime = 0
t2.wins = 162
t2.losses = 72
t2.ties = 0
t2.earlyLeaves = 0
t2.matches = 23
t2.kills = 5632
t2.deaths = 343
t2.currentWinStreak = 32
t2.highestWinStreak = 734
t2.bedBreaks = 333
t2.finalKills = 533
t2.damage = 0
t2.healing = 0
t2.totalPlayTime = 123
t2.damageTaken = 0
t2.knockIntoVoid = 0
t2.blockBreaks = 0
t2.blocksPlaced = 0
t2.projectilesUsed = 0
t2.projectileDamage = 0
t2.arrowDamage = 2
t2.ironCollected = 1
t2.diamondCollected = 0
t2.emeraldCollected = 0
t2.diamondGuardianKills = 0
t2.titanKills = 0
t2.telepearlsUsed = 0
t2.telepearlBlocksTravelled = 0
t2.enchants = 0
t2.multiKills = 0
t2.highestKillStreak = 0
t2.highestMultiKillChain = 0

local t3 = {
    rankPoints = 3000,
    matchesPlayed = 10,
    leaderboardPosition = 100
}
local t4 = {
    BedwarsKit.AERY,
    BedwarsKit.AXOLOTL,
    BedwarsKit.BATTERY,
    BedwarsKit.ANGEL,
    BedwarsKit.BEAST,
    BedwarsKit.BEEKEEPER,
    BedwarsKit.GRIM_REAPER,
    BedwarsKit.HATTER,
    BedwarsKit.ICE_QUEEN
}
local v6 = v1.values(QueueType)

local function v7(p1) -- line: 102
    -- upvalues: QueueType (copy), t2 (copy)
    if p1 == QueueType.SKYWARS_TO4 or p1 == QueueType.SKYWARS_TO2 then
        local t5 = {}

        for v8, v9 in t2 do
            t5[v8] = v9
        end

        t5.extra = {
            skywars = {
                chestsOpened = 12
            }
        }

        return { p1, t5 }
    end

    if p1 ~= QueueType.PVP_ARENA and p1 ~= QueueType.PVP_ARENA_SOLO then
        return { p1, t2 }
    end

    local t6 = {}

    for v10, v11 in t2 do
        t6[v10] = v11
    end

    t6.extra = {
        pvpArena = {
            goldEarned = 4500
        }
    }

    return { p1, t6 }
end

local v12 = table.create(#v6)

for v13, v14 in v6 do
    v12[v13] = v7(v14, v13 - 1, v6)
end

local v15 = os.date("%x")

return {
    DummyProfileData = {
        userId = 21406719,
        name = "Username",
        region = "US",
        level = 10,
        blitzRankRating = 675,
        blitzRankLeaderboardPosition = 250,
        platform = UserInputType.GAMEPAD,
        equipped = {
            bedSkin = nil,
            activeKit = BedwarsKit.NONE,
            selectedTitle = TitleType.SUPER,
            selectedBedBreakEffect = BedBreakEffectType.NONE,
            selectedKillEffect = KillEffectType.NONE,
            selectedWinEffect = WinEffectType.NONE,
            featuredBadges = { BadgeType.NONE }
        },
        locker = {
            emotes = {
                EmoteType.ROCK_OUT,
                EmoteType.BANANA_BARBARIAN,
                EmoteType.BUILDER_HELP_PLS,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT,
                EmoteType.CLETUS_CARROT
            },
            titles = {},
            lobbyGadgets = {},
            winEffects = {},
            breakBedEffect = {},
            killEffects = {},
            bedSkins = {},
            itemSkins = {}
        },
        clan = {
            id = "121",
            name = "Clan Name",
            tag = "TEST",
            image = BedwarsImageId.CLAN
        },
        globalStats = t1,
        queues = v1.fromEntries(v12),
        rankStats = t3,
        kits = t4,
        favoriteKitData = {
            [BedwarsKit.AXOLOTL] = 10,
            [BedwarsKit.BATTERY] = 200,
            [BedwarsKit.ANGEL] = 1,
            [BedwarsKit.CARD] = 1,
            [BedwarsKit.LYLA] = 1,
            [BedwarsKit.MIMIC] = 1
        },
        matchHistory = DummyMatchHistory,
        achievements = {
            [AchievementId.MULTIKILLCHAIN_1] = {
                achieved = true,
                rewardsClaimed = false,
                dateAchieved = v15
            },
            [AchievementId.MULTIKILLCHAIN_2] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.MULTIKILLCHAIN_3] = {
                achieved = true,
                rewardsClaimed = true,
                dateAchieved = v15
            },
            [AchievementId.BEDWARS_NO_ARMOR] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.BEDWARS_NO_DAMAGE] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.BEDWARS_NO_DEATHS] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.BEDWARS_NO_SWORD] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.KIT_VARIETY_1] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.KIT_VARIETY_2] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.KIT_VARIETY_3] = {
                achieved = true,
                dateAchieved = v15
            },
            [AchievementId.DAMAGE_LEGEND_1] = {
                achieved = false,
                dateAchieved = v15
            },
            [AchievementId.DAMAGE_LEGEND_2] = {
                achieved = false,
                dateAchieved = v15
            },
            [AchievementId.DAMAGE_LEGEND_3] = {
                achieved = false
            }
        },
        achievementProgressValues = {
            [AchievementId.MULTIKILLCHAIN_1] = 10,
            [AchievementId.MULTIKILLCHAIN_2] = 10,
            [AchievementId.MULTIKILLCHAIN_3] = 10,
            [AchievementId.KIT_VARIETY_1] = 10
        },
        honor = {
            honorPointsReceived = 250,
            honorPointsGiven = 500
        }
    }
}
