-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local SnakeShrineReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "snake-shrine-reducer").SnakeShrineReducer
local TeamBuffType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-type").TeamBuffType
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local InventoryReducer = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory", "reducers", "inventory-reducer").InventoryReducer
local SnakeShrineApp = RuntimeLib.import(script, script.Parent, "snake-shrine-app").SnakeShrineApp

return function(p1) -- line: 14
    -- upvalues: make (copy), src (copy), StoreProvider (copy), src2 (copy), Players (copy), GameReducer (copy), SnakeShrineReducer (copy), TeamBuffType (copy), InventoryUtil (copy), InventoryReducer (copy), SnakeShrineApp (copy)
    local function v1() -- line: 15
        return {
            item = nil
        }
    end

    if Players.LocalPlayer then
        InventoryUtil.getInventory(Players.LocalPlayer)
    else
        local _ = {
            hand = nil,
            backpack = nil,
            items = {},
            armor = { "empty", "empty", "empty" }
        }
    end

    local v2 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Inventory = InventoryReducer,
        SnakeShrine = SnakeShrineReducer
    }), {
        Game = {},
        Inventory = {},
        SnakeShrine = {
            activeBuffCounts = {
                [TeamBuffType.POISON_ARROW] = 3
            }
        }
    })
    local v3 = make("Part", {
        Name = "SnakeShrineInstance",
        Children = { make("Model", {}) }
    })

    v3:SetAttribute("Team", "1")

    local v4 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement(SnakeShrineApp, {
            AppId = "SnakeShrineApp",
            TeamId = "1",
            IsHomeBase = true,
            SnakeShrineInstance = v3
        })
    }), p1)

    return function() -- line: 54
        -- upvalues: v3 (copy), v4 (copy), src (copy)
        v3:Destroy()
        src.unmount(v4)
    end
end
