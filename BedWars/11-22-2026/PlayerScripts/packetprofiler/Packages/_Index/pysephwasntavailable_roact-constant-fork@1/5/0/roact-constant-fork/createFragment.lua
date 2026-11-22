-- https://lua.expert

local ElementKind = require(script.Parent.ElementKind)
local Type = require(script.Parent.Type)

local function createFragment(p1) -- line: 4
    -- upvalues: ElementKind (copy), Type (copy)
    return {
        [Type] = Type.Element,
        [ElementKind] = ElementKind.Fragment,
        elements = p1
    }
end

return createFragment
