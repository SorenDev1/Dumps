-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    GetSocialConnections = out.Definitions.ServerFunction(),
    VerifyJoinedGroup = out.Definitions.ServerFunction(),
    UnverifyUser = out.Definitions.ServerFunction(),
    VerifyUser = out.Definitions.ServerFunction(),
    RegisterUser = out.Definitions.ClientToServerEvent(),
    SocialConnectionsUpdate = out.Definitions.ServerToClientEvent(),
    VerificationStatusResolved = out.Definitions.ServerToClientEvent()
}))
