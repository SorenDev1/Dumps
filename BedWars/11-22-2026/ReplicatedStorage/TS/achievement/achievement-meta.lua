-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local TimerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "timer-util").TimerUtil
local AchievementCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-category").AchievementCategory
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-constants")
local AchievementConstants, AchievementImageId = v1.AchievementConstants, v1.AchievementImageId
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local AchievementRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-rank").AchievementRank
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    AchievementsMeta = {
        [AchievementId.MULTIKILLCHAIN_1] = {
            title = "Multikiller I",
            description = function(p1) -- description | line: 18
                return "Achieve a multikill chain of " .. tostring(p1) .. " or higher"
            end,
            icon = {
                image = AchievementImageId.MULTIKILLER
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "highestMultiKillChain"
            },
            goal = {
                value = 3
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            rewards = {
                {
                    bedCoins = 250
                }
            },
            progressString = function(p2) -- progressString | line: 36
                return "Highest multikill chain: " .. tostring(p2)
            end
        },
        [AchievementId.MULTIKILLCHAIN_2] = {
            title = "Multikiller II",
            description = function(p3) -- description | line: 42
                return "Achieve a multikill chain of " .. tostring(p3) .. " or higher"
            end,
            icon = {
                image = AchievementImageId.MULTIKILLER
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "highestMultiKillChain"
            },
            goal = {
                value = 5
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            },
            progressString = function(p4) -- progressString | line: 60
                return "Highest multikill chain: " .. tostring(p4)
            end
        },
        [AchievementId.MULTIKILLCHAIN_3] = {
            title = "Multikiller III",
            description = function(p5) -- description | line: 66
                return "Achieve a multikill chain of " .. tostring(p5) .. " or higher"
            end,
            icon = {
                image = AchievementImageId.MULTIKILLER
            },
            rank = AchievementRank.LEGENDARY,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "highestMultiKillChain"
            },
            goal = {
                value = 10
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            },
            progressString = function(p6) -- progressString | line: 84
                return "Highest multikill chain: " .. tostring(p6)
            end
        },
        [AchievementId.WRATH_1] = {
            title = "Wrath I",
            description = function(p7) -- description | line: 90
                return "Get " .. tostring(p7) .. " or more kills in a single match"
            end,
            icon = {
                image = AchievementImageId.WRATH
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "playerKillsRecord"
            },
            goal = {
                value = 10
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p8) -- progressString | line: 105
                return "Current record: " .. tostring(p8)
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.WRATH_2] = {
            title = "Wrath II",
            description = function(p9) -- description | line: 114
                return "Get " .. tostring(p9) .. " or more kills in a single match"
            end,
            icon = {
                image = AchievementImageId.WRATH
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "playerKillsRecord"
            },
            goal = {
                value = 25
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            },
            progressString = function(p10) -- progressString | line: 132
                return "Current record: " .. tostring(p10)
            end
        },
        [AchievementId.WRATH_3] = {
            title = "Wrath III",
            description = function(p11) -- description | line: 138
                return "Get " .. tostring(p11) .. " or more kills in a single match"
            end,
            icon = {
                image = AchievementImageId.WRATH
            },
            rank = AchievementRank.LEGENDARY,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "playerKillsRecord"
            },
            goal = {
                value = 50
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            },
            progressString = function(p12) -- progressString | line: 156
                return "Current record: " .. tostring(p12)
            end
        },
        [AchievementId.EXECUTIONER_1] = {
            title = "Executioner I",
            description = function(_) -- description | line: 162
                return "Get a final kill"
            end,
            icon = {
                image = AchievementImageId.EXECUTIONER
            },
            rank = AchievementRank.COMMON,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "finalKillsRecord"
            },
            goal = {
                value = 1
            },
            games = { GameType.BEDWARS },
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.EXECUTIONER_2] = {
            title = "Executioner II",
            description = function(p14) -- description | line: 183
                return "Get " .. tostring(p14) .. " final kills in a single match"
            end,
            icon = {
                image = AchievementImageId.EXECUTIONER
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "finalKillsRecord"
            },
            goal = {
                value = 3
            },
            games = { GameType.BEDWARS },
            progressString = function(p15) -- progressString | line: 198
                return "Current record: " .. tostring(p15)
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [AchievementId.EXECUTIONER_3] = {
            title = "Executioner III",
            description = function(p16) -- description | line: 207
                return "Get " .. tostring(p16) .. " final kills in a single match"
            end,
            icon = {
                image = AchievementImageId.EXECUTIONER
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "finalKillsRecord"
            },
            goal = {
                value = 5
            },
            games = { GameType.BEDWARS },
            progressString = function(p17) -- progressString | line: 222
                return "Current record: " .. tostring(p17)
            end,
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [AchievementId.GUNGAME_TOP_5] = {
            title = "Gun Game Top 5",
            description = function(p18) -- description | line: 231
                return "Rank top " .. tostring(p18) .. " in gun game"
            end,
            icon = {
                full = true,
                image = images.ui.achievements.gungame.gungame_top_5_icon_image
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "topPlacement",
                extra = "gunGame"
            },
            goal = {
                value = 5,
                inverted = true
            },
            progressString = function(p19) -- progressString | line: 248
                return "Highest placement: " .. tostring(if p19 == -1 then "N/A" else p19)
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            },
            games = { GameType.GUN_GAME }
        },
        [AchievementId.GUNGAME_TOP_1] = {
            title = "Gun Game #1",
            description = function(p20) -- description | line: 258
                return "Rank #" .. tostring(p20) .. " in gun game"
            end,
            icon = {
                full = true,
                image = images.ui.achievements.gungame.gungame_top_1_icon_image
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "topPlacement",
                extra = "gunGame"
            },
            goal = {
                value = 1,
                inverted = true
            },
            progressString = function(p21) -- progressString | line: 275
                return "Highest placement: " .. tostring(if p21 == -1 then "N/A" else p21)
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            },
            games = { GameType.GUN_GAME }
        },
        [AchievementId.BEDWARS_NO_ARMOR] = {
            title = "Glass Cannon",
            description = function() -- description | line: 285
                return "Win a Bedwars match without buying armor"
            end,
            rank = AchievementRank.EPIC,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            games = { GameType.BEDWARS },
            category = AchievementCategory.CHALLENGE,
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_TO4_NO_ARMOR] = {
            title = "Glass Cannon (Squads)",
            description = function() -- description | line: 299
                return "Win a Bedwars Squads match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO4 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_TO2_NO_ARMOR] = {
            title = "Glass Cannon (Doubles)",
            description = function() -- description | line: 313
                return "Win a Bedwars Doubles match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO2 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_TO1_NO_ARMOR] = {
            title = "Glass Cannon (Solos)",
            description = function() -- description | line: 327
                return "Win a Bedwars Solos match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO1 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_5V5_NO_ARMOR] = {
            title = "Glass Cannon (5v5)",
            description = function() -- description | line: 341
                return "Win a Bedwars 5v5 match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_5v5 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_DUELS_NO_ARMOR] = {
            title = "Glass Cannon (Duels)",
            description = function() -- description | line: 355
                return "Win a Bedwars Duels match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_DUELS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_LB_NO_ARMOR] = {
            title = "Glass Cannon (Lucky Block)",
            description = function() -- description | line: 369
                return "Win a Bedwars Lucky Block match without buying armor"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_ARMOR_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_LUCKY_BLOCK },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_armor_icon_image
            }
        },
        [AchievementId.BEDWARS_NO_SWORD] = {
            title = "Death by a Thousand Cuts",
            description = function() -- description | line: 383
                return "Win a Bedwars match without upgrading your sword"
            end,
            rank = AchievementRank.EPIC,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            games = { GameType.BEDWARS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_TO4_NO_SWORD] = {
            title = "Death by a Thousand Cuts (Squads)",
            description = function() -- description | line: 397
                return "Win a Bedwars Squads match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO4 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_TO2_NO_SWORD] = {
            title = "Death by a Thousand Cuts (Doubles)",
            description = function() -- description | line: 411
                return "Win a Bedwars Doubles match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO2 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_TO1_NO_SWORD] = {
            title = "Death by a Thousand Cuts (Solos)",
            description = function() -- description | line: 425
                return "Win a Bedwars Solos match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO1 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_5V5_NO_SWORD] = {
            title = "Death by a Thousand Cuts (5v5)",
            description = function() -- description | line: 439
                return "Win a Bedwars 5v5 match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_5v5 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_DUELS_NO_SWORD] = {
            title = "Death by a Thousand Cuts (Duels)",
            description = function() -- description | line: 453
                return "Win a Bedwars Duels match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_DUELS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_LB_NO_SWORD] = {
            title = "Death by a Thousand Cuts (Lucky Block)",
            description = function() -- description | line: 467
                return "Win a Bedwars Lucky Block match without upgrading your sword"
            end,
            rank = AchievementRank.RARE,
            details = AchievementConstants.CUSTOM_MELEE_KITS_INVALID,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_LUCKY_BLOCK },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_sword_icon_image
            }
        },
        [AchievementId.BEDWARS_NO_DEATHS] = {
            title = "Immortal",
            description = function() -- description | line: 481
                return "Win a Bedwars match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            games = { GameType.BEDWARS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_TO4_NO_DEATHS] = {
            title = "Immortal (Squads)",
            description = function() -- description | line: 494
                return "Win a Bedwars Squads match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO4 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_TO2_NO_DEATHS] = {
            title = "Immortal (Doubles)",
            description = function() -- description | line: 507
                return "Win a Bedwars Doubles match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO2 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_TO1_NO_DEATHS] = {
            title = "Immortal (Solos)",
            description = function() -- description | line: 520
                return "Win a Bedwars Solos match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO1 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_5V5_NO_DEATHS] = {
            title = "Immortal (5v5)",
            description = function() -- description | line: 533
                return "Win a Bedwars 5v5 match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_5v5 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_DUELS_NO_DEATHS] = {
            title = "Immortal (Duels)",
            description = function() -- description | line: 546
                return "Win a Bedwars Duels match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_DUELS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_LB_NO_DEATHS] = {
            title = "Immortal (Lucky Block)",
            description = function() -- description | line: 559
                return "Win a Bedwars Lucky Block match without any deaths"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_LUCKY_BLOCK },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_deaths_icon_image
            }
        },
        [AchievementId.BEDWARS_NO_DAMAGE] = {
            title = "Untouchable",
            description = function() -- description | line: 572
                return "Win a Bedwars match without taking any damage"
            end,
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            games = { GameType.BEDWARS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_TO4_NO_DAMAGE] = {
            title = "Untouchable (Squads)",
            description = function() -- description | line: 585
                return "Win a Bedwars Squads match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO4 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_TO2_NO_DAMAGE] = {
            title = "Untouchable (Doubles)",
            description = function() -- description | line: 598
                return "Win a Bedwars Doubles match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO2 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_TO1_NO_DAMAGE] = {
            title = "Untouchable (Solos)",
            description = function() -- description | line: 611
                return "Win a Bedwars Solos match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_TO1 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_5V5_NO_DAMAGE] = {
            title = "Untouchable (5v5)",
            description = function() -- description | line: 624
                return "Win a Bedwars 5v5 match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_5v5 },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_DUELS_NO_DAMAGE] = {
            title = "Untouchable (Duels)",
            description = function() -- description | line: 637
                return "Win a Bedwars Duels match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_DUELS },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.BEDWARS_LB_NO_DAMAGE] = {
            title = "Untouchable (Lucky Block)",
            description = function() -- description | line: 650
                return "Win a Bedwars Lucky Block match without taking any damage"
            end,
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            queues = { QueueType.BEDWARS_LUCKY_BLOCK },
            icon = {
                full = true,
                image = images.ui.achievements.bedwars_5v5.bedwars_5_v5_no_damage_icon_image
            }
        },
        [AchievementId.KIT_VARIETY_1] = {
            title = "Well-Rounded I",
            useProgressBar = true,
            icon = {
                image = AchievementImageId.WELL_ROUNDED
            },
            rank = AchievementRank.COMMON,
            category = AchievementCategory.MATCH_LIFETIME,
            description = function(p22) -- description | line: 668
                return "Win a match with " .. tostring(p22) .. " different kits"
            end,
            goal = {
                value = 10
            },
            rewards = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_NORMAL
                    }
                }
            }
        },
        [AchievementId.KIT_VARIETY_2] = {
            title = "Well-Rounded II",
            useProgressBar = true,
            icon = {
                image = AchievementImageId.WELL_ROUNDED
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.MATCH_LIFETIME,
            description = function(p23) -- description | line: 688
                return "Win a match with " .. tostring(p23) .. " different kits"
            end,
            goal = {
                value = 50
            },
            rewards = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_ALL_7
                    }
                }
            }
        },
        [AchievementId.KIT_VARIETY_3] = {
            title = "Well-Rounded III",
            useProgressBar = true,
            icon = {
                image = AchievementImageId.WELL_ROUNDED
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.MATCH_LIFETIME,
            description = function(p24) -- description | line: 708
                return "Win a match with " .. tostring(p24) .. " different kits"
            end,
            goal = {
                value = 100
            },
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [AchievementId.DAMAGE_LEGEND_1] = {
            title = "Damage Legend I",
            icon = {
                image = AchievementImageId.DAMAGE_LEGEND
            },
            description = function(p25) -- description | line: 724
                return "Deal " .. tostring(p25) .. " damage in a single match"
            end,
            rank = AchievementRank.RARE,
            trackedStat = {
                key = "totalDamageDealtRecord"
            },
            goal = {
                value = 3000
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p26) -- progressString | line: 735
                return "Current record: " .. tostring((math.floor(p26)))
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.DAMAGE_LEGEND_2] = {
            title = "Damage Legend II",
            icon = {
                image = AchievementImageId.DAMAGE_LEGEND
            },
            description = function(p27) -- description | line: 747
                return "Deal " .. tostring(p27) .. " damage in a single match"
            end,
            rank = AchievementRank.EPIC,
            trackedStat = {
                key = "totalDamageDealtRecord"
            },
            goal = {
                value = 8000
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p28) -- progressString | line: 758
                return "Current record: " .. tostring((math.floor(p28)))
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [AchievementId.DAMAGE_LEGEND_3] = {
            title = "Damage Legend III",
            icon = {
                image = AchievementImageId.DAMAGE_LEGEND
            },
            description = function(p29) -- description | line: 770
                return "Deal " .. tostring(p29) .. " damage in a single match"
            end,
            rank = AchievementRank.LEGENDARY,
            trackedStat = {
                key = "totalDamageDealtRecord"
            },
            goal = {
                value = 20000
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p30) -- progressString | line: 781
                return "Current record: " .. tostring((math.floor(p30)))
            end,
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [AchievementId.RANGED_LEGEND_1] = {
            title = "Ranged Legend I",
            description = function(p31) -- description | line: 790
                return "Deal " .. tostring(p31) .. " ranged damage in a single match"
            end,
            icon = {
                image = AchievementImageId.RANGED_LEGEND
            },
            rank = AchievementRank.RARE,
            trackedStat = {
                key = "totalRangedDamageDealtRecord"
            },
            goal = {
                value = 1000
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p32) -- progressString | line: 804
                return "Current record: " .. tostring((math.floor(p32)))
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.RANGED_LEGEND_2] = {
            title = "Ranged Legend II",
            description = function(p33) -- description | line: 813
                return "Deal " .. tostring(p33) .. " ranged damage in a single match"
            end,
            icon = {
                image = AchievementImageId.RANGED_LEGEND
            },
            rank = AchievementRank.EPIC,
            trackedStat = {
                key = "totalRangedDamageDealtRecord"
            },
            goal = {
                value = 2000
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p34) -- progressString | line: 827
                return "Current record: " .. tostring((math.floor(p34)))
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [AchievementId.RANGED_LEGEND_3] = {
            title = "Ranged Legend III",
            description = function(p35) -- description | line: 836
                return "Deal " .. tostring(p35) .. " ranged damage in a single match"
            end,
            icon = {
                image = AchievementImageId.RANGED_LEGEND
            },
            rank = AchievementRank.LEGENDARY,
            trackedStat = {
                key = "totalRangedDamageDealtRecord"
            },
            goal = {
                value = 2500
            },
            games = {
                GameType.BEDWARS,
                GameType.SKYWARS
            },
            progressString = function(p36) -- progressString | line: 850
                return "Current record: " .. tostring((math.floor(p36)))
            end,
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [AchievementId.FULLY_KITTED] = {
            title = "Fully Kitted",
            description = function() -- description | line: 859
                return "Equip Emerald Armor and Emerald Sword at the same time"
            end,
            rank = AchievementRank.COMMON,
            icon = {
                full = true,
                image = images.ui.achievements.general.fully_kitted_icon_image
            },
            games = { GameType.BEDWARS },
            rewards = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_NORMAL
                    }
                }
            }
        },
        [AchievementId.ARACHNES_LAIR_VICTORY] = {
            title = "Arachne's Lair",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.arachnes_lair.arachnes_lair_victory_icon_image
            },
            description = function() -- description | line: 880
                return "Beat Arachne's Lair"
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.COMMON
        },
        [AchievementId.ARACHNES_LAIR_SOLO_VICTORY] = {
            title = "Arachne's Lair Solo",
            disabled = true,
            icon = {
                full = true,
                image = images.ui.achievements.pve.arachnes_lair.arachnes_lair_solo_victory_icon_image
            },
            description = function() -- description | line: 893
                return "Beat Arachne's Lair solo"
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.EPIC,
            goal = {
                value = 1,
                inverted = true
            },
            trackedStat = {
                key = "minPlayersCompleted",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_2025_EVENT_PVE }
        },
        [AchievementId.ARACHNES_LAIR_SPEEDRUN_1] = {
            title = "Arachne's Lair Speedrun I",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.arachnes_lair.arachnes_lair_speedrun_1_icon_image
            },
            description = function(p37) -- description | line: 915
                local _math = math
                local v10 = (if p37 == nil then 60 else p37) / 60

                return "Beat Arachne's Lair within " .. tostring((_math.floor(v10))) .. " minutes"
            end,
            progressString = function(p38) -- progressString | line: 923
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p38 < 9999 then TimerUtil.getTimeString(p38) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.RARE,
            goal = {
                value = 600,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_2025_EVENT_PVE }
        },
        [AchievementId.ARACHNES_LAIR_SPEEDRUN_2] = {
            title = "Arachne's Lair Speedrun II",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.arachnes_lair.arachnes_lair_speedrun_2_icon_image
            },
            description = function(p39) -- description | line: 945
                local _math = math
                local v12 = (if p39 == nil then 60 else p39) / 60

                return "Beat Arachne's Lair within " .. tostring((_math.floor(v12))) .. " minutes"
            end,
            progressString = function(p40) -- progressString | line: 953
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p40 < 9999 then TimerUtil.getTimeString(p40) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.EPIC,
            goal = {
                value = 540,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_2025_EVENT_PVE }
        },
        [AchievementId.ARACHNES_LAIR_SPEEDRUN_3] = {
            title = "Arachne's Lair Speedrun III",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.arachnes_lair.arachnes_lair_speedrun_3_icon_image
            },
            description = function(p41) -- description | line: 975
                local _math = math
                local v14 = (if p41 == nil then 60 else p41) / 60

                return "Beat Arachne's Lair within " .. tostring((_math.floor(v14))) .. " minutes"
            end,
            progressString = function(p42) -- progressString | line: 983
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p42 < 9999 then TimerUtil.getTimeString(p42) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.LEGENDARY,
            goal = {
                value = 420,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_2025_EVENT_PVE }
        },
        [AchievementId.MARROWS_MADNESS_VICTORY] = {
            title = "Marrow's Madness",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.marrows_madness.marrows_madness_victory_icon_image
            },
            description = function() -- description | line: 1005
                return "Beat Marrow's Madness"
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.COMMON
        },
        [AchievementId.MINIGAME_MOUNTAIN_VICTORY] = {
            title = "Minigame Mountaineer",
            disabled = false,
            icon = {
                full = true,
                image = images.ui.achievements.pve.minigame_mountain.minigame_mountain_victory_icon_image
            },
            description = function() -- description | line: 1018
                return "Summit and Beat Minigame Mountain"
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.RARE
        },
        [AchievementId.CRYPT_TRIALS_2025_SOLO_VICTORY] = {
            title = "Crypt Trials Solo",
            disabled = true,
            icon = {
                full = true,
                image = images.ui.achievements.pve.crypt_trials.crypt_trials_2025_solo_victory_icon_image
            },
            description = function() -- description | line: 1031
                return "Beat Crypt Trials solo"
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.EPIC,
            goal = {
                value = 1,
                inverted = true
            },
            trackedStat = {
                key = "minPlayersCompleted",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_EVENT }
        },
        [AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_1] = {
            title = "Crypt Trials Speedrun I",
            disabled = true,
            icon = {
                full = true,
                image = images.ui.achievements.pve.crypt_trials.crypt_trials_2025_speedrun_1_icon_image
            },
            description = function(p43) -- description | line: 1053
                local _math = math
                local v16 = (if p43 == nil then 60 else p43) / 60

                return "Beat Crypt Trials within " .. tostring((_math.floor(v16))) .. " minutes"
            end,
            progressString = function(p44) -- progressString | line: 1061
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p44 < 9999 then TimerUtil.getTimeString(p44) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.RARE,
            goal = {
                value = 600,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_EVENT }
        },
        [AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_2] = {
            title = "Crypt Trials Speedrun II",
            disabled = true,
            icon = {
                full = true,
                image = images.ui.achievements.pve.crypt_trials.crypt_trials_2025_speedrun_2_icon_image
            },
            description = function(p45) -- description | line: 1083
                local _math = math
                local v18 = (if p45 == nil then 60 else p45) / 60

                return "Beat Crypt Trials within " .. tostring((_math.floor(v18))) .. " minutes"
            end,
            progressString = function(p46) -- progressString | line: 1091
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p46 < 9999 then TimerUtil.getTimeString(p46) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.EPIC,
            goal = {
                value = 540,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_EVENT }
        },
        [AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_3] = {
            title = "Crypt Trials Speedrun III",
            disabled = true,
            icon = {
                full = true,
                image = images.ui.achievements.pve.crypt_trials.crypt_trials_2025_speedrun_3_icon_image
            },
            description = function(p47) -- description | line: 1113
                local _math = math
                local v20 = (if p47 == nil then 60 else p47) / 60

                return "Beat Crypt Trials within " .. tostring((_math.floor(v20))) .. " minutes"
            end,
            progressString = function(p48) -- progressString | line: 1121
                -- upvalues: TimerUtil (copy)
                return "Best time: " .. (if p48 < 9999 then TimerUtil.getTimeString(p48) else "N/A")
            end,
            category = AchievementCategory.EVENT,
            rank = AchievementRank.LEGENDARY,
            goal = {
                value = 480,
                inverted = true
            },
            trackedStat = {
                key = "bestCompletionTime",
                extra = "halloween"
            },
            queues = { QueueType.HALLOWEEN_EVENT }
        },
        [AchievementId.BEDWARS_EMERALD_SPENDER_1] = {
            title = "Emerald Spender I",
            description = function(p49) -- description | line: 1139
                return "Spend " .. tostring(p49) .. " or more emeralds in a single match"
            end,
            icon = {
                image = AchievementImageId.EMERALD_SPENDER
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "emeraldsSpentRecord"
            },
            goal = {
                value = 50
            },
            games = { GameType.BEDWARS },
            progressString = function(p50) -- progressString | line: 1154
                return "Current record: " .. tostring(p50)
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.BEDWARS_EMERALD_SPENDER_2] = {
            title = "Emerald Spender II",
            description = function(p51) -- description | line: 1163
                return "Spend " .. tostring(p51) .. " or more emeralds in a single match"
            end,
            icon = {
                image = AchievementImageId.EMERALD_SPENDER
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "emeraldsSpentRecord"
            },
            goal = {
                value = 80
            },
            games = { GameType.BEDWARS },
            progressString = function(p52) -- progressString | line: 1178
                return "Current record: " .. tostring(p52)
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [AchievementId.BEDWARS_EMERALD_SPENDER_3] = {
            title = "Emerald Spender III",
            description = function(p53) -- description | line: 1187
                return "Spend " .. tostring(p53) .. " or more emeralds in a single match"
            end,
            icon = {
                image = AchievementImageId.EMERALD_SPENDER
            },
            rank = AchievementRank.LEGENDARY,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "emeraldsSpentRecord"
            },
            goal = {
                value = 150
            },
            games = { GameType.BEDWARS },
            progressString = function(p54) -- progressString | line: 1202
                return "Current record: " .. tostring(p54)
            end,
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [AchievementId.BEDWARS_IRON_SPENDER_1] = {
            title = "Iron Spender I",
            description = function(p55) -- description | line: 1211
                return "Spend " .. tostring(p55) .. " or more iron in a single match"
            end,
            icon = {
                image = AchievementImageId.IRON_SPENDER
            },
            rank = AchievementRank.COMMON,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "ironSpentRecord"
            },
            goal = {
                value = 1000
            },
            games = { GameType.BEDWARS },
            progressString = function(p56) -- progressString | line: 1226
                return "Current record: " .. tostring(p56)
            end,
            rewards = {
                {
                    bedCoins = 250
                }
            }
        },
        [AchievementId.BEDWARS_IRON_SPENDER_2] = {
            title = "Iron Spender II",
            description = function(p57) -- description | line: 1235
                return "Spend " .. tostring(p57) .. " or more iron in a single match"
            end,
            icon = {
                image = AchievementImageId.IRON_SPENDER
            },
            rank = AchievementRank.RARE,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "ironSpentRecord"
            },
            goal = {
                value = 2500
            },
            games = { GameType.BEDWARS },
            progressString = function(p58) -- progressString | line: 1250
                return "Current record: " .. tostring(p58)
            end,
            rewards = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [AchievementId.BEDWARS_IRON_SPENDER_3] = {
            title = "Iron Spender III",
            description = function(p59) -- description | line: 1259
                return "Spend " .. tostring(p59) .. " or more iron in a single match"
            end,
            icon = {
                image = AchievementImageId.IRON_SPENDER
            },
            rank = AchievementRank.EPIC,
            category = AchievementCategory.CHALLENGE,
            trackedStat = {
                key = "ironSpentRecord"
            },
            goal = {
                value = 5000
            },
            games = { GameType.BEDWARS },
            progressString = function(p60) -- progressString | line: 1274
                return "Current record: " .. tostring(p60)
            end,
            rewards = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        }
    },
    AchievementTierGroups = {
        {
            AchievementId.MULTIKILLCHAIN_1,
            AchievementId.MULTIKILLCHAIN_2,
            AchievementId.MULTIKILLCHAIN_3
        },
        {
            AchievementId.GUNGAME_TOP_5,
            AchievementId.GUNGAME_TOP_1
        },
        {
            AchievementId.KIT_VARIETY_1,
            AchievementId.KIT_VARIETY_2,
            AchievementId.KIT_VARIETY_3
        },
        {
            AchievementId.WRATH_1,
            AchievementId.WRATH_2,
            AchievementId.WRATH_3
        },
        {
            AchievementId.EXECUTIONER_1,
            AchievementId.EXECUTIONER_2,
            AchievementId.EXECUTIONER_3
        },
        {
            AchievementId.DAMAGE_LEGEND_1,
            AchievementId.DAMAGE_LEGEND_2,
            AchievementId.DAMAGE_LEGEND_3
        },
        {
            AchievementId.RANGED_LEGEND_1,
            AchievementId.RANGED_LEGEND_2,
            AchievementId.RANGED_LEGEND_3
        },
        {
            AchievementId.ARACHNES_LAIR_SPEEDRUN_1,
            AchievementId.ARACHNES_LAIR_SPEEDRUN_2,
            AchievementId.ARACHNES_LAIR_SPEEDRUN_3
        },
        {
            AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_1,
            AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_2,
            AchievementId.CRYPT_TRIALS_2025_SPEEDRUN_3
        },
        {
            AchievementId.BEDWARS_EMERALD_SPENDER_1,
            AchievementId.BEDWARS_EMERALD_SPENDER_2,
            AchievementId.BEDWARS_EMERALD_SPENDER_3
        }
    }
}
