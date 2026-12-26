-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BattlePassReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "battle-pass-reducer").BattlePassReducer
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v1.Consumable, v1.ConsumableStatus
local MissionsApp = RuntimeLib.import(script, script.Parent, "missions-app").MissionsApp

return function(p1) -- line: 13
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), BattlePassReducer (copy), ConsumableReducer (copy), BedwarsReducer (copy), Consumable (copy), ConsumableStatus (copy), MissionsApp (copy)
    local v2 = src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer,
        BattlePass = BattlePassReducer,
        Consumable = ConsumableReducer
    }), {
        Bedwars = {
            playerLevel = 32
        },
        BattlePass = {
            paid = false
        },
        Consumable = {
            inventory = {
                ["0"] = {
                    id = "0",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.AUTO_COMPLETE_DAILY_MISSION_TICKET,
                    time = os.time()
                },
                ["1"] = {
                    id = "1",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                    time = os.time()
                },
                ["2"] = {
                    id = "2",
                    amount = 1,
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.AUTO_COMPLETE_WEEKLY_MISSION_TICKET,
                    time = os.time()
                }
            }
        }
    })
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement(MissionsApp, {
            AppId = "MissionsApp"
        })
    }), p1)

    return function() -- line: 58
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
