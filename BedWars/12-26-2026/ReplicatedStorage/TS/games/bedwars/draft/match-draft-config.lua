-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local t1 = {
    MAX_LOADING_TIME_SECONDS = RunService:IsStudio() and 5 or 30,
    MIN_CONNECTED_PLAYERS_RATIO = 0.9,
    MAX_BANNING_TIME_SECONDS = 30,
    BANNING_TRANSITION_TIME_SECONDS = 5,
    BANNING_ROUNDS = 2,
    MAX_KIT_SELECTION_TIME_SECONDS = 30,
    KIT_SELECTION_POST_TIME_SECONDS = 5
}

return {
    getMatchDraftSettings = function(p1) -- getMatchDraftSettings | line: 23
        -- upvalues: RunService (copy), getQueueMeta (copy), t1 (copy)
        local v1

        if p1 ~= nil then
            v1 = getQueueMeta(p1)

            if v1 ~= nil then
                v1 = v1.drafting
            end
        end

        local v2

        if RunService:IsStudio() then
            v2 = t1.MAX_LOADING_TIME_SECONDS
        else
            v2 = if v1 ~= nil then v1.maxLoadingTimeSeconds else v1

            if v2 == nil then
                v2 = t1.MAX_LOADING_TIME_SECONDS
            end
        end

        local t2 = {
            maxLoadingTimeSeconds = v2
        }
        local v3 = if v1 == nil then v1 else v1.minConnectedPlayersRatio

        t2.minConnectedPlayersRatio = if v3 == nil then t1.MIN_CONNECTED_PLAYERS_RATIO else v3

        local v4 = if v1 == nil then v1 else v1.maxBanningTimeSeconds

        t2.maxBanningTimeSeconds = if v4 == nil then t1.MAX_BANNING_TIME_SECONDS else v4

        local v5 = if v1 == nil then v1 else v1.banningTransitionTimeSeconds

        t2.banningTransitionTimeSeconds = if v5 == nil then t1.BANNING_TRANSITION_TIME_SECONDS else v5

        local v6 = if v1 == nil then v1 else v1.banningRounds

        t2.banningRounds = if v6 == nil then t1.BANNING_ROUNDS else v6

        local v7 = if v1 == nil then v1 else v1.maxKitSelectionTimeSeconds

        t2.maxKitSelectionTimeSeconds = if v7 == nil then t1.MAX_KIT_SELECTION_TIME_SECONDS else v7

        if v1 ~= nil then
            v1 = v1.kitSelectionPostTimeSeconds
        end

        t2.kitSelectionPostTimeSeconds = if v1 == nil then t1.KIT_SELECTION_POST_TIME_SECONDS else v1

        return t2
    end,
    MatchDraftConfig = t1
}
