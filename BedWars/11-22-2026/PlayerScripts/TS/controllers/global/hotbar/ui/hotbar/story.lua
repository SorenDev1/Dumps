-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AppInfoReducer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AppInfoReducer
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out")
local PartyReducer, QueueState = out.PartyReducer, out.QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local AppReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "app-reducer").AppReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local InventoryReducer = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory", "reducers", "inventory-reducer").InventoryReducer
local HotbarApp = RuntimeLib.import(script, script.Parent, "hotbar-app").HotbarApp

return function(p1) -- line: 18
    -- upvalues: AppInfoReducer (copy), PartyReducer (copy), QueueState (copy), src (copy), StoreProvider (copy), src2 (copy), AppReducer (copy), BedwarsReducer (copy), GameReducer (copy), QueueType (copy), BedwarsKit (copy), OfflinePlayerUtil (copy), InventoryReducer (copy), HotbarApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer,
        Game = GameReducer,
        AppInfo = AppInfoReducer,
        App = AppReducer,
        Inventory = InventoryReducer,
        Party = PartyReducer
    }), {
        Bedwars = {
            kit = BedwarsKit.AERY
        },
        Game = {
            spectating = true,
            spectatingPlayer = nil,
            queueType = QueueType.BEDWARS_TEST,
            teams = {}
        },
        App = {
            showHotbarPartyControls = false
        },
        AppInfo = {
            openApps = {}
        },
        Inventory = {
            observedPlayer = nil,
            observedInventory = {
                hotbarSlot = 0,
                hotbar = {
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    },
                    {
                        item = nil
                    }
                },
                inventory = {
                    hand = nil,
                    backpack = nil,
                    items = {},
                    armor = {}
                },
                observedChest = {
                    items = {}
                }
            }
        },
        Party = {
            leader = OfflinePlayerUtil.Dummy.oiogy,
            queueState = QueueState.NONE
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, { src.createElement(HotbarApp) }), p1)

    return function() -- line: 86
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
