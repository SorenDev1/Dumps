-- https://lua.expert

local t1 = {}

function t1.getNextIndexWithLooping(p1, p2) -- line: 5
    if #p1 - 1 <= p2 then
        return 0
    end

    return p2 + 1
end

function t1.getPreviousIndexWithLooping(p3, p4) -- line: 12
    if p4 <= 0 then
        return #p3 - 1
    end

    return p4 - 1
end

function t1.removeFromArray(p5, p6) -- line: 19
    local v1 = (table.find(p5, p6) or 0) - 1

    if v1 == -1 then
        return false
    end

    table.remove(p5, v1 + 1)

    return true
end

return {
    ArrayUtil = t1
}
