-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    AttemptEscapeObby = out.Definitions.ServerAsyncFunction(),
    EvaluateBridgeTest = out.Definitions.ServerAsyncFunction(),
    ActivateObbyScene = out.Definitions.ClientToServerEvent(),
    EscapeObby = out.Definitions.ServerToClientEvent(),
    BridgeTestSuccess = out.Definitions.ServerToClientEvent(),
    ObbyActivatedScene = out.Definitions.ServerToClientEvent()
}))
