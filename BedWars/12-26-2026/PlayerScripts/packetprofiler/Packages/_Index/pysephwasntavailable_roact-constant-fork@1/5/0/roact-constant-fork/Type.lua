-- https://lua.expert

local Symbol = require(script.Parent.Symbol)
local strict = require(script.Parent.strict)
local v1 = newproxy(true)
local t1 = {}

local function addType(p1) -- line: 19
    -- upvalues: Symbol (copy), t1 (copy)
    t1[p1] = Symbol.named("Roact" .. p1)
end

t1.Binding = Symbol.named("RoactBinding")
t1.Element = Symbol.named("RoactElement")
t1.HostChangeEvent = Symbol.named("RoactHostChangeEvent")
t1.HostEvent = Symbol.named("RoactHostEvent")
t1.StatefulComponentClass = Symbol.named("RoactStatefulComponentClass")
t1.StatefulComponentInstance = Symbol.named("RoactStatefulComponentInstance")
t1.VirtualNode = Symbol.named("RoactVirtualNode")
t1.VirtualTree = Symbol.named("RoactVirtualTree")

function t1.of(p2) -- line: 32
    -- upvalues: v1 (copy)
    return if typeof(p2) == "table" then p2[v1] else nil
end

getmetatable(v1).__index = t1

getmetatable(v1).__tostring = function() -- line: 42
    return "RoactType"
end

strict(t1, "Type")

return v1
