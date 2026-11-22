-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    LiveCreativeServersRemotes = out.Definitions.Namespace({
        LiveServersSeach = out.Definitions.ServerAsyncFunction(),
        LiveServersRequestJoin = out.Definitions.ServerAsyncFunction(),
        SetServerPublishedState = out.Definitions.ServerAsyncFunction(),
        SetGameName = out.Definitions.ServerAsyncFunction(),
        RequestLiveServerDisplayUpdate = out.Definitions.ClientToServerEvent(),
        LiveServerDisplayUpdate = out.Definitions.ServerToClientEvent()
    })
}
