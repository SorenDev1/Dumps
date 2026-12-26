-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v1.Consumable, v1.ConsumableStatus
local CratePickerApp = RuntimeLib.import(script, script.Parent, "crate-picker").CratePickerApp

return function(p1) -- line: 12
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), ConsumableReducer (copy), GameReducer (copy), Consumable (copy), ConsumableStatus (copy), CratePickerApp (copy)
    local v2 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Consumable = ConsumableReducer
    }), {
        Consumable = {
            inventory = {
                ["123"] = {
                    id = "123",
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.LEVEL_UP_CRATE
                },
                ["1234"] = {
                    id = "1234",
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.DIAMOND_LUCKY_CRATE
                },
                ["12345"] = {
                    id = "12345",
                    status = ConsumableStatus.INVENTORY,
                    consumable = Consumable.AFK_CRATE
                }
            }
        }
    })
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement(CratePickerApp, {
            AppId = "CratePickerApp",
            CrateAltarId = 1
        })
    }), p1)

    return function() -- line: 45
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
