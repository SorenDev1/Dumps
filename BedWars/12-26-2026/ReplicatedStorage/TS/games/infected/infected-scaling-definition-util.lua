-- https://lua.expert

local t1 = {}

function t1.scalingRequirementsFromDefinition(p1, p2) -- line: 5
    local scalingTiers = p2[p1].scalingTiers

    local function v1(p3) -- line: 7
        return p3.minPointsRequired
    end

    local v3 = table.create(#scalingTiers)

    for v4, v5 in scalingTiers do
        local _ = v4 - 1

        v3[v4] = v5.minPointsRequired
    end

    table.sort(v3)

    return v3
end

return {
    InfectedScalingDefinitionUtil = t1
}
