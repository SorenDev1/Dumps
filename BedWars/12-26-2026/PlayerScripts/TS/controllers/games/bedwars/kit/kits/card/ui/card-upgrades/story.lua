-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local KitReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "kit-reducer").KitReducer
local CardUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util").CardUpgradeType
local CardUpgradesApp = RuntimeLib.import(script, script.Parent, "card-upgrades").CardUpgradesApp

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), KitReducer (copy), CardUpgradeType (copy), CardUpgradesApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Kit = KitReducer
    }), {
        Kit = {
            cardUpgrades = {
                CardUpgradeType.MOONLIT,
                CardUpgradeType.ELECTRIFYING_I,
                CardUpgradeType.ELECTRIFYING_II,
                CardUpgradeType.VOLLEY,
                CardUpgradeType.JACK_OF_ALL_TRADES
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(CardUpgradesApp, {
            AppId = "CardUpgradesApp"
        })
    }), p1)

    return function() -- line: 24
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
