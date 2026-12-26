-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out")
local PartyInvitesApp, PartyInvitesReducer, PartyReducer = out.PartyInvitesApp, out.PartyInvitesReducer, out.PartyReducer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer

return function(_) -- line: 12
    -- upvalues: OfflinePlayerUtil (copy), PartyInvitesApp (copy), PartyInvitesReducer (copy), PartyReducer (copy), src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Party = PartyReducer,
        PartyInvites = PartyInvitesReducer
    }), {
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
                        userId = OfflinePlayerUtil.Dummy.SnickTrix.userId
                    },
                    time = os.time() - 10
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(PartyInvitesApp, {
            AppId = "PARTY_INVITES"
        })
    }))

    return function() -- line: 41
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
