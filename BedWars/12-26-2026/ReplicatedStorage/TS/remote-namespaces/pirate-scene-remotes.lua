-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    PickupCannonball = out.Definitions.ClientToServerEvent(),
    InsertCannonball = out.Definitions.ClientToServerEvent(),
    RequestPirateSceneServerState = out.Definitions.ServerFunction(),
    PirateSceneServerStateChange = out.Definitions.ServerToClientEvent()
}))
