-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    TournamentRemotes = out.Definitions.Namespace({
        InviteTeamMemberToParty = out.Definitions.ServerAsyncFunction(),
        CreateTournamentTeam = out.Definitions.ServerAsyncFunction(),
        UpdateTournamentTeamName = out.Definitions.ServerAsyncFunction(),
        UpdateTournamentTeamIcon = out.Definitions.ServerAsyncFunction(),
        RequestSendTournamentTeamInvitation = out.Definitions.ServerAsyncFunction(),
        RequestRevokeTournamentTeamInvitation = out.Definitions.ServerAsyncFunction(),
        AcceptTournamentTeamInvitation = out.Definitions.ServerAsyncFunction(),
        DeclineTournamentTeamInvitation = out.Definitions.ServerAsyncFunction(),
        LeaveTournamentTeam = out.Definitions.ServerAsyncFunction(),
        RequestKickTournamentTeamMember = out.Definitions.ServerAsyncFunction(),
        RequestDisbandTournamentTeam = out.Definitions.ServerAsyncFunction(),
        FetchRecommendedPlayersToInvite = out.Definitions.ServerAsyncFunction(),
        ClearTournamentTeamData = out.Definitions.ServerToClientEvent(),
        UpdatedTournamentTeam = out.Definitions.ServerToClientEvent(),
        SendTournamentTeamInvitations = out.Definitions.ServerToClientEvent(),
        RequestTournamentTeamData = out.Definitions.ServerAsyncFunction()
    })
}
