-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MatchHistoryCore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "match-history", "ui", "match-history-core").MatchHistoryCore
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerProfileEmpty = RuntimeLib.import(script, script.Parent, "player-profile-empty").PlayerProfileEmpty

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), MatchHistoryCore (copy), Theme (copy), PlayerProfileEmpty (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.95, 0.98),
        BackgroundColor3 = Theme.backgroundPrimary,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.02)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    return src.createElement("Frame", t1, {
        if #p1.ProfileData.matchHistory == 0 then src.createElement(PlayerProfileEmpty, {
            Text = "No match history available.",
            Size = UDim2.fromScale(1, 1)
        }) else src.createElement(MatchHistoryCore, {
            userId = p1.ProfileData.userId,
            matchHistory = p1.ProfileData.matchHistory
        })
    })
end

return {
    PlayerProfileMatchHistory = src2.new(src)(v1)
}
