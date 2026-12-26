-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local t1 = {
    incomingTournamentInvites = {},
    outboundTournamentInvites = {},
    myTeamMembers = {},
    leaderPartyMembers = {}
}

return {
    TournamentReducer = function(p1, p2) -- TournamentReducer | line: 11
        -- upvalues: DeviceUtil (copy), Players (copy), t1 (copy)
        local v1 = if p1 == nil then t1 else p1
        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        local function v4() -- line: 20
            -- upvalues: t2 (copy)
            t2.myTeamId = nil
            t2.myTeamName = nil
            t2.myTeamIcon = nil
            t2.myTeamLeader = nil
            t2.myTeamMembers = {}
            t2.myTeamRegion = nil
            t2.myTeamDivision = nil
            t2.outboundTournamentInvites = {}
        end

        local type = p2.type

        if type == "UpdateTournamentTeam" then
            t2.myTeamId = p2.myTeamId

            local myTeamName = p2.myTeamName

            if myTeamName ~= "" and myTeamName then
                t2.myTeamName = p2.myTeamName
            end

            if p2.myTeamIcon then
                t2.myTeamIcon = p2.myTeamIcon
            end

            local myTeamLeader = p2.myTeamLeader

            if myTeamLeader ~= 0 and myTeamLeader == myTeamLeader and myTeamLeader then
                t2.myTeamLeader = p2.myTeamLeader
            end

            if p2.myTeamMembers then
                t2.myTeamMembers = p2.myTeamMembers
            end

            if p2.myTeamRegion then
                t2.myTeamRegion = p2.myTeamRegion
            end

            if p2.myTeamDivision then
                t2.myTeamDivision = p2.myTeamDivision
            end

            if p2.myTeamInvites then
                t2.outboundTournamentInvites = p2.myTeamInvites
            end

            if p2.leaderPartyMembers then
                t2.leaderPartyMembers = p2.leaderPartyMembers
            end
        elseif type == "UpdateTeamInvitations" then
            t2.incomingTournamentInvites = p2.invitations
        elseif type == "ClearTournamentTeam" then
            v4()
        elseif type == "UpdateLeaderParty" then
            t2.leaderPartyMembers = p2.partyMembers
        end

        local v5 = if DeviceUtil.isHoarceKat() then 0 else Players.LocalPlayer.UserId
        local myTeamLeader = t2.myTeamLeader

        if myTeamLeader ~= 0 and myTeamLeader == myTeamLeader then
            myTeamLeader = myTeamLeader and t2.myTeamLeader == v5
        end

        local v6 = t2.myTeamMembers and table.find(t2.myTeamMembers, v5) ~= nil

        if (myTeamLeader == 0 or myTeamLeader ~= myTeamLeader or not myTeamLeader) and not v6 then
            v4()
        end

        return t2
    end
}
