-- https://lua.expert

local DESCRIPTIONS_BY_METRIC = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission-metrics").DESCRIPTIONS_BY_METRIC

return {
    getClanWarMissionDescription = function(p1) -- getClanWarMissionDescription | line: 14
        -- upvalues: DESCRIPTIONS_BY_METRIC (copy)
        local overrideDescription = p1.overrideDescription

        if overrideDescription == nil then
            overrideDescription = DESCRIPTIONS_BY_METRIC[p1.metricType](p1.completionValue)
        end

        return overrideDescription
    end
}
