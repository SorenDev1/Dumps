-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local StatTrackingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking-util").StatTrackingUtil
local LobbyControlsWrapper = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby-controls", "ui", "lobby-controls").LobbyControlsWrapper
local MatchEndStatsWrapper = RuntimeLib.import(script, script.Parent, "match-end-stats").MatchEndStatsWrapper

return function(p1) -- line: 9
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), StatTrackingUtil (copy), LobbyControlsWrapper (copy), MatchEndStatsWrapper (copy)
    local DUMMY_TRACKED_STATS = StatTrackingUtil.DUMMY_TRACKED_STATS

    ClientStore:dispatch({
        type = "SetMatchEndSummaryVisible",
        visible = true
    })

    local v1 = CreateRoduxApp("MatchEndStatsApp", MatchEndStatsWrapper, {
        WinningTeamId = 0,
        NewLeaderboardPosition = 12673,
        PreviousLeaderboardPosition = 63864,
        DisableAnimation = true,
        TrackedStats = DUMMY_TRACKED_STATS
    }, {}, {
        Parent = p1
    })
    local v2 = CreateRoduxApp("LobbyControls", LobbyControlsWrapper, {}, {}, {
        Parent = p1
    })

    return function() -- line: 34
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v1)
        src.unmount(v2)
    end
end
