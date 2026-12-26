-- https://lua.expert

local MatchDraftPhase = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-phase").MatchDraftPhase
local t1 = {
    draftMode = nil,
    sharedData = {
        draftEnded = false,
        matchDraftPhaseEndTime = 0,
        completedPhases = {},
        matchDraftPhase = MatchDraftPhase.LOADING,
        kitBans = {}
    },
    teamData = {
        votedKitBans = {},
        kitSelection = {}
    },
    enemyTeamData = {}
}

return {
    DraftReducer = function(p1, p2) -- DraftReducer | line: 19
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type ~= "SetDraft" then
            return v1
        end

        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        for v4, v5 in p2.data do
            t2[v4] = v5
        end

        return t2
    end
}
