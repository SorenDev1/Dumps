-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService

return {
    getPlayerTeamId = function(p1) -- getPlayerTeamId | line: 7
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
        if RunService:IsClient() then
            local v1 = KnitClient.Controllers.TeamController:getPlayerTeam(p1)

            if v1 ~= nil then
                v1 = v1.id
            end

            return v1
        end

        local v2 = KnitServer.Services.TeamService:getTeam(p1)

        if v2 ~= nil then
            v2 = v2:getId()
        end

        return v2
    end
}
