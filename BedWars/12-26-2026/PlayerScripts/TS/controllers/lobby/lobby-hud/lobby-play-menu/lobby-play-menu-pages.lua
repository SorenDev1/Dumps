-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local QueueGroupType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-type").QueueGroupType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueuePlaylistId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-playlist", "playlist").QueuePlaylistId
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PlayMenuCardTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "play-menu", "play-menu-tags").PlayMenuCardTag
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WELCOME = "WELCOME"
t1.WELCOME = "WELCOME"
self.GAME_SELECT = "GAME_SELECT"
t1.GAME_SELECT = "GAME_SELECT"
self.CLASSIC_QUEUE_SELECT = "CLASSIC_QUEUE_SELECT"
t1.CLASSIC_QUEUE_SELECT = "CLASSIC_QUEUE_SELECT"
self.LUCKY_BLOCK_QUEUE_SELECT = "LUCKY_BLOCK_QUEUE_SELECT"
t1.LUCKY_BLOCK_QUEUE_SELECT = "LUCKY_BLOCK_QUEUE_SELECT"
self.ARCADE_QUEUE_SELECT = "ARCADE_QUEUE_SELECT"
t1.ARCADE_QUEUE_SELECT = "ARCADE_QUEUE_SELECT"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.QUEUE_GROUP_TYPE = "queueGroupType"
t4.queueGroupType = "QUEUE_GROUP_TYPE"
self2.QUEUE_TYPE = "QUEUE_TYPE"
t4.QUEUE_TYPE = "QUEUE_TYPE"
self2.QUEUE_PLAYLIST = "QUEUE_PLAYLIST"
t4.QUEUE_PLAYLIST = "QUEUE_PLAYLIST"
self2.CARD = "CARD"
t4.CARD = "CARD"

