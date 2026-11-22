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
                queueType = QueueType.SUMMER_WARS,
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
                queueType = QueueType.BEDWARS_OG_TO4,
                DisplayGroupingData = {
                    Index = 7,
                    GroupToIndex = 3
                },
                Tag = PlayMenuCardTag.FUN
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.BLITZ_RANKED_DUELS,
                DisplayGroupingData = {
                    Index = 8,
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
                    OnClick = function() -- OnClick | line: 137
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.LobbyCustomMatchesController:openCustomMatchApp()
                    end
                },
                DisplayGroupingData = {
                    Index = 9
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.TRAINING_ROOM,
                DisplayGroupingData = {
                    Index = 10,
                    GroupToIndex = 9
                },
                cardProps = {
                    CardData = {
                        title = "PRACTICE"
                    },
                    OnClick = function(_, _) -- OnClick | line: 155
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.TrainingRoomLobbyController:clickQueue()
                    end
                }
            },
            {
                queueVariantType = self2.QUEUE_TYPE,
                queueType = QueueType.BEGINNER_TUTORIAL,
                DisplayGroupingData = {
                    Index = 11,
                    GroupToIndex = 9
                },
                cardProps = {
                    CardData = {
                        title = "TUTORIAL"
                    },
                    OnClick = function(_, _) -- OnClick | line: 170
                        -- upvalues: default (copy)
                        default.Client:Get("RespondedToTutorialPrompt"):CallServer(true)
                    end
                }
            }
        }
    }
}
local CLASSIC_QUEUE_SELECT = self.CLASSIC_QUEUE_SELECT
local t24 = {
    title = "SELECT A QUEUE",
    parentPage = self.GAME_SELECT,
    subtitle = {
        Text = "CLASSIC",
        Color3 = Color3.fromRGB(135, 145, 255)
    },
    HorizontalAlignment = Enum.HorizontalAlignment.Left
}
local t25 = {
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
local t26 = {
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
local t27 = {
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
local t28 = {
    queueVariantType = self2.QUEUE_TYPE,
    queueType = RankUtil.activeRankMeta.queueType,
    DisplayGroupingData = {
        Index = 3
    }
}
local t29 = {}
local v4 = getQueueMeta(RankUtil.activeRankMeta.queueType)

if v4 ~= nil then
    local v5 = string.split(v4.title, " ")

    local function v6(_, p6) -- line: 242
        return p6 ~= 1
    end

    local t31 = {}
    local n1 = 0

    for v7, v8 in v5 do
        if v7 - 1 ~= 1 == true then
            n1 += 1
            t31[n1] = v8
        end
    end

    v4 = table.concat(t31, " ")
end

if v4 == nil then
    v4 = "Ranked"
end

local t30 = {
    title = v4
}
local v9 = getQueueMeta(RankUtil.activeRankMeta.queueType)

t30.subtitle = if v9 ~= nil then v9.eventText else v9
t29.CardData = t30
t28.cardProps = t29
t24.queueCardVariants = {
    t25,
    t26,
    t27,
    t28,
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
t7[CLASSIC_QUEUE_SELECT] = t24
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
            queueType = QueueType.SURVIVAL,
            DisplayGroupingData = {
                Index = 16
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
                OnClick = function(_, _) -- OnClick | line: 569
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
                OnClick = function(p9, _) -- OnClick | line: 585
                    -- upvalues: KnitClient (copy), default (copy)
                    default.Client:Get("RespondedToTutorialPrompt"):CallServer(false)
                    KnitClient.Controllers.QueueController:joinQueue(p9.queueType)
                end
            }
        }
    }
}

return {
    getLobbyPlayMenuPageMeta = function(p11) -- getLobbyPlayMenuPageMeta | line: 593
        -- upvalues: t7 (copy)
        return t7[p11]
    end,
    getLobbyPlayMenuPage = function(p12) -- getLobbyPlayMenuPage | line: 596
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
    getFilteredQueueVariant = function(p13) -- getFilteredQueueVariant | line: 610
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
    mapQueueVariants = function(p14) -- mapQueueVariants | line: 624
        -- upvalues: v1 (copy), getQueueMeta (copy)
        local t37 = {}
        local v11 = #t37

        local function v12(p15) -- line: 628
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

        local t38 = {}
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
                t38[n2] = v16
            end
        end

        table.move(t38, 1, #t38, v11 + 1, t37)

        local function v18(p16, p17) -- line: 643
            return p16.DisplayGroupingData.Index < p17.DisplayGroupingData.Index
        end

        table.sort(t37, v18)

        local t39 = {}
        local v19 = -1

        if #t37 > 0 then
            local _math = math

            local function v20(p18) -- line: 652
                return p18.DisplayGroupingData.Index
            end

            local v21 = table.create(#t37)

            for v22, v23 in t37 do
                local _ = v22 - 1

                v21[v22] = v23.DisplayGroupingData.Index
            end

            local _unpack = unpack
            local v24 = table.pack(_unpack(v21))

            v19 = _math.max(table.unpack(v24, 1, v24.n))
        end

        local v25 = v19 + 1
        local t40 = {}

        for v26, v27 in t37 do
            local _ = v26 - 1

            if v27.DisplayGroupingData.MaxGroupSize ~= nil then
                t40[v27.DisplayGroupingData.Index] = true
            end

            if v27.DisplayGroupingData.GroupToIndex ~= nil then
                t40[v27.DisplayGroupingData.GroupToIndex] = true
            end
        end

        local function v28(p19) -- line: 681
            -- upvalues: p14 (copy), t39 (copy), v25 (ref), t40 (copy)
            if t40[p19.DisplayGroupingData.Index] ~= nil and t39[p19.DisplayGroupingData.Index] == nil then
                t39[p19.DisplayGroupingData.Index] = {
                    p19
                }
            end

            if p19.DisplayGroupingData.GroupToIndex == nil then
                return
            end

            local v29

            for v30, v31 in p14 do
                local _ = v30 - 1

                if v31.DisplayGroupingData.Index == p19.DisplayGroupingData.GroupToIndex == true then
                    v29 = v31
                    break
                end

                v29 = nil
            end

            if v29 ~= nil then
                v29 = v29.DisplayGroupingData.MaxGroupSize
            end

            if v29 == nil then
                v29 = 1e999
            end

            local v32 = false

            for _, v33 in t39 do
                local v34 = v33[1].DisplayGroupingData.Index == p19.DisplayGroupingData.GroupToIndex
                local v35 = v33[1].DisplayGroupingData.GroupToIndex == p19.DisplayGroupingData.GroupToIndex and v33[1].DisplayGroupingData.GroupToIndex ~= nil

                if v34 or v35 then
                    if v29 == 1e999 then
                        v32 = true
                        table.insert(v33, p19)
                        break
                    end

                    if #v33 < v29 then
                        v32 = true
                        table.insert(v33, p19)
                        break
                    end
                end
            end

            if v32 then
                return
            end

            while true do
                local v36 = v25

                if t39[v36] == nil then
                    break
                end

                v25 += 1
            end

            local v37 = v25

            t39[v37] = {
                p19
            }
            v25 += 1
        end

        for v38, v39 in t37 do
            v28(v39, v38 - 1, t37)
        end

        local function v40(p20) -- line: 746
            -- upvalues: t39 (copy), t40 (copy)
            local v41 = p20.DisplayGroupingData.GroupToIndex == nil and p20.DisplayGroupingData.MaxGroupSize == nil

            v41 = v41 and t40[p20.DisplayGroupingData.Index] == nil

            if v41 and t39[p20.DisplayGroupingData.Index] == nil then
                t39[p20.DisplayGroupingData.Index] = {
                    p20
                }
            end
        end

        for v42, v43 in t37 do
            v40(v43, v42 - 1, t37)
        end

        local t44 = {}
        local t45 = {}
        local t46 = {}
        local v44 = #t46
        local v45 = v1.keys(t39)

        table.move(v45, 1, #v45, v44 + 1, t46)

        local function v46(p21, p22) -- line: 770
            -- upvalues: t39 (copy)
            local v48 = t39[tonumber(p21)]
            local v50 = t39[tonumber(p22)]
            local _math = math

            local function v51(p23) -- line: 776
                return p23.DisplayGroupingData.Index
            end

            local v52 = table.create(#v48)

            for v53, v54 in v48 do
                local _ = v53 - 1

                v52[v53] = v54.DisplayGroupingData.Index
            end

            local _unpack = unpack
            local v55 = table.pack(_unpack(v52))
            local v56 = _math.min(table.unpack(v55, 1, v55.n))
            local _math2 = math

            local function v57(p24) -- line: 787
                return p24.DisplayGroupingData.Index
            end

            local v58 = table.create(#v50)

            for v59, v60 in v50 do
                local _ = v59 - 1

                v58[v59] = v60.DisplayGroupingData.Index
            end

            local _unpack2 = unpack
            local v61 = table.pack(_unpack2(v58))

            return v56 < _math2.min(table.unpack(v61, 1, v61.n))
        end

        table.sort(t46, v46)

        for _, v62 in t46 do
            local v63 = t39[tonumber(v62)]

            if v63 then
                table.insert(t44, v63)

                for v64, v65 in v63 do
                    local _ = v64 - 1

                    t45[v65.DisplayGroupingData.Index] = true
                end
            end
        end

        return t44
    end,
    LobbyPlayMenuPage = self,
    QueueVariantType = self2,
    LobbyPlayMenuPageMeta = t7
}
