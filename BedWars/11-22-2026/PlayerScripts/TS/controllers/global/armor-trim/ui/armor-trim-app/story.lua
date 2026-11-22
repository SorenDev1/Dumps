-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ArmorTrimReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "armor-trim-reducer").ArmorTrimReducer
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ArmorTrimApp = RuntimeLib.import(script, script.Parent, "armor-trim-app").ArmorTrimApp

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), ArmorTrimReducer (copy), LobbyReducer (copy), ArmorTrimType (copy), BedwarsKit (copy), ArmorTrimApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Lobby = LobbyReducer,
        ArmorTrim = ArmorTrimReducer
    }), {
        ArmorTrim = {
            allKitProgress = {
                [BedwarsKit.BARBARIAN] = {
                    {
                        xpEarned = 400,
                        trim = ArmorTrimType.TRIM_5
                    }
                },
                [BedwarsKit.AERY] = {
                    {
                        xpEarned = 1000,
                        trim = ArmorTrimType.TRIM_1
                    }
                }
            },
            effectUnlocks = {},
            allKitXpPotential = {
                [BedwarsKit.BARBARIAN] = 20
            },
            selectedArmorTrimConfigs = {
                [BedwarsKit.BARBARIAN] = {
                    type = ArmorTrimType.TRIM_5,
                    color = {
                        r = 100,
                        g = 100,
                        b = 255
                    }
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(ArmorTrimApp, {
            AppId = "ArmorTrimSelectionApp",
            SelectedKit = BedwarsKit.BARBARIAN
        })
    }), p1)

    return function() -- line: 51
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
