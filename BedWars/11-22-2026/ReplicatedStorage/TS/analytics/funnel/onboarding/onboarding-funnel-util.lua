-- https://lua.expert

return {
    getOnboardingMatchCustomFields = function(p1, p2) -- getOnboardingMatchCustomFields | line: 2
        local t1 = {}

        if p1 ~= nil then
            t1[Enum.AnalyticsCustomFieldKeys.CustomField01.Name] = tostring(p1)
        end

        t1[Enum.AnalyticsCustomFieldKeys.CustomField02.Name] = p2 and "in_party" or "solo"

        return t1
    end
}
