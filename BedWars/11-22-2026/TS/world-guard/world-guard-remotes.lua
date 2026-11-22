-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    SetPosition1 = out.Definitions.ServerFunction(),
    SetPosition2 = out.Definitions.ServerFunction(),
    CreateRegion = out.Definitions.ServerFunction(),
    RequestDeleteRegion = out.Definitions.ServerFunction(),
    RequestAddPlayer = out.Definitions.ServerFunction(),
    RequestRemovePlayer = out.Definitions.ServerFunction(),
    RequestRenameRegion = out.Definitions.ServerFunction(),
    BulkUpdateRegions = out.Definitions.ServerToClientEvent(),
    PlayerAdded = out.Definitions.ServerToClientEvent(),
    PlayerRemoved = out.Definitions.ServerToClientEvent(),
    RegionUpdate = out.Definitions.ServerToClientEvent(),
    RegionDeleted = out.Definitions.ServerToClientEvent()
}))
