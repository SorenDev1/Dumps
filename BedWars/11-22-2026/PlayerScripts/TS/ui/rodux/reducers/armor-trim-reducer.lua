-- https://lua.expert

local t1 = {
    allKitProgress = {},
    effectUnlocks = {},
    allKitXpPotential = {},
    selectedArmorTrimConfigs = {}
}

return {
    ArmorTrimReducer = function(p1, p2) -- ArmorTrimReducer | line: 8
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type ~= "SetArmorTrimData" then
            return v1
        end

        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        t2.allKitProgress = p2.allKitProgress
        t2.effectUnlocks = p2.effectUnlocks
        t2.allKitXpPotential = p2.allKitXpPotential
        t2.selectedArmorTrimConfigs = p2.selectedArmorTrimConfigs

        return t2
    end
}
