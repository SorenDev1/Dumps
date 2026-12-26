-- https://lua.expert

local Symbol = require(script.Parent.Symbol)
local strict = require(script.Parent.strict)
local Portal = require(script.Parent.Portal)
local v1 = newproxy(true)
local t1 = {
    Portal = Symbol.named("Portal"),
    Host = Symbol.named("Host"),
    Function = Symbol.named("Function"),
    Stateful = Symbol.named("Stateful"),
    Fragment = Symbol.named("Fragment"),
    of = function(p1) -- of | line: 25
        -- upvalues: v1 (copy)
        return if typeof(p1) == "table" then p1[v1] else nil
    end
}
local t2 = {
    string = t1.Host,
    ["function"] = t1.Function,
    table = t1.Stateful
}

function t1.fromComponent(p2) -- line: 39
    -- upvalues: Portal (copy), v1 (copy), t2 (copy)
    if p2 == Portal then
        return v1.Portal
    end

    return t2[typeof(p2)]
end

getmetatable(v1).__index = t1
strict(t1, "ElementKind")

return v1
