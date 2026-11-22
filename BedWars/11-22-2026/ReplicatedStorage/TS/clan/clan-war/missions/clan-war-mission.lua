-- https://lua.expert

local DESCRIPTIONS_BY_METRIC = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission-metrics").DESCRIPTIONS_BY_METRIC
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "ClanWarMission"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 16
    p1.definition = p2
end

function self.isValidForQueue(p3, p4) -- line: 19
    if p3.definition.allowOnlyInQueues then
        local allowOnlyInQueues = p3.definition.allowOnlyInQueues

        return table.find(allowOnlyInQueues, p4) ~= nil
    end

    local disallowInQueues = p3.definition.disallowInQueues

    if disallowInQueues ~= nil then
        disallowInQueues = table.find(disallowInQueues, p4) ~= nil
    end

    return not disallowInQueues
end

function self.getDescription(p5) -- line: 32
    -- upvalues: DESCRIPTIONS_BY_METRIC (copy)
    local overrideDescription = p5.definition.overrideDescription

    if overrideDescription == nil then
        overrideDescription = DESCRIPTIONS_BY_METRIC[p5.definition.metricType](p5.definition.completionValue)
    end

    return overrideDescription
end

return {
    ClanWarMission = self
}
