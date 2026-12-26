-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    GamemodeUpdate = out.Definitions.ServerToClientEvent(),
    RegionUpdate = out.Definitions.ServerToClientEvent(),
    RequestCreativeItem = out.Definitions.ServerFunction(),
    SetPosition1 = out.Definitions.ServerFunction(),
    SetPosition2 = out.Definitions.ServerFunction(),
    SetOperation = out.Definitions.ClientToServerEvent(),
    ReplaceOperation = out.Definitions.ClientToServerEvent(),
    CopyOperation = out.Definitions.ClientToServerEvent(),
    PasteOperation = out.Definitions.ClientToServerEvent(),
    RotateOperation = out.Definitions.ClientToServerEvent(),
    CutOperation = out.Definitions.ClientToServerEvent(),
    DeleteOperation = out.Definitions.ClientToServerEvent(),
    UndoOperation = out.Definitions.ClientToServerEvent(),
    RedoOperation = out.Definitions.ClientToServerEvent()
}))
