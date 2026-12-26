-- https://lua.expert

local assign = require(script.Parent.assign)
local None = require(script.Parent.None)
local Ref = require(script.Parent.PropMarkers.Ref)
local v1 = require(script.Parent.GlobalConfig).get()
local t1 = {
    [Ref] = None
}

local function forwardRef(p1) -- line: 15
    -- upvalues: assign (copy), Ref (copy), v1 (copy), t1 (copy)
    if v1.typeChecks then
        assert(typeof(p1) == "function", "Expected arg #1 to be a function")
    end

    return function(p2) -- line: 20
        -- upvalues: p1 (copy), assign (copy), Ref (copy), t1 (copy)
        local v3 = p2[Ref]

        return p1(assign({}, p2, t1), v3)
    end
end

return forwardRef
