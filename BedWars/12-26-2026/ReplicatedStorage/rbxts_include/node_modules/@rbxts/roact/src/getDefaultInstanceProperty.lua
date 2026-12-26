-- https://lua.expert

local Nil = require(script.Parent.Symbol).named("Nil")
local t1 = {}

local function getDefaultInstanceProperty(p1, p2) -- line: 16
    -- upvalues: Nil (copy), t1 (copy)
    local v1 = t1[p1]
    local v2, v3, t2

    if v1 then
        v2 = v1[p2]

        if v2 == Nil then
            return true, nil
        end

        v3 = v2 == nil
    else
        t2 = {}
        t1[p1] = t2
    end

    if not (v1 and v3 or not v1) then
        return true, v2
    end

    local v4 = v1 or t2
    local v5 = Instance.new(p1)

    local function v6() -- line: 37
        -- upvalues: p2 (copy), v5 (copy)
        return v5[p2]
    end

    local ok, result = pcall(v6)

    v5:Destroy()

    if ok then
        if result == nil then
            v4[p2] = Nil

            return ok, result
        end

        v4[p2] = result
    end

    return ok, result
end

return getDefaultInstanceProperty
