-- https://lua.expert

return {
    getMatchFunnelCustomFields = function(p1, p2, p3) -- getMatchFunnelCustomFields | line: 2
        local t1 = {}

        if p1 ~= nil then
            t1[Enum.AnalyticsCustomFieldKeys.CustomField01.Name] = tostring(p1)
        end

        t1[Enum.AnalyticsCustomFieldKeys.CustomField02.Name] = p2 and "in_party" or "solo"
        t1[Enum.AnalyticsCustomFieldKeys.CustomField03.Name] = p3

        return t1
    end
}
