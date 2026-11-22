-- https://lua.expert

local CLAN_WAR_MISSIONS = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-missions").CLAN_WAR_MISSIONS
local getCompletionScoreWorth
local t1 = {}

function t1.toNewMissionDto(p1, p2) -- line: 14
    -- upvalues: getCompletionScoreWorth (ref)
    return {
        progressValue = 0,
        metricType = p1.metricType,
        clanMembersRequired = p1.clanMembersRequired,
        completionValue = p1.completionValue,
        completionScoreWorth = getCompletionScoreWorth(p1),
        clanWarId = p2
    }
end

function t1.fromMissionDto(p3) -- line: 31
    -- upvalues: CLAN_WAR_MISSIONS (copy)
    for v1, v2 in CLAN_WAR_MISSIONS do
        local _ = v1 - 1

        if (v2.metricType == p3.metricType and v2.clanMembersRequired == p3.clanMembersRequired and v2.completionValue == p3.completionValue) == true then
            return v2
        end
    end

    return nil
end

function getCompletionScoreWorth(p4) -- line: 52
    if p4.clanMembersRequired <= 2 then
        return 5
    end

    return 10
end

return {
    ClanWarMissionDefinitionConverter = t1
}
