-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local t1 = {
    STAGE_COUNT = 5,
    STAGES_END_AT_LAST_REWARD = false
}

function t1.getCommunityRewards() -- line: 31
    -- upvalues: GlobalTeamEvents (copy), Thanksgiving2026Constants (copy)
    return GlobalTeamEvents[Thanksgiving2026Constants.GLOBAL_TEAM_EVENT_KEY].sharedTeamRewards or {}
end

local function getRewardIndexForStage(p1) -- line: 36
    return p1 - 2 + 0
end

function t1.getStage(p2) -- line: 41
    -- upvalues: GlobalTeamEvents (copy), Thanksgiving2026Constants (copy)
    local v1 = GlobalTeamEvents[Thanksgiving2026Constants.GLOBAL_TEAM_EVENT_KEY].sharedTeamRewards or {}
    local n1 = 1
    local n2 = 2
    local v2 = false

    while true do
        if v2 then
            n2 += 1
        else
            v2 = true
        end

        if n2 <= 5 then
            local v3 = v1[n2 - 2 + 0 + 1]

            if v3 then
                if p2 < v3.globalTeamScoreRequired then
                    break
                end

                n1 = n2
                continue
            end
        end

        break
    end

    return n1
end

function t1.getStageUnlockedByReward(p3) -- line: 67
    local n3 = 2
    local v4 = false

    repeat
        if v4 then
            n3 += 1
        else
            v4 = true
        end

        if not (n3 <= 5) then
            return nil
        end
    until n3 - 2 + 0 == p3

    return n3
end

return {
    Thanksgiving2026CornucopiaStages = t1
}
