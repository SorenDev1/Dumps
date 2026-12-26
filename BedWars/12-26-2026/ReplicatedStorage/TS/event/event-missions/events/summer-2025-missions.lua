-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local GlobalTeamEventKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamEventKey
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "daily_collection",
        name = "Collect 30 Shell",
        rewardAmount = 2000,
        layoutOrder = 1,
        guaranteedSelection = true,
        stages = {
            {
                type = "CollectShellCoins",
                progress = 30
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 25,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        metaId = "daily_collection_2",
        name = "Collect 15 Shell (Losing Team Only)",
        rewardAmount = 0,
        layoutOrder = 1,
        guaranteedSelection = true,
        stages = {
            {
                type = "CollectShellCoins",
                progress = 15
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 25,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        },
        globalTeamConfig = {
            activeIf = "LOSING",
            eventKey = GlobalTeamEventKey.SUMMER_2025
        }
    },
    {
        name = "Break 2 beds",
        rewardAmount = 2000,
        stages = {
            {
                type = "BedBreak",
                progress = 2
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Perform 2 final kills",
        rewardAmount = 2000,
        stages = {
            {
                type = "FinalKill",
                progress = 2
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Deal 1,000 damage to other players",
        rewardAmount = 2000,
        stages = {
            {
                type = "PlayerDamage",
                progress = 2000
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Kill 4 other players",
        rewardAmount = 2000,
        stages = {
            {
                type = "PlayerKill",
                progress = 4
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Purchase the Crossbow",
        rewardAmount = 2000,
        stages = {
            {
                type = "ShopPurchase",
                progress = 1,
                resource = ItemType.WOOD_CROSSBOW or ItemType.FLOWER_CROSSBOW or ItemType.TACTICAL_CROSSBOW or ItemType.FALCONER_CROSSBOW
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Research 2 enchants",
        rewardAmount = 2000,
        stages = {
            {
                type = "GetEnchant",
                progress = 2
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Purchase Obsidian Blocks",
        rewardAmount = 2000,
        stages = {
            {
                type = "ShopPurchase",
                progress = 2,
                resource = ItemType.OBSIDIAN
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 20,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    }
}
local t13 = {}
local v1 = #t13

table.move(t1, 1, #t1, v1 + 1, t13)

local v2 = EventMissionsUtil.generateMissions(t13, EventCurrencyType.SUMMER_2025_CURRENCY)
local t14 = {
    {
        metaId = "weekly_collection",
        name = "Collect 150 Shells",
        rewardAmount = 6000,
        layoutOrder = 1,
        guaranteedSelection = true,
        stages = {
            {
                type = "CollectShellCoins",
                progress = 150
            }
        },
        currencyReward = EventCurrencyType.SUMMER_2025_CURRENCY,
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 100,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Play 15 Games",
        rewardAmount = 6000,
        stages = {
            {
                type = "GamePlay",
                progress = 15
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Spend 70 Diamonds",
        rewardAmount = 6000,
        stages = {
            {
                type = "SpendResource",
                progress = 70,
                resource = ItemType.DIAMOND
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Break 8 Beds",
        rewardAmount = 6000,
        stages = {
            {
                type = "BedBreak",
                progress = 8
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Perform 15 final kills",
        rewardAmount = 6000,
        stages = {
            {
                type = "FinalKill",
                progress = 15
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Deal 12,000 damage to other players",
        rewardAmount = 6000,
        stages = {
            {
                type = "PlayerDamage",
                progress = 12000
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Kill 40 other players",
        rewardAmount = 6000,
        stages = {
            {
                type = "PlayerKill",
                progress = 40
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Win 12 Games",
        rewardAmount = 6000,
        stages = {
            {
                type = "GameWin",
                progress = 12
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Earn 21,600 points from time spent playing games",
        rewardAmount = 6000,
        stages = {
            {
                type = "GamePlayTime",
                progress = 21600
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    },
    {
        name = "Spend 80 Emeralds",
        rewardAmount = 6000,
        stages = {
            {
                type = "SpendResource",
                progress = 80,
                resource = ItemType.EMERALD
            }
        },
        reward = {
            name = "Shell Contributions",
            icon = BedwarsImageId.SHELL_COIN,
            rewards = {
                {
                    paid = false,
                    globalTeamCurrency = {
                        amount = 75,
                        eventKey = GlobalTeamEventKey.SUMMER_2025
                    }
                }
            }
        }
    }
}
local t15 = {}
local v3 = #t15

table.move(t14, 1, #t14, v3 + 1, t15)

return {
    DAILY_SHELL_COINS_REQUIRED = 30,
    WEEKLY_SHELL_COINS_REQUIRED = 150,
    Summer_2025_Extended_Daily_Missions = v2,
    Summer_2025_Extended_Weekly_Missions = EventMissionsUtil.generateMissions(t15, EventCurrencyType.SUMMER_2025_CURRENCY)
}
