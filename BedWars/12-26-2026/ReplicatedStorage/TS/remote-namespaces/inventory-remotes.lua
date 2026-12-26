-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    SetObservedChest = out.Definitions.ClientToServerEvent(),
    ChestGetItem = out.Definitions.ServerFunction(),
    ChestGiveItem = out.Definitions.ServerFunction(),
    GetSlotState = out.Definitions.ServerFunction(),
    TransactSlots = out.Definitions.ServerFunction(),
    SlotStateChanged = out.Definitions.ServerToClientEvent()
}))
