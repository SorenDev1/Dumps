-- https://lua.expert

local RunService = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local t1 = {
    POOL_SIZE = 4,
    DEFAULT_PREGAME_VOTING_OPTIONS = {},
    PRODUCTION_PREGAME_VOTING_PREGAME_TIME_SEC = 50,
    PRODUCTION_PREGAME_VOTING_DURATION = 30,
    STUDIO_PREGAME_VOTING_PREGAME_TIME_SEC = 25,
    STUDIO_PREGAME_VOTING_DURATION = 10,
    ROULETTE_DURATION = 5,
    ROULETTE_BREAK_DURATION = 3
}

function t1.getPregameVotingPregameTime() -- line: 23
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return 25
    end

    return 50
end

function t1.getPregameVotingDuration() -- line: 27
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        return 10
    end

    return 30
end

return {
    PregameVotingUtils = t1
}
