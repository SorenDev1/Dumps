-- https://lua.expert

local t1 = {}

function t1.scalingRequirementsFromDefinition(p1, p2) -- line: 5
    local scalingTiers = p2[p1].scalingTiers

    local function v1(p3) -- line: 7
        return p3.minPointsRequired
    end

    local v2 = table.create(#scalingTiers)

    for v3, v4 in scalingTiers do
        local _ = v3 - 1

        v2[v3] = v4.minPointsRequired
    end

    table.sort(v2)

    return v2
end

return {
    InfectedScalingDefinitionUtil = t1
}
