-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KitContractApp = RuntimeLib.import(script, script.Parent, "kit-contract-app").KitContractApp

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), LobbyReducer (copy), BedwarsKit (copy), KitContractApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Lobby = LobbyReducer
    }), {
        Lobby = {
            kitStatsProfiles = {
                [BedwarsKit.BARBARIAN] = {
                    wins = 500,
                    kills = 400
                },
                [BedwarsKit.SPIRIT_ASSASSIN] = {
                    wins = 1000,
                    kills = 1000,
                    dashes = 132,
                    ["dash kills"] = 12
                },
                [BedwarsKit.SUMMONER] = {
                    wins = 1000,
                    kills = 1000
                }
            },
            kitContractProfiles = {
                [BedwarsKit.SPIRIT_ASSASSIN] = {
                    purchasedUnlock = false,
                    claimedRewards = {}
                },
                [BedwarsKit.SUMMONER] = {
                    purchasedUnlock = false,
                    claimedRewards = {}
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(KitContractApp, {
            AppId = "KitContractApp",
            SelectedKit = BedwarsKit.SUMMONER
        })
    }), p1)

    return function() -- line: 50
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
