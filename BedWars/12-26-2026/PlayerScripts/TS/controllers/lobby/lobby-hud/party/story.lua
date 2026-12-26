-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out")
local PartyApp, PartyInvitesReducer, PartyReducer, QueueState = out.PartyApp, out.PartyInvitesReducer, out.PartyReducer, out.QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer

return function(p1) -- line: 13
    -- upvalues: OfflinePlayerUtil (copy), PartyApp (copy), PartyInvitesReducer (copy), PartyReducer (copy), QueueState (copy), src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Party = PartyReducer,
        PartyInvites = PartyInvitesReducer
    }), {
        Party = {
            queueData = nil,
            leader = OfflinePlayerUtil.Dummy.oiogy,
            members = {
                OfflinePlayerUtil.Dummy.SnickTrix,
                OfflinePlayerUtil.Dummy.spleenhook,
                OfflinePlayerUtil.Dummy.grilme99,
                OfflinePlayerUtil.Dummy.grilme99
            },
            queueState = QueueState.NONE,
            outgoingInviteUserIds = {}
        },
        PartyInvites = {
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
                },
                {
                    fromPlayer = {
                        name = "Sprux",
                        userId = OfflinePlayerUtil.Dummy.oiogy.userId
                    },
                    time = os.time()
                },
                {
                    fromPlayer = {
                        name = "Bryan3838",
                        userId = OfflinePlayerUtil.Dummy.Bryan3838.userId
                    },
                    time = os.time() - 10
                },
                {
                    fromPlayer = {
                        name = "AsenDev",
                        userId = OfflinePlayerUtil.Dummy.Asen.userId
                    },
                    time = os.time()
                },
                {
                    fromPlayer = {
                        name = "Rascal",
                        userId = OfflinePlayerUtil.Dummy.Rascal.userId
                    },
                    time = os.time()
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(PartyApp, {
            AppId = "PARTY"
        })
    }), p1)

    return function() -- line: 73
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
