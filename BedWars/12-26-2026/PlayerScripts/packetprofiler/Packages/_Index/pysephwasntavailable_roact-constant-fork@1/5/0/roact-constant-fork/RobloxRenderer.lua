-- https://lua.expert

local Binding = require(script.Parent.Binding)
local Children = require(script.Parent.PropMarkers.Children)
local ElementKind = require(script.Parent.ElementKind)
local SingleEventManager = require(script.Parent.SingleEventManager)
local getDefaultInstanceProperty = require(script.Parent.getDefaultInstanceProperty)
local Ref = require(script.Parent.PropMarkers.Ref)
local Constant = require(script.Parent.PropMarkers.Constant)
local Type = require(script.Parent.Type)
local internalAssert = require(script.Parent.internalAssert)
local v1 = require(script.Parent.GlobalConfig).get()

local function identity(...) -- line: 33
    return ...
end

local function applyRef(p1, p2) -- line: 37
    -- upvalues: Binding (copy), Type (copy)
    if p1 ~= nil then
        if typeof(p1) == "function" then
            p1(p2)
        elseif Type.of(p1) == Type.Binding then
            Binding.update(p1, p2)
        else
            error(("Invalid ref: Expected type Binding but got %s"):format((typeof(p1))))
        end
    end
end

local function setRobloxInstanceProperty(p3, p4, p5) -- line: 52
    -- upvalues: getDefaultInstanceProperty (copy)
    local v2 = p5

    if p5 == nil then
        local ClassName = p3.ClassName
        local v3

        v3, v2 = getDefaultInstanceProperty(ClassName, p4)
    end

    p3[p4] = v2
end

local function removeBinding(p6, p7) -- line: 65
    p6.bindings[p7]()
    p6.bindings[p7] = nil
end

local function attachBinding(p8, p9, p10) -- line: 71
    -- upvalues: Binding (copy), getDefaultInstanceProperty (copy), Constant (copy), identity (copy)
    local function updateBoundProperty(p11) -- line: 72
        -- upvalues: p8 (copy), p9 (copy), getDefaultInstanceProperty (copy), Constant (copy), identity (copy)
        if p11 == Constant.SkipBindingUpdate then
            return
        end

        local function v4() -- line: 77
            -- upvalues: p11 (copy), p8 (copy), p9 (copy), getDefaultInstanceProperty (copy)
            local hostObject = p8.hostObject
            local v5 = p11

            if p11 == nil then
                local ClassName = hostObject.ClassName
                local v6

                v6, v5 = getDefaultInstanceProperty(ClassName, p9)
            end

            hostObject[p9] = v5
        end

        local v7, v8 = xpcall(v4, identity)

        if v7 then
            return
        end

        local source = p8.currentElement.source

        if source == nil then
            source = "<enable element tracebacks>"
        end

        local v9 = ("Error updating props:\n\t%s\nIn element:\n%s\n"):format(v8, source)

        error(v9, 0)
    end

    if p8.bindings == nil then
        p8.bindings = {}
    end

    p8.bindings[p9] = Binding.subscribe(p10, updateBoundProperty)
    updateBoundProperty(p10:getValue())
end

local function detachAllBindings(p12) -- line: 102
    if p12.bindings == nil then
        return
    end

    for _, v10 in pairs(p12.bindings) do
        v10()
    end

    p12.bindings = nil
end

local function applyProp(p13, p14, p15, p16) -- line: 111
    -- upvalues: Children (copy), SingleEventManager (copy), getDefaultInstanceProperty (copy), Ref (copy), Type (copy), attachBinding (copy)
    if p15 ~= p16 and p14 ~= Ref and p14 ~= Children then
        local v11 = Type.of(p14)

        if v11 ~= Type.HostEvent and v11 ~= Type.HostChangeEvent then
            local v12 = Type.of(p15) == Type.Binding

            if Type.of(p16) == Type.Binding then
                p13.bindings[p14]()
                p13.bindings[p14] = nil
            end

            if v12 then
                attachBinding(p13, p14, p15)
            else
                local hostObject = p13.hostObject
                local v13 = p15

                if p15 == nil then
                    local ClassName = hostObject.ClassName
                    local v14

                    v14, v13 = getDefaultInstanceProperty(ClassName, p14)
                end

                hostObject[p14] = v13
            end
        else
            if p13.eventManager == nil then
                p13.eventManager = SingleEventManager.new(p13.hostObject)
            end

            local name = p14.name

            if v11 == Type.HostChangeEvent then
                p13.eventManager:connectPropertyChange(name, p15)
            else
                p13.eventManager:connectEvent(name, p15)
            end
        end
    end
