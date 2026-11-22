-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local DummyMatchHistory = RuntimeLib.import(script, script.Parent, "dummy-match-history").DummyMatchHistory
local MatchHistoryModerationApp = RuntimeLib.import(script, script.Parent, "match-history-moderation-app").MatchHistoryModerationApp

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), OfflinePlayerUtil (copy), DummyMatchHistory (copy), MatchHistoryModerationApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MatchHistoryModerationApp, {
            AppId = "MatchHistoryApp",
            player = OfflinePlayerUtil.Dummy.oiogy,
            matchHistory = DummyMatchHistory
        })
    }), p1)

    return function() -- line: 23
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
