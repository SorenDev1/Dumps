-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    SetKillEffect = out.Definitions.ServerFunction(),
    SetSpray = out.Definitions.ServerFunction(),
    SetEmote = out.Definitions.ServerFunction(),
    SetTitle = out.Definitions.ServerFunction(),
    SetLobbyGadget = out.Definitions.ServerFunction(),
    SetPet = out.Definitions.ServerFunction(),
    SetWinEffect = out.Definitions.ServerFunction(),
    SetBreakBedEffect = out.Definitions.ServerFunction(),
    SetFeaturedBadge = out.Definitions.ServerFunction(),
    SetBedSkin = out.Definitions.ServerFunction(),
    SetItemSkin = out.Definitions.ServerFunction(),
    SetRandomLockerSelection = out.Definitions.ServerFunction(),
    GetRandomLockerSelections = out.Definitions.ServerFunction(),
    GiveLobbyGadget = out.Definitions.ServerFunction(),
    RefillLobbyGadgetItem = out.Definitions.ServerFunction(),
    GetLocker = out.Definitions.ServerFunction(),
    CheckOwnsLockerItem = out.Definitions.ServerFunction(),
    GetLockerCategoryItems = out.Definitions.ServerFunction(),
    GetEquippedLockerItem = out.Definitions.ServerFunction(),
    FullLockerUpdate = out.Definitions.ServerToClientEvent(),
    NewLockerItems = out.Definitions.ServerToClientEvent()
}))
