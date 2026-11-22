-- https://lua.expert

local function rotate_indice(p1, p2) -- line: 3
    return (p1 - 1) % p2 + 1
end

local t1 = {
    filled = function(p3) -- filled | line: 9
        return #p3.history == p3.max_length
    end,
    push = function(p4, p5) -- push | line: 13
        if p4:filled() then
            p4.history[p4.oldest] = p5

            if p4.oldest == p4.max_length then
                p4.oldest = 1
            else
                p4.oldest += 1
            end
        else
            p4.history[#p4.history + 1] = p5
        end
    end,
    metatable = {}
}

function t1.metatable.__index(p6, p7) -- line: 27
    local v1 = #p6.history

    if p7 == 0 or v1 < math.abs(p7) then
        return nil
    end

    if p7 >= 1 then
        local v2 = (p6.oldest - p7 - 1) % v1 + 1

        return p6.history[v2]
    end

    if p7 <= -1 then
        local v3 = (p7 + 1 + p6.oldest - 1) % v1 + 1

        return p6.history[v3]
    end
end

function t1.metatable.__len(p8) -- line: 41
    return #p8.history
end

function t1.new(p9) -- line: 45
    -- upvalues: t1 (copy)
    if type(p9) ~= "number" or p9 <= 1 then
        error("Buffer length must be a positive integer")
    end

    local t2 = {
        oldest = 1,
        history = {},
        max_length = p9,
        push = t1.push,
        filled = t1.filled
    }

    setmetatable(t2, t1.metatable)

    return t2
end

return t1