local t7 = {
    [self.GAME_SELECT] = {
        title = "SELECT A GAME",
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        queueCardVariants = {
            {
                queueVariantType = self2.QUEUE_GROUP_TYPE,
                queueGroupType = QueueGroupType.BEDWARS_CLASSIC,
                DisplayGroupingData = {
                    Index = 0
                },
                Tag = PlayMenuCardTag.RECOMMENDED
            },
            {
                queueVariantType = self2.QUEUE_GROUP_TYPE,
                queueGroupType = QueueGroupType.BEDWARS_LUCKY_BLOCK,
                DisplayGroupingData = {
                    Index = 1
                },
                Tag = PlayMenuCardTag.FUN
            },
            {
                queueVariantType = self2.QUEUE_GROUP_TYPE,
                queueGroupType = QueueGroupType.ARCADE,
                DisplayGroupingData = {
                    Index = 2
                },
                Tag = PlayMenuCardTag.FAST
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.HALLOWEEN_2025_EVENT_PVE,
                DisplayGroupingData = {
                    Index = 3
                },
                Tag = PlayMenuCardTag.EVENT
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.HALLOWEEN_EVENT,
                DisplayGroupingData = {
                    Index = 4,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.EVENT
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.WINTER_EVENT,
                DisplayGroupingData = {
                    Index = 5,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.NEW,
                cardProps = {
                    CardData = {
                        subtitle = "EVENT"
                    }
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.SURVIVAL,
                DisplayGroupingData = {
                    Index = 6,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.NEW,
                cardProps = {
                    CardData = {
                        subtitle = "EVENT"
                    }
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.SUMMER_WARS,
                DisplayGroupingData = {
                    Index = 7,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.NEW,
                cardProps = {
                    CardData = {
                        subtitle = "EVENT"
                    }
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.BEDWARS_OG_TO4,
                DisplayGroupingData = {
                    Index = 8,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.FUN
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.BLITZ_RANKED_DUELS,
                DisplayGroupingData = {
                    Index = 9,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.NEW
            },
            {
                queueVariantType = self2.CARD,
                cardProps = {
                    CardData = {
                        title = "CUSTOMS",
                        subtitle = "JOIN, HOST, OR BROWSE",
                        description = "Create or join games with your own rules. Invite friends, choose maps, and build whatever you want for a unique BedWars experience.",
                        backgroundImages = { images.ui.custom_match.custom_match_menu_background }
                    },
                    OnClick = function() -- OnClick | line: 150
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.LobbyCustomMatchesController:openCustomMatchApp()
                    end
                },
                DisplayGroupingData = {
                    Index = 10
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.TRAINING_ROOM,
                DisplayGroupingData = {
                    Index = 11,
                    GroupToIndex = 10
                },
                cardProps = {
                    CardData = {
                        title = "PRACTICE"
                    },
                    OnClick = function(_, _) -- OnClick | line: 168
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.TrainingRoomLobbyController:clickQueue()
                    end
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.BEGINNER_TUTORIAL,
                DisplayGroupingData = {
                    Index = 12,
                    GroupToIndex = 10
                },
                cardProps = {
                    CardData = {
                        title = "TUTORIAL"
                    },
                    OnClick = function(_, _) -- OnClick | line: 183
                        -- upvalues: default (copy)
                        default.Client:Get("RespondedToTutorialPrompt"):CallServer(true)
                    end
                }
            }
        }
    }
}
local CLASSIC_QUEUE_SELECT = self.CLASSIC_QUEUE_SELECT
local t25 = {
    title = "SELECT A QUEUE",
    parentPage = self.GAME_SELECT,
    subtitle = {
        Text = "CLASSIC",
        Color3 = Color3.fromRGB(135, 145, 255)
    },
    HorizontalAlignment = Enum.HorizontalAlignment.Left
}
local t26 = {
    queueVariantType = self2.QUEUE_TYPE,
    queueType = QueueType.BEDWARS_TO4,
    DisplayGroupingData = {
        Index = 0
    },
    cardProps = {
        CardData = {
            title = "SQUADS"
        }
    },
    Tag = PlayMenuCardTag.RECOMMENDED
}
local t27 = {
    queueVariantType = self2.QUEUE_TYPE,
    queueType = QueueType.BEDWARS_TO2,
    DisplayGroupingData = {
        Index = 1,
        MaxGroupSize = 2
    },
    cardProps = {
        CardData = {
            title = "DOUBLES"
        }
    }
}
local t28 = {
    queueVariantType = self2.QUEUE_TYPE,
    queueType = QueueType.BEDWARS_TO1,
    DisplayGroupingData = {
        Index = 2,
        GroupToIndex = 1
    },
    cardProps = {
        CardData = {
            title = "SOLOS"
        }
    }
}
local t29 = {
    queueVariantType = self2.QUEUE_TYPE,
    queueType = RankUtil.activeRankMeta.queueType,
    DisplayGroupingData = {
        Index = 3
    }
}
local t30 = {}
local v4 = getQueueMeta(RankUtil.activeRankMeta.queueType)

if v4 ~= nil then
    local v5 = string.split(v4.title, " ")

    local function v6(_, p6) -- line: 255
        return p6 ~= 1
    end

    local t32 = {}
    local n1 = 0

    for v7, v8 in v5 do
        if v7 - 1 ~= 1 == true then
            n1 += 1
            t32[n1] = v8
        end
    end

    v4 = table.concat(t32, " ")
end

if v4 == nil then
    v4 = "Ranked"
end

local t31 = {
    title = v4
}
local v9 = getQueueMeta(RankUtil.activeRankMeta.queueType)

t31.subtitle = if v9 ~= nil then v9.eventText else v9
t30.CardData = t31
t29.cardProps = t30
t25.queueCardVariants = {
    t26,
    t27,
    t28,
    t29,
    {
        queueVariantType = self2.QUEUE_TYPE,
        queueType = QueueType.BEDWARS_5v5,
        DisplayGroupingData = {
            Index = 4,
            MaxGroupSize = 2
        },
        cardProps = {
            CardData = {
                title = "5v5"
            }
        }
    },
    {
        queueVariantType = self2.QUEUE_TYPE,
        queueType = QueueType.BEDWARS_20v20,
        DisplayGroupingData = {
            Index = 5,
            GroupToIndex = 4
        },
        cardProps = {
            CardData = {
                title = "30v30"
            }
        },
        Tag = PlayMenuCardTag.FUN
    },
    {
        queueVariantType = self2.QUEUE_TYPE,
        queueType = QueueType.BEDWARS_16v16,
        DisplayGroupingData = {
            Index = 5,
            GroupToIndex = 4
        },
        cardProps = {
            CardData = {
                title = "16v16"
            }
        },
        Tag = PlayMenuCardTag.FUN
    },
    {
        queueVariantType = self2.QUEUE_TYPE,
        queueType = QueueType.BEDWARS_VOICE_CHAT,
        DisplayGroupingData = {
            Index = 6
        },
        cardProps = {
            CardData = {
                title = "VOICE CHAT",
                subtitle = "SQUADS"
            }
        }
    }
}
t7[CLASSIC_QUEUE_SELECT] = t25
t7[self.LUCKY_BLOCK_QUEUE_SELECT] = {
    title = "SELECT A QUEUE",
    parentPage = self.GAME_SELECT,
    subtitle = {
        Text = "LUCKY BLOCK",
        Color3 = Color3.fromRGB(255, 235, 102)
    },
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    queueCardVariants = {
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_LUCKY_BLOCK,
            DisplayGroupingData = {
                Index = 0
            },
            cardProps = {
                CardData = {
                    title = "SQUADS"
                }
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_LUCKY_BLOCK_TO2,
            DisplayGroupingData = {
                Index = 1
            },
            cardProps = {
                CardData = {
                    title = "DOUBLES"
                }
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.LB_ONEBLOCK,
            DisplayGroupingData = {
                Index = 2,
                MaxGroupSize = 2
            },
            cardProps = {
                CardData = {
                    title = "SOLOS"
                }
            },
            Tag = PlayMenuCardTag.FUN
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.LB_ONEBLOCK_TO2,
            DisplayGroupingData = {
                Index = 3,
                GroupToIndex = 2
            },
            cardProps = {
                CardData = {
                    title = "DOUBLES"
                }
            },
            Tag = PlayMenuCardTag.FUN
        }
    }
}
t7[self.ARCADE_QUEUE_SELECT] = {
    title = "SELECT A QUEUE",
    parentPage = self.GAME_SELECT,
    subtitle = {
        Text = "ARCADE",
        Color3 = Color3.fromRGB(255, 135, 135)
    },
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    queueCardVariants = {
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.SKYWARS_TO2,
            DisplayGroupingData = {
                Index = 0
            },
            cardProps = {
                CardData = {
                    title = "SKYWARS",
                    subtitle = "DOUBLES"
                }
            }
        },
        {
            queueVariantType = self2.QUEUE_PLAYLIST,
            queuePlaylistId = QueuePlaylistId.ARCADE,
            DisplayGroupingData = {
                Index = 1,
                MaxGroupSize = 2
            }
        },
        {
            queueVariantType = self2.QUEUE_PLAYLIST,
            queuePlaylistId = QueuePlaylistId.PVP,
            DisplayGroupingData = {
                Index = 2,
                GroupToIndex = 1
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BLOCK_HUNT,
            DisplayGroupingData = {
                Index = 3,
                MaxGroupSize = 2
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.ROYALE,
            DisplayGroupingData = {
                Index = 4,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BATTLE_ROYALE,
            DisplayGroupingData = {
                Index = 5,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.GUN_GAME,
            DisplayGroupingData = {
                Index = 6,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.INFECTED,
            DisplayGroupingData = {
                Index = 7,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_NB4,
            DisplayGroupingData = {
                Index = 8,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_OG_TO4,
            DisplayGroupingData = {
                Index = 9,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.SKULL_DROP,
            DisplayGroupingData = {
                Index = 10,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.HYPER_GEN_TO4,
            DisplayGroupingData = {
                Index = 11,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.COMBINED_KIT_TO4,
            DisplayGroupingData = {
                Index = 12,
                GroupToIndex = 3
            },
            Tag = PlayMenuCardTag.FUN
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.ALL_RANDOM_KIT_TO4,
            DisplayGroupingData = {
                Index = 13,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.MINE_WARS,
            DisplayGroupingData = {
                Index = 14,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.OVERPOWERED,
            DisplayGroupingData = {
                Index = 15,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BRIDGE_DUEL,
            DisplayGroupingData = {
                Index = 17,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BRIDGE_DUEL_TO2,
            DisplayGroupingData = {
                Index = 18,
                GroupToIndex = 3
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_DUELS,
            DisplayGroupingData = {
                Index = 19,
                MaxGroupSize = 2
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.WINSTREAK_1v1,
            DisplayGroupingData = {
                Index = 20,
                GroupToIndex = 19
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.CUSTOM_KIT,
            DisplayGroupingData = {
                Index = 21,
                MaxGroupSize = 2
            }
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.CUSTOM_KIT_CREATION,
            DisplayGroupingData = {
                Index = 22,
                GroupToIndex = 21
            }
        }
    }
}
t7[self.WELCOME] = {
    title = "WELCOME",
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    queueCardVariants = {
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEGINNER_TUTORIAL,
            DisplayGroupingData = {
                Index = 0
            },
            cardProps = {
                CardData = {
                    title = "TUTORIAL"
                },
                OnClick = function(_, _) -- OnClick | line: 576
                    -- upvalues: default (copy)
                    default.Client:Get("RespondedToTutorialPrompt"):CallServer(true)
                end
            },
            Tag = PlayMenuCardTag.RECOMMENDED
        },
        {
            queueVariantType = self2.QUEUE_TYPE,
            queueType = QueueType.BEDWARS_TO4,
            DisplayGroupingData = {
                Index = 1
            },
            cardProps = {
                CardData = {
                    title = "QUICKPLAY",
                    subtitle = "CLASSIC SQUADS"
                },
                OnClick = function(p9, _) -- OnClick | line: 592
                    -- upvalues: KnitClient (copy), default (copy)
                    default.Client:Get("RespondedToTutorialPrompt"):CallServer(false)
                    KnitClient.Controllers.QueueController:joinQueue(p9.queueType)
                end
            }
        }
    }
}

return {
    getLobbyPlayMenuPageMeta = function(p11) -- getLobbyPlayMenuPageMeta | line: 600
        -- upvalues: t7 (copy)
        return t7[p11]
    end,
    getLobbyPlayMenuPage = function(p12) -- getLobbyPlayMenuPage | line: 603
        -- upvalues: QueueGroupType (copy), self (copy)
        if p12 == QueueGroupType.BEDWARS_CLASSIC then
            return self.CLASSIC_QUEUE_SELECT
        end

        if p12 == QueueGroupType.BEDWARS_LUCKY_BLOCK then
            return self.LUCKY_BLOCK_QUEUE_SELECT
        end

        if p12 == QueueGroupType.ARCADE then
            return self.ARCADE_QUEUE_SELECT
        end

        error(error("No LobbyPlayMenuPage for: " .. p12))
    end,
    getFilteredQueueVariant = function(p13) -- getFilteredQueueVariant | line: 617
        -- upvalues: getQueueMeta (copy)
        local queueType = p13.queueType

        if queueType then
            local v10 = getQueueMeta(queueType)

            return if v10 and not v10.disabled and not v10.queueFromPlaylistOnly then p13 else nil
        end

        if p13.queuePlaylistId then
        end

        return p13
    end,
    mapQueueVariants = function(p14) -- mapQueueVariants | line: 631
        -- upvalues: v1 (copy), getQueueMeta (copy)
        local t38 = {}
        local v11 = #t38

        local function v12(p15) -- line: 635
            -- upvalues: getQueueMeta (copy)
            local queueType = p15.queueType

            if queueType then
                local v13 = getQueueMeta(queueType)

                return if v13 and not v13.disabled and not v13.queueFromPlaylistOnly then p15 else nil
            end

            if p15.queuePlaylistId then
            end

            return p15
        end

        local t39 = {}
        local n2 = 0

        for v14, v15 in p14 do
            local _ = v14 - 1
            local queueType = v15.queueType
            local v16

            if queueType then
                local v17 = getQueueMeta(queueType)

                if v17 and not v17.disabled and not v17.queueFromPlaylistOnly then
                    v16 = v15
                end
            else
                v16 = v15

                if v15.queuePlaylistId then
                end
            end

            if v16 ~= nil then
                n2 += 1
                t39[n2] = v16
            end
        end

        table.move(t39, 1, #t39, v11 + 1, t38)

        local function v18(p16, p17) -- line: 650
            return p16.DisplayGroupingData.Index < p17.DisplayGroupingData.Index
        end

        table.sort(t38, v18)

        local t40 = {}
        local v19 = -1

        if #t38 > 0 then
            local _math = math

            local function v20(p18) -- line: 659
                return p18.DisplayGroupingData.Index
            end

            local v22 = table.create(#t38)

            for v23, v24 in t38 do
                local _ = v23 - 1

                v22[v23] = v24.DisplayGroupingData.Index
            end

            local _unpack = unpack
            local v25 = table.pack(_unpack(v22))

            v19 = _math.max(table.unpack(v25, 1, v25.n))
        end

        local v26 = v19 + 1
        local t41 = {}

        for v27, v28 in t38 do
            local _ = v27 - 1

            if v28.DisplayGroupingData.MaxGroupSize ~= nil then
                t41[v28.DisplayGroupingData.Index] = true
            end

            if v28.DisplayGroupingData.GroupToIndex ~= nil then
                t41[v28.DisplayGroupingData.GroupToIndex] = true
            end
        end

        local function v29(p19) -- line: 688
            -- upvalues: p14 (copy), t40 (copy), v26 (ref), t41 (copy)
            if t41[p19.DisplayGroupingData.Index] ~= nil and t40[p19.DisplayGroupingData.Index] == nil then
                t40[p19.DisplayGroupingData.Index] = {
                    p19
                }
            end

            if p19.DisplayGroupingData.GroupToIndex == nil then
                return
            end

            local v30

            for v31, v32 in p14 do
                local _ = v31 - 1

                if v32.DisplayGroupingData.Index == p19.DisplayGroupingData.GroupToIndex == true then
                    v30 = v32
                    break
                end

                v30 = nil
            end

            if v30 ~= nil then
                v30 = v30.DisplayGroupingData.MaxGroupSize
            end

            if v30 == nil then
                v30 = 1e999
            end

            local v33 = false

            for _, v34 in t40 do
                local v35 = v34[1].DisplayGroupingData.Index == p19.DisplayGroupingData.GroupToIndex
                local v36 = v34[1].DisplayGroupingData.GroupToIndex == p19.DisplayGroupingData.GroupToIndex and v34[1].DisplayGroupingData.GroupToIndex ~= nil

                if v35 or v36 then
                    if v30 == 1e999 then
                        v33 = true
                        table.insert(v34, p19)
                        break
                    end

                    if #v34 < v30 then
                        v33 = true
                        table.insert(v34, p19)
                        break
                    end
                end
            end

            if v33 then
                return
            end

            while true do
                local v37 = v26

                if t40[v37] == nil then
                    break
                end

                v26 += 1
            end

            local v38 = v26

            t40[v38] = {
                p19
            }
            v26 += 1
        end

        for v39, v40 in t38 do
            v29(v40, v39 - 1, t38)
        end

        local function v41(p20) -- line: 753
            -- upvalues: t40 (copy), t41 (copy)
            local v42 = p20.DisplayGroupingData.GroupToIndex == nil and p20.DisplayGroupingData.MaxGroupSize == nil

            v42 = v42 and t41[p20.DisplayGroupingData.Index] == nil

            if v42 and t40[p20.DisplayGroupingData.Index] == nil then
                t40[p20.DisplayGroupingData.Index] = {
                    p20
                }
            end
        end

        for v43, v44 in t38 do
            v41(v44, v43 - 1, t38)
        end

        local t45 = {}
        local t46 = {}
        local t47 = {}
        local v45 = #t47
        local v46 = v1.keys(t40)

        table.move(v46, 1, #v46, v45 + 1, t47)

        local function v47(p21, p22) -- line: 777
            -- upvalues: t40 (copy)
            local v49 = t40[tonumber(p21)]
            local v51 = t40[tonumber(p22)]
            local _math = math

            local function v52(p23) -- line: 783
                return p23.DisplayGroupingData.Index
            end

            local v54 = table.create(#v49)

            for v55, v56 in v49 do
                local _ = v55 - 1

                v54[v55] = v56.DisplayGroupingData.Index
            end

            local _unpack = unpack
            local v57 = table.pack(_unpack(v54))
            local v58 = _math.min(table.unpack(v57, 1, v57.n))
            local _math2 = math

            local function v59(p24) -- line: 794
                return p24.DisplayGroupingData.Index
            end

            local v61 = table.create(#v51)

            for v62, v63 in v51 do
                local _ = v62 - 1

                v61[v62] = v63.DisplayGroupingData.Index
            end

            local _unpack2 = unpack
            local v64 = table.pack(_unpack2(v61))

            return v58 < _math2.min(table.unpack(v64, 1, v64.n))
        end

        table.sort(t47, v47)

        for _, v65 in t47 do
            local v66 = t40[tonumber(v65)]

            if v66 then
                table.insert(t45, v66)

                for v67, v68 in v66 do
                    local _ = v67 - 1

                    t46[v68.DisplayGroupingData.Index] = true
                end
            end
        end

        return t45
    end,
    LobbyPlayMenuPage = self,
    QueueVariantType = self2,
    LobbyPlayMenuPageMeta = t7
}
