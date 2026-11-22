-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta

return {
    getCurrentQueueMeta = function() -- getCurrentQueueMeta | line: 10
        -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitServer (copy), RunService (copy), StudioQueueType (copy), getQueueMeta (copy)
        if DeviceUtil.isHoarceKat() then
            return getQueueMeta(StudioQueueType)
        end

        if RunService:IsServer() then
            return KnitServer.Services.MatchService:getQueueMeta()
        end

        return KnitClient.Controllers.MatchController:getQueueMeta()
    end,
    getCurrentQueueType = function() -- getCurrentQueueType | line: 20
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
        if RunService:IsServer() then
            return KnitServer.Services.MatchService:getQueueType()
        end

        return KnitClient.Controllers.MatchController:getQueueType()
    end
}
