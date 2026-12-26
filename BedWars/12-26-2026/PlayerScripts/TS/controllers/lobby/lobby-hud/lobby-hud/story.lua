-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out")
local PartyInvitesReducer, PartyReducer, QueueState = out.PartyInvitesReducer, out.PartyReducer, out.QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ClansReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "clan-reducer").ClansReducer
local EventReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "event-reducer").EventReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local EventShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item").EventShopItem
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyHudMain = RuntimeLib.import(script, script.Parent, "lobby-hud-main", "lobby-hud-main").LobbyHudMain
local LobbyHudSide = RuntimeLib.import(script, script.Parent, "lobby-hud-side", "lobby-hud-side").LobbyHudSide

return function(p1) -- line: 26
    -- upvalues: OfflinePlayerUtil (copy), PartyInvitesReducer (copy), PartyReducer (copy), QueueState (copy), src (copy), StoreProvider (copy), src2 (copy), ClansReducer (copy), EventReducer (copy), BedwarsReducer (copy), LobbyReducer (copy), ClientStore (copy), EventMeta (copy), EventType (copy), EventMissionsUtil (copy), EventShopItem (copy), EventUtil (copy), BedwarsKit (copy), EmoteType (copy), KillEffectType (copy), LobbyHudMain (copy), LobbyHudSide (copy)
    local EGG_HUNT_2024 = EventType.EGG_HUNT_2024
    local v1 = EventMeta[EGG_HUNT_2024]
    local t1 = {}

    for v2, v3 in v1.missionGenerators do
        local _ = v2 - 1
        local v4 = EventMissionsUtil.convertMissionsToDataStore(EGG_HUNT_2024, v3.pool, v3.id)

        t1[v3.id] = v4
    end

    local v5 = src2.combineReducers({
        Bedwars = BedwarsReducer,
        Party = PartyReducer,
        PartyInvites = PartyInvitesReducer,
        Clans = ClansReducer,
        Event = EventReducer,
        Lobby = LobbyReducer
    })
    local t2 = {
        Lobby = {
            robuxStore = {
                newPlayerBundleData = {
                    purchased = false,
                    expiresAt = os.time() + 86400
                }
            }
        },
        Bedwars = {
            bedCoins = 9999999999,
            playerLevel = 20,
            kit = BedwarsKit.ALCHEMIST,
            kits = {
                BedwarsKit.NONE,
                BedwarsKit.ALCHEMIST
            },
            milestoneRewardsClaimed = {}
        }
    }
    local t3 = {}
    local t4 = {}

    for v6, v7 in OfflinePlayerUtil.Dummy.SnickTrix do
        t4[v6] = v7
    end

    t4.displayName = "SnickTrix"
    t3.leader = t4

    local t5 = {
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook,
        OfflinePlayerUtil.Dummy.Vorlias,
        OfflinePlayerUtil.Dummy.spleenhook
    }

    local function v8(p2) -- line: 76
        local t6 = {}

        for v9, v10 in p2 do
            t6[v9] = v10
        end

        t6.displayName = p2.name

        return t6
    end

    local v12 = table.create(#t5)

    for v13, v14 in t5 do
        local _ = v13 - 1
        local t7 = {}

        for v15, v16 in v14 do
            t7[v15] = v16
        end

        t7.displayName = v14.name
        v12[v13] = t7
    end

    t3.members = v12
    t3.queueData = nil
    t3.queueState = QueueState.NONE
    t3.outgoingInviteUserIds = {}
    t2.Party = t3
    t2.PartyInvites = {
        incomingInvites = {
            {
                fromPlayer = {
                    name = "SnickTrix",
                    userId = OfflinePlayerUtil.Dummy.SnickTrix.userId
                },
                time = os.time()
            },
            {
                fromPlayer = {
                    name = "spleenhook",
                    userId = OfflinePlayerUtil.Dummy.spleenhook.userId
                },
                time = os.time() - 10
            }
        }
    }
    t2.Clans = {
        myClanId = "1"
    }

    local t8 = {}
    local t9 = {}

    for v17, v18 in EventUtil.makeStarterEventData() do
        t9[v17] = v18
    end

    t9.events = {
        [EventType.EGG_HUNT_2024] = {
            itemsPurchased = {
                {
                    item = EventShopItem.HALLOWEEN_EMOTE,
                    time = os.time()
                }
            },
            missionsClaimed = {},
            claimedEggs = {}
        }
    }
    t8.profileData = t9
    t8.activeMissions = {
        [EGG_HUNT_2024] = t1
    }
    t2.Event = t8

    local v19 = src2.Store.new(v5, t2)
    local v20 = src.mount(src.createElement(StoreProvider, {
        store = v19
    }, {
        src.createElement(LobbyHudMain, {
            AppId = "LobbyHudMain"
        })
    }), p1)
    local v21 = src.mount(src.createElement(StoreProvider, {
        store = v19
    }, {
        src.createElement(LobbyHudSide, {
            AppId = "LobbyHudSide"
        })
    }), p1)

    ClientStore:dispatch({
        type = "LobbyAddRewardsToDisplay",
        rewards = {
            {
                paid = false,
                clanShopContribution = 1000
            },
            {
                paid = false,
                killEffect = KillEffectType.BOXING_GLOVE
            },
            {
                paid = false,
                emote = EmoteType.DISCO
            },
            {
                paid = false,
                emote = EmoteType.PENGUIN_DISCO
            },
            {
                paid = false,
                clanShopContribution = 1000
            },
            {
                paid = false,
                killEffect = KillEffectType.BOXING_GLOVE
            },
            {
                paid = false,
                emote = EmoteType.DISCO
            },
            {
                paid = false,
                emote = EmoteType.PENGUIN_DISCO
            },
            {
                paid = false,
                clanShopContribution = 1000
            },
            {
                paid = false,
                killEffect = KillEffectType.BOXING_GLOVE
            },
            {
                paid = false,
                emote = EmoteType.DISCO
            },
            {
                paid = false,
                emote = EmoteType.PENGUIN_DISCO
            },
            {
                paid = false,
                clanShopContribution = 1000
            },
            {
                paid = false,
                killEffect = KillEffectType.BOXING_GLOVE
            },
            {
                paid = false,
                emote = EmoteType.DISCO
            },
            {
                paid = false,
                emote = EmoteType.PENGUIN_DISCO
            }
        }
    })

    return function() -- line: 217
        -- upvalues: v20 (copy), v21 (copy), src (copy)
        src.unmount(v20)
        src.unmount(v21)
    end
end
