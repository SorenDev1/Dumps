-- https://lua.expert

local t1 = {}

t1.generateId = function(p1, p2) -- line: 5
    local v1 = if p2 == nil then "ABCDEFGHIJKLMNPQRSTUVWXYZ123456789" else p2
    local v2 = #v1
    local v3 = ""
    local n1 = 0
    local v4 = false

    while true do
        if v4 then
            n1 += 1
        else
            v4 = true
        end

        if n1 < p1 then
            local v6 = math.floor(math.random() * v2)

            v3 ..= string.sub(v1, v6 + 1, v6 + 1)
            continue
        end

        break
    end

    return v3
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "IncrementingId"
    end
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4, p5, p6) -- line: 44
    p3.startingNumber = p4
    p3.maxNumber = p5
    p3.rollOver = p6
    p3.id = p4
end

function self.getCurrId(p7) -- line: 50
    return p7.id
end

function self.getNextId(p8) -- line: 53
    if p8.id + 1 > p8.maxNumber then
        if p8.rollOver then
            return p8.startingNumber
        end
    else
        p8.id += 1
    end

    return p8.id
end

t1.IncrementingId = self

return {
    IdUtil = t1
}
