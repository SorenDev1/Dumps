-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v1.EventCurrencyType, v1.EventType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local Riddle = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "riddle", "riddles").Riddle
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey, GlobalTeamTimedGoalType = v2.GlobalTeamEventKey, v2.GlobalTeamKey, v2.GlobalTeamTimedGoalType

return {
    GlobalTeamEvents = {
        [GlobalTeamEventKey.SUMMER_2024] = {
            displayName = "Crabs vs. Turtles",
            useCombinedTeamScoresForRewards = true,
            needsLobbyUpdates = true,
            globalTeams = {
                {
                    displayName = "Crabs",
                    score = 0,
                    key = GlobalTeamKey.SUMMER_2024_CRAB,
                    icon = BedwarsImageId.CRAB_DRAWN,
                    themeColor = Color3.fromRGB(255, 193, 73),
                    rewards = {}
                },
                {
                    displayName = "Turtles",
                    score = 0,
                    key = GlobalTeamKey.SUMMER_2024_TURTLE,
                    icon = BedwarsImageId.TURTLE_DRAWN,
                    themeColor = Color3.fromRGB(104, 153, 101),
                    rewards = {}
                }
            },
            bedwarsEventType = EventType.SUMMER_2024,
            sharedTeamRewards = {
                {
                    globalTeamRewardId = "summer2024_shared_1",
                    globalTeamScoreRequired = 1E+06,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_currency_1",
                    globalTeamScoreRequired = 2500000,
                    reward = {
                        paid = false,
                        eventCurrency = {
                            amount = 5000,
                            currency = EventCurrencyType.SUMMER_2024_CURRENCY
                        }
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_2",
                    globalTeamScoreRequired = 5E+06,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_emote_2",
                    globalTeamScoreRequired = 7500000,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        emote = EmoteType.SURFER_HOT
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_3",
                    globalTeamScoreRequired = 1E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_emote_3",
                    globalTeamScoreRequired = 1.5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        emote = EmoteType.ICE_CREAM_TRIO
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_4",
                    globalTeamScoreRequired = 2E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_currency_2",
                    globalTeamScoreRequired = 2.5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        eventCurrency = {
                            amount = 5000,
                            currency = EventCurrencyType.SUMMER_2024_CURRENCY
                        }
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_6",
                    globalTeamScoreRequired = 3E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_emote_4",
                    globalTeamScoreRequired = 3.5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        emote = EmoteType.SURFER_RIZZ
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_7",
                    globalTeamScoreRequired = 4E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_12",
                    globalTeamScoreRequired = 4.5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        eventCurrency = {
                            amount = 10000,
                            currency = EventCurrencyType.SUMMER_2024_CURRENCY
                        }
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_8",
                    globalTeamScoreRequired = 5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_9",
                    globalTeamScoreRequired = 6E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.DIAMOND_LUCKY_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_currency_3",
                    globalTeamScoreRequired = 7.5E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        eventCurrency = {
                            amount = 10000,
                            currency = EventCurrencyType.SUMMER_2024_CURRENCY
                        }
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_10",
                    globalTeamScoreRequired = 9E+07,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.DIAMOND_LUCKY_CRATE
                    }
                },
                {
                    globalTeamRewardId = "summer2024_shared_11",
                    globalTeamScoreRequired = 1.25E+08,
                    personalContributionScoreRequired = 100,
                    reward = {
                        paid = false,
                        crate = CrateType.DIAMOND_LUCKY_CRATE
                    }
                }
            }
        },
        [GlobalTeamEventKey.SUMMER_2025] = {
            displayName = "Summer 2025",
            useCombinedTeamScoresForRewards = true,
            needsLobbyUpdates = true,
            globalTeams = {
                {
                    displayName = "Crabs",
                    score = 0,
                    key = GlobalTeamKey.SUMMER_2025_TEAM,
                    icon = BedwarsImageId.CRAB_DRAWN,
                    themeColor = Color3.fromRGB(255, 193, 73),
                    rewards = {}
                }
            },
            defaultTeam = GlobalTeamKey.SUMMER_2025_TEAM,
            bedwarsEventType = EventType.SUMMER_2025,
            timedGoals = {
                [GlobalTeamKey.SUMMER_2025_TEAM] = {
                    {
                        key = "summer_2025_timed_goal_1",
                        maxGoalValue = 5E+07,
                        name = "Week 1",
                        description = "Kill Players",
                        endTime = 1752271199,
                        goalType = GlobalTeamTimedGoalType.KILLS,
                        startTime = (RunService:IsStudio() or PlaceUtil.isStaging()) and 1751061600 or 1751666400,
                        rewards = {
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_1",
                                personalContributionScoreRequired = 2,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 2 or 1E+05,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                },
                                riddleReward = {
                                    lineIndex = 0,
                                    riddle = Riddle.SUMMER2025_RIDDLE_1
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_2",
                                personalContributionScoreRequired = 5,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 5 or 250000,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 2000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_3",
                                personalContributionScoreRequired = 10,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 10 or 5E+05,
                                reward = {
                                    paid = false,
                                    bedCoins = 1000
                                },
                                riddleReward = {
                                    lineIndex = 1,
                                    riddle = Riddle.SUMMER2025_RIDDLE_1
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_4",
                                personalContributionScoreRequired = 15,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 15 or 1E+06,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_5",
                                personalContributionScoreRequired = 20,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 20 or 2500000,
                                reward = {
                                    paid = false,
                                    emote = EmoteType.SPIRIT_CATACHER_TARGET_SHOT
                                },
                                riddleReward = {
                                    lineIndex = 2,
                                    riddle = Riddle.SUMMER2025_RIDDLE_1
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_6",
                                personalContributionScoreRequired = 30,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 25 or 1E+07,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_7",
                                personalContributionScoreRequired = 40,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 30 or 2E+07,
                                reward = {
                                    paid = false,
                                    bedCoins = 2000
                                },
                                riddleReward = {
                                    lineIndex = 3,
                                    riddle = Riddle.SUMMER2025_RIDDLE_1
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_8",
                                personalContributionScoreRequired = 50,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 35 or 3.5E+07,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 5000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_1_reward_9",
                                globalTeamScoreRequired = 5E+07,
                                personalContributionScoreRequired = 60,
                                reward = {
                                    paid = false,
                                    crate = CrateType.DIAMOND_LUCKY_CRATE
                                }
                            }
                        }
                    },
                    {
                        key = "summer_2025_timed_goal_2",
                        maxGoalValue = 5E+06,
                        name = "Week 2",
                        description = "Open Treasure Chests",
                        endTime = 1752875999,
                        goalType = GlobalTeamTimedGoalType.SUMMER_2025_TREASURE_CHESTS,
                        startTime = RunService:IsStudio() and 1751666400 or 1752271200,
                        rewards = {
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_1",
                                personalContributionScoreRequired = 2,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 2 or 50000,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                },
                                riddleReward = {
                                    lineIndex = 0,
                                    riddle = Riddle.SUMMER2025_RIDDLE_2
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_2",
                                personalContributionScoreRequired = 3,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 5 or 1E+05,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 2000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_3",
                                personalContributionScoreRequired = 3,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 10 or 150000,
                                reward = {
                                    paid = false,
                                    bedCoins = 1000
                                },
                                riddleReward = {
                                    lineIndex = 1,
                                    riddle = Riddle.SUMMER2025_RIDDLE_2
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_4",
                                personalContributionScoreRequired = 6,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 15 or 2E+05,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 1,
                                        consumableType = ConsumableType.BATTLE_PASS_3X
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_5",
                                personalContributionScoreRequired = 9,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 20 or 3E+05,
                                reward = {
                                    paid = false,
                                    emote = EmoteType.SUMMER_INFERNAL_SHIELDER_CHEERS
                                },
                                riddleReward = {
                                    lineIndex = 2,
                                    riddle = Riddle.SUMMER2025_RIDDLE_2
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_6",
                                personalContributionScoreRequired = 12,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 25 or 4E+05,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_7",
                                personalContributionScoreRequired = 15,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 30 or 5E+05,
                                reward = {
                                    paid = false,
                                    bedCoins = 2000
                                },
                                riddleReward = {
                                    lineIndex = 3,
                                    riddle = Riddle.SUMMER2025_RIDDLE_2
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_8",
                                personalContributionScoreRequired = 18,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 35 or 6E+05,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 5000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_2_reward_9",
                                globalTeamScoreRequired = 7E+05,
                                personalContributionScoreRequired = 21,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 1,
                                        consumableType = ConsumableType.KIT_RENTAL_NORMAL
                                    }
                                }
                            }
                        }
                    },
                    {
                        key = "summer_2025_timed_goal_3",
                        maxGoalValue = 5E+06,
                        name = "Week 3",
                        description = "Kill Penguins in Survival Mode",
                        endTime = 1753480799,
                        goalType = GlobalTeamTimedGoalType.PENGUINS_KILLED,
                        startTime = RunService:IsStudio() and 1752271200 or 1752876000,
                        rewards = {
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_1",
                                personalContributionScoreRequired = 0,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 2 or 50000,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                },
                                riddleReward = {
                                    lineIndex = 0,
                                    riddle = Riddle.SUMMER2025_RIDDLE_3
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_2",
                                personalContributionScoreRequired = 10,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 5 or 150000,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 2000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_3",
                                personalContributionScoreRequired = 20,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 10 or 3E+05,
                                reward = {
                                    paid = false,
                                    bedCoins = 1000
                                },
                                riddleReward = {
                                    lineIndex = 1,
                                    riddle = Riddle.SUMMER2025_RIDDLE_3
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_4",
                                personalContributionScoreRequired = 30,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 15 or 6E+05,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 1,
                                        consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_5",
                                personalContributionScoreRequired = 60,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 20 or 950000,
                                reward = {
                                    paid = false,
                                    emote = EmoteType.ELDER_REEF
                                },
                                riddleReward = {
                                    lineIndex = 2,
                                    riddle = Riddle.SUMMER2025_RIDDLE_3
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_6",
                                personalContributionScoreRequired = 70,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 25 or 1350000,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_7",
                                personalContributionScoreRequired = 80,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 30 or 2E+06,
                                reward = {
                                    paid = false,
                                    bedCoins = 2000
                                },
                                riddleReward = {
                                    lineIndex = 3,
                                    riddle = Riddle.SUMMER2025_RIDDLE_3
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_8",
                                personalContributionScoreRequired = 90,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 35 or 3200000,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 5000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_3_reward_9",
                                globalTeamScoreRequired = 5E+06,
                                personalContributionScoreRequired = 100,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 1,
                                        consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                                    }
                                }
                            }
                        }
                    },
                    {
                        key = "summer_2025_timed_goal_4",
                        maxGoalValue = 2E+06,
                        name = "Week 4",
                        description = "Participate In A Match",
                        endTime = 1754085599,
                        goalType = GlobalTeamTimedGoalType.MATCHES_PLAYED,
                        startTime = RunService:IsStudio() and 1752876000 or 1753480800,
                        rewards = {
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_1",
                                globalTeamScoreRequired = 50000,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_2",
                                personalContributionScoreRequired = 1,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 5 or 1E+05,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 2000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_3",
                                personalContributionScoreRequired = 1,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 10 or 2E+05,
                                reward = {
                                    paid = false,
                                    bedCoins = 1000
                                },
                                riddleReward = {
                                    lineIndex = 1,
                                    riddle = Riddle.SUMMER2025_RIDDLE_4
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_4",
                                personalContributionScoreRequired = 2,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 15 or 4E+05,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 2,
                                        consumableType = ConsumableType.BATTLE_PASS_2X
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_5",
                                personalContributionScoreRequired = 3,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 20 or 7E+05,
                                reward = {
                                    paid = false,
                                    emote = EmoteType.DESSERT_MARINA
                                },
                                riddleReward = {
                                    lineIndex = 2,
                                    riddle = Riddle.SUMMER2025_RIDDLE_4
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_6",
                                personalContributionScoreRequired = 4,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 25 or 1E+06,
                                reward = {
                                    paid = false,
                                    crate = CrateType.LEVEL_UP_CRATE
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_7",
                                personalContributionScoreRequired = 5,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 30 or 1400000,
                                reward = {
                                    paid = false,
                                    bedCoins = 2000
                                },
                                riddleReward = {
                                    lineIndex = 3,
                                    riddle = Riddle.SUMMER2025_RIDDLE_4
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_8",
                                personalContributionScoreRequired = 6,
                                globalTeamScoreRequired = PlaceUtil.isStaging() and 35 or 1900000,
                                reward = {
                                    paid = false,
                                    eventCurrency = {
                                        amount = 5000,
                                        currency = EventCurrencyType.SUMMER_2025_CURRENCY
                                    }
                                }
                            },
                            {
                                globalTeamRewardId = "summer_2025_timed_goal_4_reward_9",
                                globalTeamScoreRequired = 2500000,
                                personalContributionScoreRequired = 7,
                                reward = {
                                    paid = false,
                                    consumable = {
                                        amount = 1,
                                        consumableType = ConsumableType.KIT_RENTAL_NORMAL
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        [GlobalTeamEventKey.THANKSGIVING_2026] = {
            displayName = "Thanksgiving 2026",
            useCombinedTeamScoresForRewards = true,
            needsLobbyUpdates = true,
            scoreManagedExternally = true,
            rewardsClaimedExternally = true,
            globalTeams = {
                {
                    displayName = "Cornucopia",
                    score = 0,
                    key = GlobalTeamKey.THANKSGIVING_2026_TEAM,
                    themeColor = Color3.fromRGB(245, 166, 35),
                    rewards = {}
                }
            },
            defaultTeam = GlobalTeamKey.THANKSGIVING_2026_TEAM,
            bedwarsEventType = EventType.THANKSGIVING_2026,
            sharedTeamRewards = {
                {
                    globalTeamRewardId = "thanksgiving2026_shared_1",
                    globalTeamScoreRequired = 1E+05,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        crate = CrateType.LEVEL_UP_CRATE
                    }
                },
                {
                    globalTeamRewardId = "thanksgiving2026_shared_2",
                    globalTeamScoreRequired = 250000,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        bedCoins = 5000
                    }
                },
                {
                    globalTeamRewardId = "thanksgiving2026_shared_3",
                    globalTeamScoreRequired = 1E+06,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        lobbyGadget = LobbyGadgetType.TURKEY
                    }
                },
                {
                    globalTeamRewardId = "thanksgiving2026_shared_4",
                    globalTeamScoreRequired = 2500000,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        lobbyGadget = LobbyGadgetType.TURKEY_MOUNT
                    }
                },
                {
                    globalTeamRewardId = "thanksgiving2026_shared_5",
                    globalTeamScoreRequired = 5E+06,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        crate = CrateType.KITSKIN_CRATE
                    }
                },
                {
                    globalTeamRewardId = "thanksgiving2026_shared_6",
                    globalTeamScoreRequired = 1.2E+07,
                    personalContributionScoreRequired = 1,
                    reward = {
                        paid = false,
                        bedCoins = 7000
                    }
                }
            }
        }
    }
}
