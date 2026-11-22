-- https://lua.expert

local Children = require(script.Parent.PropMarkers.Children)
local ElementKind = require(script.Parent.ElementKind)
local Logging = require(script.Parent.Logging)
local Type = require(script.Parent.Type)
local v1 = require(script.Parent.GlobalConfig).get()

local function createElement(p1, p2, p3) -- line: 37
    -- upvalues: Children (copy), ElementKind (copy), Logging (copy), Type (copy), v1 (copy)
    if v1.typeChecks then
        assert(p1 ~= nil, "`component` is required")
        assert(typeof(p2) == "table" or p2 == nil, "`props` must be a table or nil")
        assert(typeof(p3) == "table" or p3 == nil, "`children` must be a table or nil")
    end

    local v5 = if p2 == nil then {} else p2

    if p3 ~= nil then
        if v5[Children] ~= nil then
            Logging.warnOnce("The prop `Roact.Children` was defined but was overridden by the third parameter to createElement!\nThis can happen when a component passes props through to a child element but also uses the `children` argument:\n\n\tRoact.createElement(\"Frame\", passedProps, {\n\t\tchild = ...\n\t})\n\nInstead, consider using a utility function to merge tables of children together:\n\n\tlocal children = mergeTables(passedProps[Roact.Children], {\n\t\tchild = ...\n\t})\n\n\tlocal fullProps = mergeTables(passedProps, {\n\t\t[Roact.Children] = children\n\t})\n\n\tRoact.createElement(\"Frame\", fullProps)")
        end

        v5[Children] = p3
    end

    local v6 = ElementKind.fromComponent(p1)
    local t1 = {
        [Type] = Type.Element,
        [ElementKind] = v6,
        component = p1,
        props = v5
    }

    if v1.elementTracing then
        t1.source = debug.traceback("", 2):sub(2)
    end

    return t1
end

return createElement
