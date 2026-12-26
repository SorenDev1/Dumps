-- https://lua.expert

local Type = require(script.Parent.Type)
local Symbol = require(script.Parent.Symbol)

local function noop() -- line: 5
    return nil
end

local t1 = {
    UseParentKey = Symbol.named("UseParentKey")
}

function t1.iterateElements(p1) -- line: 43
    -- upvalues: Type (copy), noop (copy), t1 (copy)
    if Type.of(p1) == Type.Element then
        local v1 = false

        return function(_, _) -- line: 50
            -- upvalues: p1 (copy), v1 (ref), t1 (copy)
            if v1 then
                return nil
            end

            v1 = true

            return t1.UseParentKey, p1
        end
    end

    local v2 = typeof(p1)

    if p1 == nil or v2 == "boolean" then
        return noop
    end

    if v2 == "table" then
        return pairs(p1)
    end

    error("Invalid elements")
end

function t1.getElementByKey(p4, p5) -- line: 82
    -- upvalues: Type (copy), t1 (copy)
    if p4 == nil or typeof(p4) == "boolean" then
        return nil
    end

    if Type.of(p4) == Type.Element then
        return if p5 == t1.UseParentKey then p4 else nil
    end

    if typeof(p4) == "table" then
        return p4[p5]
    end

    error("Invalid elements")
end

return t1
