-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local InventoryReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "reducers", "inventory-reducer").InventoryReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local TeamUpgradeApp = RuntimeLib.import(script, script.Parent, "team-upgrade-app").TeamUpgradeApp

return function(p1) -- line: 12
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), InventoryReducer (copy), BedwarsReducer (copy), GameReducer (copy), StudioQueueType (copy), BedPlatingUtil (copy), TeamUpgradeApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer,
        Inventory = InventoryReducer
    }), {
        Bedwars = {
            myTeamUpgrades = {},
            myBedTeamUpgrades = {},
            teamBedStatus = {
                [0] = BedPlatingUtil.BedStatus.BED_ALIVE
            }
        },
        Game = {
            queueType = StudioQueueType
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(TeamUpgradeApp, {
            AppId = "TeamUpgradeApp",
            TeamId = "0",
            IsHomeBase = false
        })
    }), p1)

    return function() -- line: 38
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
