-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local InventoryReducer = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory", "reducers", "inventory-reducer").InventoryReducer
local BedwarsItemShopApp = RuntimeLib.import(script, script.Parent, "bedwars-item-shop-app").BedwarsItemShopApp

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), QueueType (copy), InventoryReducer (copy), BedwarsItemShopApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Inventory = InventoryReducer
    }), {
        Game = {
            queueType = QueueType.BEDWARS_TO4
        },
        Inventory = {}
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(BedwarsItemShopApp, {
            AppId = "BedwarsItemShopApp",
            IsHomeBase = true
        })
    }), p1)

    return function() -- line: 28
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
