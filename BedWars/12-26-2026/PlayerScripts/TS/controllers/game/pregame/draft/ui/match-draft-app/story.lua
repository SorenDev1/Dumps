-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, OfflinePlayerUtil = out.ColorUtil, out.OfflinePlayerUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ClansReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "clan-reducer").ClansReducer
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local DraftReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "draft-reducer").DraftReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v2.Consumable, v2.ConsumableStatus
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local MatchDraftMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-mode").MatchDraftMode
local MatchDraftPhase = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-phase").MatchDraftPhase
local MatchDraftSelectorOption = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-selector-options").MatchDraftSelectorOption
local MatchDraftApp = RuntimeLib.import(script, script.Parent, "match-draft-app").MatchDraftApp

return function(p1) -- line: 27
    -- upvalues: ColorUtil (copy), OfflinePlayerUtil (copy), v1 (copy), src (copy), StoreProvider (copy), src2 (copy), Workspace (copy), ClansReducer (copy), ConsumableReducer (copy), BedwarsReducer (copy), DraftReducer (copy), GameReducer (copy), Consumable (copy), ConsumableStatus (copy), QueueType (copy), TeamColorHex (copy), BedwarsKitSkin (copy), BedwarsKit (copy), MatchDraftMode (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftApp (copy)
    local t1 = {
        {
            id = "1",
            name = "Blue",
            members = {
                [OfflinePlayerUtil.Dummy.Chase.userId] = OfflinePlayerUtil.Dummy.Chase,
                [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
                [OfflinePlayerUtil.Dummy.Asen.userId] = OfflinePlayerUtil.Dummy.Asen
            },
            color = ColorUtil.hexColor(TeamColorHex.lightBlue)
        },
        {
            id = "2",
            name = "Orange",
            members = {
                [OfflinePlayerUtil.Dummy.LongNameMan.userId] = OfflinePlayerUtil.Dummy.LongNameMan,
                [OfflinePlayerUtil.Dummy.DVwastaken.userId] = OfflinePlayerUtil.Dummy.DVwastaken
            },
            color = ColorUtil.hexColor(TeamColorHex.orange)
        }
    }

    local function v3() -- line: 47
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v4 = v1.values(BedwarsKit)

        local function v5(p2) -- line: 49
            -- upvalues: BedwarsKitSkin (copy)
            return {
                p2,
                BedwarsKitSkin.DEFAULT
            }
        end

        local v7 = table.create(#v4)

        for v8, v9 in v4 do
            local _ = v8 - 1

            v7[v8] = {
                v9,
                BedwarsKitSkin.DEFAULT
            }
        end

        return (v1.fromEntries(v7))
    end

    local v10 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer,
        Clans = ClansReducer,
        Consumable = ConsumableReducer,
        Draft = DraftReducer
    }), {
        Bedwars = {
            playerLevel = 20,
            freeKitLevel = 20,
            favoriteKits = {
                [BedwarsKit.CYBER] = true,
                [BedwarsKit.NAZAR] = true,
                [BedwarsKit.FROSTY_HAMMER] = true
            },
            ownedKits = { BedwarsKit.FROSTY_HAMMER },
            equippedKitSkins = v3()
        },
        Game = {
            myTeam = t1[1],
            teams = t1,
            queueType = QueueType.BEDWARS_RANKED_S16
        },
        Clans = {},
        Consumable = {
            record = {
                ["1"] = {
                    id = "1",
                    matchUsesLeft = 3,
                    status = ConsumableStatus.ACTIVE,
                    consumable = Consumable.BATTLE_PASS_2X
                },
                ["2"] = {
                    id = "2",
                    status = ConsumableStatus.ACTIVE,
                    consumable = Consumable.BATTLE_PASS_3X,
                    endTime = os.clock() + 86400
                }
            }
        },
        Draft = {
            draftMode = MatchDraftMode.MULTI_TEAM,
            sharedData = {
                draftEnded = false,
                completedPhases = {},
                matchDraftPhase = MatchDraftPhase.LOADING,
                matchDraftPhaseEndTime = Workspace:GetServerTimeNow() + 5,
                kitBans = {
                    ["1"] = { BedwarsKit.CYBER },
                    ["2"] = { BedwarsKit.AERY }
                }
            },
            teamData = {
                votedKitBans = {
                    [OfflinePlayerUtil.Dummy.oiogy.userId] = {
                        kit = BedwarsKit.BIGMAN,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    },
                    [OfflinePlayerUtil.Dummy.Bryan3838.userId] = {
                        kit = BedwarsKit.AGNI,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    },
                    [OfflinePlayerUtil.Dummy.Chase.userId] = {
                        kit = BedwarsKit.SLIME_TAMER,
                        selectorOption = MatchDraftSelectorOption.SELECT
                    },
                    [OfflinePlayerUtil.Dummy.Asen.userId] = {
                        kit = BedwarsKit.AIRBENDER,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    }
                },
                kitSelection = {
                    [OfflinePlayerUtil.Dummy.oiogy.userId] = {
                        kit = BedwarsKit.METAL_DETECTOR,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    },
                    [OfflinePlayerUtil.Dummy.Bryan3838.userId] = {
                        kit = BedwarsKit.SEAHORSE,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    },
                    [OfflinePlayerUtil.Dummy.Chase.userId] = {
                        kit = BedwarsKit.VOID_KNIGHT,
                        selectorOption = MatchDraftSelectorOption.SELECT
                    },
                    [OfflinePlayerUtil.Dummy.Asen.userId] = {
                        kit = BedwarsKit.BLOCK_KICKER,
                        selectorOption = MatchDraftSelectorOption.HOVER
                    }
                }
            },
            enemyTeamData = {
                ["2"] = {
                    playersVoted = {
                        [OfflinePlayerUtil.Dummy.DVwastaken.userId] = true
                    }
                }
            }
        }
    })
    local v11 = src.mount(src.createElement(StoreProvider, {
        store = v10
    }, {
        src.createElement(MatchDraftApp, {
            AppId = "MatchDraftApp",
            MapId = "to4_Blossom"
        })
    }), p1)

    return function() -- line: 169
        -- upvalues: v11 (copy), src (copy)
        return src.unmount(v11)
    end
end
