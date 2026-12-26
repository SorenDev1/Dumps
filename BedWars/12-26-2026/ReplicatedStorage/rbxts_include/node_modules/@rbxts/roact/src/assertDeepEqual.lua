-- https://lua.expert

local function deepEqual(p1, p2) -- line: 10
    -- upvalues: deepEqual (copy)
    if typeof(p1) ~= typeof(p2) then
        return false, (("{1} is of type %s, but {2} is of type %s"):format(typeof(p1), (typeof(p2))))
    end

    if typeof(p1) == "table" then
        local t1 = {}

        for v1, v2 in pairs(p1) do
            t1[v1] = true

            local v3, v4 = deepEqual(v2, p2[v1])

            if not v3 and v4 then
                return false, (v4:gsub("{1}", ("{1}[%s]"):format((tostring(v1)))):gsub("{2}", ("{2}[%s]"):format((tostring(v1)))))
            end
        end

        for v5, v6 in pairs(p2) do
            if not t1[v5] then
                local v7, v8 = deepEqual(v6, p1[v5])

                if not v7 and v8 then
                    return false, (v8:gsub("{1}", ("{1}[%s]"):format((tostring(v5)))):gsub("{2}", ("{2}[%s]"):format((tostring(v5)))))
                end
            end
        end

        return true, nil
    end

    if p1 == p2 then
        return true, nil
    end

    return false, "{1} ~= {2}"
end

local function assertDeepEqual(p3, p4) -- line: 57
    -- upvalues: deepEqual (copy)
    local v9, v10 = deepEqual(p3, p4)

    if not v9 and v10 then
        local v11 = ("Values were not deep-equal.\n%s"):format((v10:gsub("{1}", "first"):gsub("{2}", "second")))

        error(v11, 2)
    end
end

return assertDeepEqual
