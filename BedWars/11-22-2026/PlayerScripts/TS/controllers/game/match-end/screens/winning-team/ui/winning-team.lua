-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local VictorySection = RuntimeLib.import(script, script.Parent, "victory-section").VictorySection

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), Theme (copy), VictorySection (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.9),
        Position = UDim2.new(0.5, 0, 0, Theme.topBarGuiInset),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t2 = {}
    local v2 = #t2
    local t3 = {
        FrameProps = {
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, 0.18),
            AnchorPoint = Vector2.new(0.5, 0)
        },
        store = p1.store,
        WinningTeamId = p1.WinningTeamId,
        CustomTitleMessage = p1.CustomTitleMessage
    }
    local DisplayPlayers = p1.DisplayPlayers

    t3.DisplayPlayers = DisplayPlayers == nil or DisplayPlayers
    t2[v2 + 1] = src.createElement(VictorySection, t3)

    return src.createElement("Frame", t1, t2)
end

local v3

local function WinningTeamWrapper(p3) -- line: 38
    -- upvalues: src (copy), v3 (ref)
    return src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1000
    }, {
        src.createElement(v3, {
            store = p3.store,
            WinningTeamId = p3.WinningTeamId,
            NewLeaderboardPos = p3.NewLeaderboardPos,
            PreviousLeaderboardPos = p3.PreviousLeaderboardPos,
            CustomTitleMessage = p3.CustomTitleMessage
        })
    })
end

v3 = src2.new(src)(v1)

return {
    WinningTeamWrapper = WinningTeamWrapper,
    WinningTeam = v3
}
