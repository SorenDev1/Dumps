-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local CustomMatchReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "custom-match-reducer").CustomMatchReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local TopBarApp = RuntimeLib.import(script, script.Parent, "top-bar-app").TopBarApp

return function(p1) -- line: 12
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), CustomMatchReducer (copy), GameReducer (copy), QueueType (copy), BedPlatingUtil (copy), TopBarApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer,
        CustomMatch = CustomMatchReducer
    }), {
        Game = {
            queueType = QueueType.BEDWARS_TO2
        },
        Bedwars = {
            kills = {
                3
            },
            finalDeaths = {
                false
            },
            bedHealth = {
                ["1"] = {
                    maxHealth = 24,
                    health = 12
                }
            },
            bedPlatingHealth = {
                ["1"] = {
                    maxHealth = 24,
                    health = 24
                }
            },
            teamBedStatus = {
                ["1"] = BedPlatingUtil.BedStatus.BED_PLATING_ACTIVE
            }
        },
        CustomMatch = {
            mapSaveData = nil
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(TopBarApp, {
            AppId = "1",
            LocalPlayerId = 1,
            ForceGameApp = true
        })
    }), p1)

    return function() -- line: 57
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
