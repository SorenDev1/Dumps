-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local LobbyPerformanceFinalizedPopup = RuntimeLib.import(script, script.Parent, "lobby-performance-finalized-popup").LobbyPerformanceFinalizedPopup

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), QueueType (copy), BedwarsKit (copy), LobbyPerformanceFinalizedPopup (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local t1 = {
        MatchInfo = {
            MatchId = "",
            TimeInGame = 720,
            QueueType = QueueType.BEDWARS_5v5,
            Kit = BedwarsKit.AERY
        },
        Earned = {
            BedCoins = 100,
            BattlepassXp = 2500,
            ClanContribution = 50,
            PlayerLevelXp = 400,
            ArmorTrimXp = 450
        }
    }
    local t2 = {
        MatchInfo = {
            MatchId = "",
            TimeInGame = 720,
            QueueType = QueueType.BEDWARS_16v16,
            Kit = BedwarsKit.SHEEP_HERDER
        },
        Earned = {
            BedCoins = 124,
            BattlepassXp = 1990,
            ClanContribution = 5,
            PlayerLevelXp = 420,
            ArmorTrimXp = 75
        }
    }
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(LobbyPerformanceFinalizedPopup, {
            data = { t1, t2 }
        })
    }), p1)

    return function() -- line: 51
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
