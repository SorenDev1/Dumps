-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "LevelSystem"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 14
    p1.startingLevel = p2
    p1.maxLevel = p3
    p1.getExperienceForLevel = p4
end

function self.getLevelFromExperience(p5, p6) -- line: 19
    local v3 = p5.startingLevel
    local v4 = p5.startingLevel + 1
    local v5 = false

    while true do
        if v5 then
            v4 += 1
        else
            v5 = true
        end

        if not (v4 <= p5.maxLevel) then
            return v3
        end

        if p6 < p5:getTotalExperienceForLevel(v4) then
            break
        end

        v3 += 1
    end

    return v3
end

function self.getTotalExperienceForLevel(p7, p8) -- line: 44
    local n1 = 0
    local n2 = 0
    local v6 = false

    while true do
        if v6 then
            n2 += 1
        else
            v6 = true
        end

        if n2 <= p8 then
            n1 += p7.getExperienceForLevel(n2)
            continue
        end

        break
    end

    return n1
end

function self.getCurrExperienceProgression(p9, p10, p11) -- line: 63
    return p10 - p9:getTotalExperienceForLevel(p11)
end

return {
    LevelSystem = self
}
