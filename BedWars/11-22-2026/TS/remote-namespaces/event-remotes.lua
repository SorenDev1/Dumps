-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    EventRemotes = out.Definitions.Namespace({
        PurchaseShopItem = out.Definitions.ServerFunction(),
        ClaimMission = out.Definitions.ServerFunction(),
        SendAllEventData = out.Definitions.ServerToClientEvent(),
        SendEventDataUpdate = out.Definitions.ServerToClientEvent(),
        SendEventCurrencyUpdate = out.Definitions.ServerToClientEvent(),
        ActiveEventMissionsUpdate = out.Definitions.ServerToClientEvent(),
        MissionClaimed = out.Definitions.ServerToClientEvent()
    })
}
