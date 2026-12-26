-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankDecayNotificationApp = RuntimeLib.import(script, script.Parent, "rank-decay-notification-app").RankDecayNotificationApp

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), LobbyReducer (copy), RankDivision (copy), RankMeta (copy), RankDecayNotificationApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Lobby = LobbyReducer
    }), {
        Lobby = {}
    })
    local DIAMOND_2 = RankDivision.DIAMOND_2
    local name = RankMeta[DIAMOND_2].name
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(RankDecayNotificationApp, {
            AppId = "RankDecayNotificationApp",
            title = "Rank decay warning",
            durationSeconds = 999,
            body = "You will start decaying in " .. "3 days" .. ". Play a ranked match to keep " .. name .. ".",
            accentColor = Color3.fromRGB(255, 196, 79),
            rankDivision = DIAMOND_2
        })
    }), p1)

    return function() -- line: 31
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
