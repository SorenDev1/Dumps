-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local AnalyticsService, Players = services.AnalyticsService, services.Players
local CustomEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rbx-analytics", "custom-events").CustomEvent
local t1 = {}
local t2 = {
    [CustomEvent.RATE_LIMIT_EXCEEDED] = true,
    [CustomEvent.REMOTE_PAYLOAD_LIMIT_EXCEEDED] = true,
    [CustomEvent.PROJECTILE_EXPLOIT] = true,
    [CustomEvent.VOLLEY_EXPLOIT] = true,
    [CustomEvent.TELEPEARL_CRASHER_EXPLOIT] = true
}
local t3 = {
    [CustomEvent.EXPLOIT_DETECTION] = true,
    [CustomEvent.ANTICHEAT_CHECK] = true,
    [CustomEvent.REMOTE_TYPECHECK_FAILED] = true
}
local t4 = {}
local t5 = {}
local t6 = {}

Players.PlayerRemoving:Connect(function(p1) -- line: 27
    -- upvalues: t4 (copy), t5 (copy), t6 (copy)
    t4[p1] = nil
    t5[p1] = nil
    t6[p1] = nil
end)

local function shouldReport(p2, p3, p4, p5) -- line: 35
    -- upvalues: CustomEvent (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy)
    local v1 = p3 == CustomEvent.ANTICHEAT_REFUSAL
    local v2 = v1 or t3[p3] ~= nil

    if v2 or t2[p3] ~= nil then
        local v3 = if v1 then t6 elseif v2 then t5 else t4
        local v4 = v3[p2]

        if not v4 then
            v4 = {}
            v3[p2] = v4
        end

        local elapsed = os.clock()
        local v5 = if v2 then p3 .. ":" .. (if p4 == nil then "" else p4) .. ":" .. (if p5 == nil then "" else p5) else p3 .. ":" .. (if p4 == nil then "" else p4)
        local v6 = v4[v5]

        if v6 == nil then
            v6 = 0
        end

        if elapsed < v6 then
            return false
        end

        for v7, v8 in v4 do
            if v8 <= elapsed then
                v4[v7] = nil
            end
        end

        local n1 = 0

        for _ in v4 do
            n1 += 1
        end

        if (if v2 then 20 else 6) <= n1 then
            return false
        end

        v4[v5] = elapsed + 60
    end

    return true
end

local t7 = {
    Enum.AnalyticsCustomFieldKeys.CustomField01.Name,
    Enum.AnalyticsCustomFieldKeys.CustomField02.Name,
    Enum.AnalyticsCustomFieldKeys.CustomField03.Name
}

t1.LogCustomEvent = function(p6, p7, p8, p9, p10, p11) -- line: 121
    -- upvalues: AnalyticsService (copy), Players (copy), shouldReport (copy), t7 (copy)
    if not p6 or p6.Parent ~= Players or not shouldReport(p6, p7, p9, p10) then
        return false
    end

    local t8 = {}

    if p9 ~= "" and p9 then
        t8[t7[1]] = p9
    end

    if p10 ~= "" and p10 then
        t8[t7[2]] = p10
    end

    if p11 ~= "" and p11 then
        t8[t7[3]] = p11
    end

    AnalyticsService:LogCustomEvent(p6, p7, p8, t8)

    return true
end

return {
    AnalyticsServiceUtil = t1
}
