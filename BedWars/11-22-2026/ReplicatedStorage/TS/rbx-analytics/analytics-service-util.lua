-- https://lua.expert

local AnalyticsService = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").AnalyticsService
local t2 = {
    Enum.AnalyticsCustomFieldKeys.CustomField01.Name,
    Enum.AnalyticsCustomFieldKeys.CustomField02.Name,
    Enum.AnalyticsCustomFieldKeys.CustomField03.Name
}
local t1 = {}

t1.LogCustomEvent = function(p1, p2, p3, p4, p5, p6) -- line: 20
    -- upvalues: AnalyticsService (copy), t2 (copy)
    local t3 = {}

    if p4 ~= "" and p4 then
        t3[t2[1]] = p4
    end

    if p4 ~= "" and p4 then
        t3[t2[2]] = p5
    end

    if p4 ~= "" and p4 then
        t3[t2[3]] = p6
    end

    AnalyticsService:LogCustomEvent(p1, p2, p3, t3)
end

return {
    AnalyticsServiceUtil = t1
}
