-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "WeightedSelect"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 14
    p1.objects = {}
    p1.cumulativeWeight = 0
    p1.maxElementWeight = 0
    p1:setObjects(p2)
end

function self.setObjects(p3, p4) -- line: 20
    local function v3(p5, p6) -- line: 22
        return p5.weight > p6.weight
    end

    table.sort(p4, v3)
    p3.objects = p4

    local n1 = 0

    for _, v4 in p4 do
        n1 += v4.weight
        p3.maxElementWeight = math.max(p3.maxElementWeight, v4.weight)
    end

    p3.cumulativeWeight = n1
end

function self.getCumulativeWeight(p7) -- line: 34
    return p7.cumulativeWeight
end

function self.getMaxElementWeight(p8) -- line: 37
    return p8.maxElementWeight
end

function self.selectRandom(p9, p10) -- line: 40
    local v5 = if p10 == nil then 1 else p10
    local v6 = math.random() * p9.cumulativeWeight
    local n2 = 0
    local v7 = false

    while true do
        if v7 then
            n2 += 1
        else
            v7 = true
        end

        if n2 < v5 - 1 then
            v6 = math.max(v6, math.random() * p9.cumulativeWeight)
            continue
        end

        break
    end

    local n3 = 0
    local n4 = 0
    local v9 = false
    local v10

    while true do
        if v9 then
            n4 += 1
        else
            v9 = true
        end

        if not (n4 < #p9.objects) then
            return p9.objects[1]
        end

        v10 = p9.objects[n4 + 1]

        if not (n3 < v6 and v6 <= n3 + v10.weight) then
            n3 += v10.weight
            continue
        end

        break
    end

    return v10
end

function self.getObjects(p11) -- line: 82
    return p11.objects
end

function self.getObjectPercentages(p12) -- line: 85
    local objects = p12.objects
    local v12 = table.create(#objects)

    for v13, v14 in objects do
        local _ = v13 - 1

        v12[v13] = {
            object = v14,
            percentage = v14.weight / p12.cumulativeWeight
        }
    end

    return v12
end

return {
    WeightedSelect = self
}
