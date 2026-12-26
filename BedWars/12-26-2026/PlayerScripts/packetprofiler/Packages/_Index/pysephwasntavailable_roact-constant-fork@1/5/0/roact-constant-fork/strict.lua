-- https://lua.expert

local function strict(p1, p2) -- line: 2
    local v1 = p2 or tostring(p1)

    return (setmetatable(p1, {
        __index = function(_, p4) -- __index | line: 8
            -- upvalues: v1 (copy)
            local v2 = ("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), v1)

            error(v2, 2)
        end,
        __newindex = function(_, p6, _) -- __newindex | line: 14
            -- upvalues: v1 (copy)
            local v3 = ("%q (%s) is not a valid member of %s"):format(tostring(p6), typeof(p6), v1)

            error(v3, 2)
        end
    }))
end

return strict
