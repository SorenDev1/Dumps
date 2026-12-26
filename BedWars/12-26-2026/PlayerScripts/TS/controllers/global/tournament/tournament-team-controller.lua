-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "TournamentTeamController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy), LoggerProvider (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "TournamentTeamController"
    p1.tournamentRemoteNamespace = default.Client:GetNamespace("Tournament")
    p1.logger = LoggerProvider.getLogger("TournamentTeamController")
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.tournamentRemoteNamespace:Get("UpdatedTournamentTeam"):Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2:updatedTournamentTeam(p3)
    end)
    p2.tournamentRemoteNamespace:Get("SendTournamentTeamInvitations"):Connect(function(p4) -- line: 33
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "UpdateTeamInvitations",
            invitations = p4.invites
        })
    end)
    p2.tournamentRemoteNamespace:Get("ClearTournamentTeamData"):Connect(function() -- line: 39
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "ClearTournamentTeam"
        })
    end)
end

function self.updatedTournamentTeam(_, p6) -- line: 45
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "UpdateTournamentTeam",
        myTeamId = p6.teamId,
        myTeamName = p6.teamName,
        myTeamIcon = p6.teamIcon,
        myTeamLeader = p6.leader,
        myTeamMembers = p6.members,
        myTeamRegion = p6.region,
        myTeamDivision = p6.division,
        myTeamInvites = p6.invitations,
        leaderPartyMembers = p6.leaderPartyMembers
    })
end

self.createTournamentTeam = RuntimeLib.async(function(p7) -- line: 69
    -- upvalues: RuntimeLib (copy)
    local v4 = RuntimeLib.await(p7.tournamentRemoteNamespace:Get("CreateTournamentTeam"):CallServerAsync())

    p7.logger:Info("Create Tournament Team Result: {result}", v4)

    if v4 == nil then
        v4 = false
    end

    return v4
end)
self.updateTournamentTeamName = RuntimeLib.async(function(p8, p9, p10) -- line: 78
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p8.tournamentRemoteNamespace:Get("UpdateTournamentTeamName"):CallServerAsync(p9, p10))
end)
self.updateTournamentTeamIcon = RuntimeLib.async(function(p11, p12) -- line: 81
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p11.tournamentRemoteNamespace:Get("UpdateTournamentTeamIcon"):CallServerAsync(p12))
end)
self.acceptTournamentTeamInvitation = RuntimeLib.async(function(p13, p14) -- line: 84
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p13.tournamentRemoteNamespace:Get("AcceptTournamentTeamInvitation"):CallServerAsync(p14))
end)
self.declineTournamentTeamInvitation = RuntimeLib.async(function(p15, p16) -- line: 87
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p15.tournamentRemoteNamespace:Get("DeclineTournamentTeamInvitation"):CallServerAsync(p16))
end)
self.leaveTournamentTeam = RuntimeLib.async(function(p17, p18) -- line: 90
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p17.tournamentRemoteNamespace:Get("LeaveTournamentTeam"):CallServerAsync(p18))
end)
self.requestTournamentTeamData = RuntimeLib.async(function(p19, p20) -- line: 93
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p19.tournamentRemoteNamespace:Get("RequestTournamentTeamData"):CallServerAsync(p20))
end)
self.requestSendTournamentTeamInvitation = RuntimeLib.async(function(p21, p22, p23) -- line: 96
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p21.tournamentRemoteNamespace:Get("RequestSendTournamentTeamInvitation"):CallServerAsync(p22, p23))
end)
self.requestRevokeTournamentTeamInvitation = RuntimeLib.async(function(p24, p25, p26) -- line: 99
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p24.tournamentRemoteNamespace:Get("RequestRevokeTournamentTeamInvitation"):CallServerAsync(p25, p26))
end)
self.requestKickTournamentTeamMember = RuntimeLib.async(function(p27, p28, p29) -- line: 102
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p27.tournamentRemoteNamespace:Get("RequestKickTournamentTeamMember"):CallServerAsync(p28, p29))
end)
self.requestDisbandTournamentTeam = RuntimeLib.async(function(p30, p31) -- line: 105
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    if RuntimeLib.await(p30.tournamentRemoteNamespace:Get("RequestDisbandTournamentTeam"):CallServerAsync(p31)) then
        ClientStore:dispatch({
            type = "ClearTournamentTeam"
        })
    end
end)
self.fetchRecommendedPlayersToInvite = RuntimeLib.async(function(p32) -- line: 113
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p32.tournamentRemoteNamespace:Get("FetchRecommendedPlayersToInvite"):CallServerAsync())
end)
KnitClient.CreateController(self.new())

return nil
