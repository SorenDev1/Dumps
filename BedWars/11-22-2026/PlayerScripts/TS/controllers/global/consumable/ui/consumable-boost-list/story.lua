-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v1.Consumable, v1.ConsumableStatus
local ConsumableBoostList = RuntimeLib.import(script, script.Parent, "consumable-boost-list").ConsumableBoostList

return function(p1) -- line: 12
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), ConsumableReducer (copy), GameReducer (copy), Consumable (copy), ConsumableStatus (copy), ConsumableBoostList (copy)
    local v2 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Consumable = ConsumableReducer
    }), {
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
                    endTime = os.time() + 86400
                }
            }
        }
    })
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement(ConsumableBoostList, {
            AppId = "ConsumableBoostList"
        })
    }), p1)

    return function() -- line: 41
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
