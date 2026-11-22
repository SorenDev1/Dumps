-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local AnalyticsServiceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rbx-analytics", "analytics-service-util").AnalyticsServiceUtil
local CustomEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rbx-analytics", "custom-events").CustomEvent
local t1 = {
    "SwordSwingMiss",
    "SwordChargeState",
    "ProjectileHit",
    "SetInvItem"
}

local function HandleRatelimitFail(p1) -- line: 12
    -- upvalues: KnitServer (copy), Players (copy), RunService (copy), LoggerProvider (copy), AnalyticsServiceUtil (copy), CustomEvent (copy), t1 (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p1.UserId)

    if PlayerByUserId then
        AnalyticsServiceUtil.LogCustomEvent(PlayerByUserId, CustomEvent.RATE_LIMIT_EXCEEDED, 1, p1.RemoteId)

        local v1 = RunService:IsServer()

        if v1 then
            local RemoteId = p1.RemoteId

            v1 = table.find(t1, RemoteId) == nil
        end

        if v1 then
            KnitServer.Services.ExploitDetectionService:incrementDetection(PlayerByUserId, "rate_limit_exceeded")
        end
    end

    local NetRateLimiter = LoggerProvider.getLogger("NetRateLimiter")

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.UserId
    end

    if PlayerByUserId == nil then
        PlayerByUserId = 0
    end

    NetRateLimiter:Error("Player {userId} hit rate limit on remote {remoteId}", PlayerByUserId, p1.RemoteId)
end

return HandleRatelimitFail
