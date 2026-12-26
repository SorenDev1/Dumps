-- https://lua.expert

local t2 = {}
local t1 = {}

function t1.addRule(p1) -- line: 12
    -- upvalues: t2 (copy)
    t2[p1] = true

    return function() -- line: 15
        -- upvalues: p1 (copy), t2 (copy)
        local v1 = t2[p1] ~= nil

        t2[p1] = nil

        return v1
    end
end

function t1.canHit(p2, p3) -- line: 25
    -- upvalues: t2 (copy)
    for v2 in t2 do
        if v2(p2, p3) then
            return true
        end
    end

    return false
end

return {
    ProjectileAllyHit = t1
}
