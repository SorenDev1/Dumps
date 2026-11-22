-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KitReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "kit-reducer").KitReducer
local BloodUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade").BloodUpgrade
local ContractSelectApp = RuntimeLib.import(script, script.Parent, "contract-select-app").ContractSelectApp

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), Workspace (copy), KitReducer (copy), BloodUpgrade (copy), ContractSelectApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Kit = KitReducer
    }), {
        Kit = {
            bloodUpgrades = {
                [BloodUpgrade.DAMAGE] = 3,
                [BloodUpgrade.ARMOR_PEN] = 15,
                [BloodUpgrade.THRILL_OF_THE_HUNT] = 1
            },
            availableContracts = {},
            activeContract = {
                rewardValue = 1,
                id = 0.5,
                rewardUpgrade = BloodUpgrade.ASSASSIN_INSTINCT,
                rewardExplanation = {
                    assassin = true
                },
                activationTime = Workspace:GetServerTimeNow() - 35
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(ContractSelectApp, {
            AppId = "ContractSelect"
        })
    }), p1)

    return function() -- line: 51
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
