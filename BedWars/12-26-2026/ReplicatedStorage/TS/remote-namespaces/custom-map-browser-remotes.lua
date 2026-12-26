-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    CustomMapBrowserRemotes = out.Definitions.Namespace({
        MapBrowserGetFeaturedList = out.Definitions.ServerAsyncFunction(),
        MapBrowserGetPublishedCount = out.Definitions.ServerAsyncFunction(),
        MapBrowserPublishMap = out.Definitions.ServerAsyncFunction(),
        MapBrowserSearchMap = out.Definitions.ServerAsyncFunction(),
        MapBrowserUpdateMap = out.Definitions.ClientToServerEvent(),
        MapBrowserDeleteMap = out.Definitions.ClientToServerEvent(),
        MapBrowserRateMap = out.Definitions.ClientToServerEvent(),
        GetMyMapBrowserData = out.Definitions.ServerFunction(),
        ClearBatchData = out.Definitions.ServerToClientEvent(),
        DisplayRateMapPopup = out.Definitions.ServerToClientEvent(),
        SendMapBrowserProfileDataUpdate = out.Definitions.ServerToClientEvent()
    })
}