end

local function applyProps(p17, p18) -- line: 153
    -- upvalues: applyProp (copy)
    for v15, v16 in pairs(p18) do
        applyProp(p17, v15, v16, nil)
    end
end

local function updateProps(p19, p20, p21) -- line: 159
    -- upvalues: applyProp (copy)
    for v17, v18 in pairs(p21) do
        applyProp(p19, v17, v18, p20[v17])
    end

    for v20, v21 in pairs(p20) do
        if p21[v20] == nil then
            applyProp(p19, v20, nil, v21)
        end
    end
end

return {
    isHostObject = function(p22) -- isHostObject | line: 179
        return typeof(p22) == "Instance"
    end,
    mountHostNode = function(p23, p24) -- mountHostNode | line: 183
        -- upvalues: Children (copy), ElementKind (copy), Ref (copy), internalAssert (copy), v1 (copy), identity (copy), applyRef (copy), applyProps (copy)
        local currentElement, hostParent, hostKey = p24.currentElement, p24.hostParent, p24.hostKey

        if v1.internalTypeChecks then
            internalAssert(ElementKind.of(currentElement) == ElementKind.Host, "Element at given node is not a host Element")
        end

        if v1.typeChecks then
            assert(currentElement.props.Name == nil, "Name can not be specified as a prop to a host component in Roact.")
            assert(currentElement.props.Parent == nil, "Parent can not be specified as a prop to a host component in Roact.")
        end

        local v25 = Instance.new(currentElement.component)

        p24.hostObject = v25

        local function v26() -- line: 199
            -- upvalues: p24 (copy), currentElement (copy), applyProps (copy)
            applyProps(p24, currentElement.props)
        end

        local v27, v28 = xpcall(v26, identity)

        if not v27 then
            local source = currentElement.source

            if source == nil then
                source = "<enable element tracebacks>"
            end

            local v29 = ("Error applying props:\n\t%s\nIn element:\n%s\n"):format(v28, source)

            error(v29, 0)
        end

        v25.Name = tostring(hostKey)

        local v30 = currentElement.props[Children]

        if v30 ~= nil then
            p23.updateVirtualNodeWithChildren(p24, p24.hostObject, v30)
        end

        v25.Parent = hostParent
        p24.hostObject = v25
        applyRef(currentElement.props[Ref], v25)

        if p24.eventManager ~= nil then
            p24.eventManager:resume()
        end
    end,
    unmountHostNode = function(p25, p26) -- unmountHostNode | line: 232
        -- upvalues: Ref (copy), applyRef (copy)
        applyRef(p26.currentElement.props[Ref], nil)

        for _, v31 in pairs(p26.children) do
            p25.unmountVirtualNode(v31)
        end

        if p26.bindings ~= nil then
            for _, v32 in pairs(p26.bindings) do
                v32()
            end

            p26.bindings = nil
        end

        p26.hostObject:Destroy()
    end,
    updateHostNode = function(p27, p28, p29) -- updateHostNode | line: 246
        -- upvalues: Children (copy), Ref (copy), identity (copy), applyRef (copy), updateProps (copy)
        local props = p28.currentElement.props
        local props2 = p29.props

        if p28.eventManager ~= nil then
            p28.eventManager:suspend()
        end

        if props[Ref] ~= props2[Ref] then
            applyRef(props[Ref], nil)
            applyRef(props2[Ref], p28.hostObject)
        end

        local function v33() -- line: 260
            -- upvalues: p28 (copy), props (copy), props2 (copy), updateProps (copy)
            updateProps(p28, props, props2)
        end

        local v34, v35 = xpcall(v33, identity)

        if not v34 then
            local source = p29.source

            if source == nil then
                source = "<enable element tracebacks>"
            end

            local v36 = ("Error updating props:\n\t%s\nIn element:\n%s\n"):format(v35, source)

            error(v36, 0)
        end

        local v37 = p29.props[Children]

        if v37 ~= nil or props[Children] ~= nil then
            p27.updateVirtualNodeWithChildren(p28, p28.hostObject, v37)
        end

        if p28.eventManager ~= nil then
            p28.eventManager:resume()
        end

        return p28
    end
}
