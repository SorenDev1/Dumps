-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local AnalyticsServiceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rbx-analytics", "analytics-service-util").AnalyticsServiceUtil
local CustomEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rbx-analytics", "custom-events").CustomEvent
local t1 = {
    "SwordSwingMiss",
    "SwordChargeState",
    "ProjectileHit",
    "SetInvItem"
}
local t2 = {}
local t3 = {}

Players.PlayerRemoving:Connect(function(p1) -- line: 15
    -- upvalues: t2 (copy)
    local v1 = t2[p1] ~= nil

    t2[p1] = nil

    return v1
end)

local function getRequestWindow(p2, p3) -- line: 23
    -- upvalues: Players (copy), t2 (copy)
    local v2 = t2[p2]

    if not v2 then
        if p2.Parent ~= Players then
            return nil
        end

        v2 = {}
        t2[p2] = v2
    end

    local elapsed = os.clock()
    local v3 = v2[p3]

    if not v3 or v3.endsAt <= elapsed then
        v3 = {
            requests = 0,
            reported = false,
            detected = false,
            endsAt = elapsed + 60
        }
        v2[p3] = v3
    end

    return v3
end

local function countRequest(p4, p5) -- line: 53
    -- upvalues: getRequestWindow (copy)
    local v4 = getRequestWindow(p4, p5)

    if v4 then
        v4.requests += 1
    end
end

local function handleLimitExceeded(p6, p7, p8, p9) -- line: 59
    -- upvalues: KnitServer (copy), LoggerProvider (copy), AnalyticsServiceUtil (copy), CustomEvent (copy), t1 (copy)
    if not p8.reported then
        p8.reported = true

        if AnalyticsServiceUtil.LogCustomEvent(p6, CustomEvent.RATE_LIMIT_EXCEEDED, 1, p7) then
            LoggerProvider.getLogger("NetRateLimiter"):Error("Player {userId} hit rate limit on remote {remoteId}", p6.UserId, p7)
        end
    end

    if p8.detected or table.find(t1, p7) ~= nil or p8.requests < math.max(p9 * 3, p9 + 120) then
        return nil
    end

    p8.detected = true
    KnitServer.Services.ExploitDetectionService:incrementDetection(p6, "rate_limit_exceeded2", nil, p7)
end

return {
    createRemoteRateLimiter = function(p10) -- createRemoteRateLimiter | line: 80
        -- upvalues: t3 (copy), getRequestWindow (copy), countRequest (copy), handleLimitExceeded (copy)
        return function(p11, p12) -- line: 81
            -- upvalues: p10 (copy), t3 (copy), getRequestWindow (copy), countRequest (copy), handleLimitExceeded (copy)
            local Instance = p12:GetInstance()
            local Name = Instance.Name
            local RemoteEvent = Instance:IsA("RemoteEvent")

            if RemoteEvent and t3[Instance] == nil then
                t3[Instance] = true
                Instance.OnServerEvent:Connect(function(p13) -- line: 87
                    -- upvalues: Name (copy), countRequest (copy)
                    return countRequest(p13, Name)
                end)
            end

            return function(p14, ...) -- line: 91
                -- upvalues: p11 (copy), Name (copy), RemoteEvent (copy), p10 (copy), getRequestWindow (copy), handleLimitExceeded (copy)
                local t4 = { ... }

                if not RemoteEvent then
                    local v7 = getRequestWindow(p14, Name)

                    if v7 then
                        v7.requests += 1
                    end
                end

                local v8 = getRequestWindow(p14, Name)
                local v9 = p10(Name)

                if v8 and v9 < v8.requests then
                    handleLimitExceeded(p14, Name, v8, v9)

                    return nil
                end

                return p11(p14, unpack(t4))
            end
        end
    end
}
