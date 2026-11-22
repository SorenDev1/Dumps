-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TournamentAppMatchHistory = RuntimeLib.import(script, script.Parent, "tournament-app-match-history").TournamentAppMatchHistory
local TournamentAppRewardTracker = RuntimeLib.import(script, script.Parent, "tournament-app-reward-tracker").TournamentAppRewardTracker

local function v1(p1, p2) -- line: 8
    -- upvalues: Empty (copy), src (copy), TournamentAppMatchHistory (copy), TournamentAppRewardTracker (copy)
    local _ = p2.useState

    return src.createFragment({
        ["App Content - Bracket"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.9)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(TournamentAppMatchHistory, {
                inATeam = p1.inATeam
            }),
            src.createElement(TournamentAppRewardTracker)
        })
    })
end

return {
    TournamentAppBracketPage = src2.new(src)(v1)
}
