-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local t1 = {}

function t1.isInCombinedKitMatch() -- line: 11
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), GameType (copy)
    if RunService:IsServer() then
        local v1 = KnitServer.Services.MatchService:getQueueMeta()

        if v1 ~= nil then
            v1 = v1.game
        end

        return v1 == GameType.COMBINED_KIT
    end

    local v2 = KnitClient.Controllers.MatchController:getQueueMeta()

    if v2 ~= nil then
        v2 = v2.game
    end

    return v2 == GameType.COMBINED_KIT
end

return {
    CombinedKitUtil = t1
}
