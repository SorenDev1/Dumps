-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    RequestLeaderboardData = out.Definitions.ServerAsyncFunction(),
    OnLeaderboardsUpdate = out.Definitions.ServerToClientEvent(),
    UpdateLeaderboard = out.Definitions.ServerToClientEvent()
}))
