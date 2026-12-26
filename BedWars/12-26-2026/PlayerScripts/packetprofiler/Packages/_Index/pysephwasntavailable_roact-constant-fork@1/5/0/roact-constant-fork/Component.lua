-- https://lua.expert

local assign = require(script.Parent.assign)
local ComponentLifecyclePhase = require(script.Parent.ComponentLifecyclePhase)
local Type = require(script.Parent.Type)
local Symbol = require(script.Parent.Symbol)
local invalidSetStateMessages = require(script.Parent.invalidSetStateMessages)
local internalAssert = require(script.Parent.internalAssert)
local v1 = require(script.Parent.GlobalConfig).get()
local InternalData = Symbol.named("InternalData")
local t1 = {
    __tostring = function(p1) -- __tostring | line: 29
        return p1.__componentName
    end
}
local t2 = {}

setmetatable(t2, t1)
t2[Type] = Type.StatefulComponentClass
t2.__index = t2
t2.__componentName = "Component"

function t2.extend(p2, p3) -- line: 45
    -- upvalues: Type (copy), v1 (copy), t1 (copy)
    if v1.typeChecks then
        assert(Type.of(p2) == Type.StatefulComponentClass, "Invalid `self` argument to `extend`.")
        assert(typeof(p3) == "string", "Component class name must be a string")
    end

    local t3 = {}

    for v4, v5 in pairs(p2) do
        if v4 ~= "extend" then
            t3[v4] = v5
        end
    end

    t3[Type] = Type.StatefulComponentClass
    t3.__index = t3
    t3.__componentName = p3
    setmetatable(t3, t1)

    return t3
end

function t2.__getDerivedState(p4, p5, p6) -- line: 71
    -- upvalues: Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p4) == Type.StatefulComponentInstance, "Invalid use of `__getDerivedState`")
    end

    local componentClass = p4[InternalData].componentClass

    if componentClass.getDerivedStateFromProps ~= nil then
        local v7 = componentClass.getDerivedStateFromProps(p5, p6)

        if v7 ~= nil then
            if v1.typeChecks then
                assert(typeof(v7) == "table", "getDerivedStateFromProps must return a table!")
            end

            return v7
        end
    end

    return nil
end

function t2.setState(p7, p8) -- line: 94
    -- upvalues: assign (copy), ComponentLifecyclePhase (copy), Type (copy), invalidSetStateMessages (copy), v1 (copy), InternalData (copy)
    if v1.typeChecks then
        assert(Type.of(p7) == Type.StatefulComponentInstance, "Invalid `self` argument to `extend`.")
    end

    local v10 = p7[InternalData]
    local lifecyclePhase = v10.lifecyclePhase

    if lifecyclePhase ~= ComponentLifecyclePhase.ShouldUpdate and lifecyclePhase ~= ComponentLifecyclePhase.WillUpdate and lifecyclePhase ~= ComponentLifecyclePhase.Render then
        if lifecyclePhase ~= ComponentLifecyclePhase.WillUnmount then
            local pendingState = v10.pendingState
            local v11

            if typeof(p8) == "function" then
                v11 = p8(pendingState or p7.state, p7.props)

                if v11 == nil then
                    return
                end
            elseif typeof(p8) == "table" then
                v11 = p8
            else
                error("Invalid argument to setState, expected function or table", 2)
            end

            local v12 = if pendingState == nil then assign({}, p7.state, v11) else assign(pendingState, v11)

            if lifecyclePhase == ComponentLifecyclePhase.Init then
                p7.state = assign(v12, (p7:__getDerivedState(p7.props, v12)))
            elseif lifecyclePhase ~= ComponentLifecyclePhase.DidMount and lifecyclePhase ~= ComponentLifecyclePhase.DidUpdate and lifecyclePhase ~= ComponentLifecyclePhase.ReconcileChildren then
                if lifecyclePhase == ComponentLifecyclePhase.Idle then
                    p7:__update(nil, v12)
                else
                    local v14 = invalidSetStateMessages.default:format((tostring(v10.componentClass)))

                    error(v14, 2)
                end
            else
                v10.pendingState = assign(v12, (p7:__getDerivedState(p7.props, v12)))
            end
        end
    else
        local v17 = invalidSetStateMessages[v10.lifecyclePhase]:format((tostring(v10.componentClass)))

        error(v17, 2)

        local pendingState = v10.pendingState
        local v18

        if typeof(p8) == "function" then
            v18 = p8(pendingState or p7.state, p7.props)

            if v18 == nil then
                return
            end
        elseif typeof(p8) == "table" then
            v18 = p8
        else
            error("Invalid argument to setState, expected function or table", 2)
        end

        local v19 = if pendingState == nil then assign({}, p7.state, v18) else assign(pendingState, v18)

        if lifecyclePhase == ComponentLifecyclePhase.Init then
            p7.state = assign(v19, (p7:__getDerivedState(p7.props, v19)))
        elseif lifecyclePhase ~= ComponentLifecyclePhase.DidMount and lifecyclePhase ~= ComponentLifecyclePhase.DidUpdate and lifecyclePhase ~= ComponentLifecyclePhase.ReconcileChildren then
            if lifecyclePhase == ComponentLifecyclePhase.Idle then
                p7:__update(nil, v19)
            else
                local v21 = invalidSetStateMessages.default:format((tostring(v10.componentClass)))

                error(v21, 2)
            end
        else
            v10.pendingState = assign(v19, (p7:__getDerivedState(p7.props, v19)))
        end
    end
end

function t2.getElementTraceback(p9) -- line: 178
    -- upvalues: InternalData (copy)
    return p9[InternalData].virtualNode.currentElement.source
end

function t2.render(p10) -- line: 189
    -- upvalues: InternalData (copy)
    local v23 = ("The component %q is missing the `render` method.\n`render` must be defined when creating a Roact component!"):format((tostring(p10[InternalData].componentClass)))

    error(v23, 0)
end

function t2.__getContext(p11, p12) -- line: 201
    -- upvalues: Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if not v1.internalTypeChecks then
        return p11[InternalData].virtualNode.context[p12]
    end

    internalAssert(Type.of(p11) == Type.StatefulComponentInstance, "Invalid use of `__getContext`")
    internalAssert(p12 ~= nil, "Context key cannot be nil")

    return p11[InternalData].virtualNode.context[p12]
end

function t2.__addContext(p13, p14, p15) -- line: 217
    -- upvalues: assign (copy), Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p13) == Type.StatefulComponentInstance, "Invalid use of `__addContext`")
    end

    local virtualNode = p13[InternalData].virtualNode

    if virtualNode.originalContext == nil then
        virtualNode.originalContext = virtualNode.context
    end

    local context = virtualNode.context

    virtualNode.context = assign({}, context, {
        [p14] = p15
    })
end

function t2.__validateProps(p16, p17) -- line: 244
    -- upvalues: v1 (copy), InternalData (copy)
    if v1.propValidation then
        local validateProps = p16[InternalData].componentClass.validateProps

        if validateProps ~= nil then
            if typeof(validateProps) ~= "function" then
                error(("validateProps must be a function, but it is a %s.\nCheck the definition of the component %q."):format(typeof(validateProps), p16.__componentName))
            end

            local v26, v27 = validateProps(p17)

            if not v26 then
                local v28 = v27 or "<Validator function did not supply a message>"

                error(("Property validation failed in %s: %s\n\n%s"):format(p16.__componentName, tostring(v28), p16:getElementTraceback() or "<enable element tracebacks>"), 0)
            end
        end
    end
end

function t2.__mount(p18, p19, p20) -- line: 283
    -- upvalues: assign (copy), ComponentLifecyclePhase (copy), Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p18) == Type.StatefulComponentClass, "Invalid use of `__mount`")
        internalAssert(Type.of(p20) == Type.VirtualNode, "Expected arg #2 to be of type VirtualNode")
    end

    local currentElement, hostParent = p20.currentElement, p20.hostParent
    local t4 = {
        pendingState = nil,
        reconciler = p19,
        virtualNode = p20,
        componentClass = p18,
        lifecyclePhase = ComponentLifecyclePhase.Init
    }
    local t5 = {
        [Type] = Type.StatefulComponentInstance,
        [InternalData] = t4
    }

    setmetatable(t5, p18)
    p20.instance = t5

    local props = currentElement.props

    if p18.defaultProps ~= nil then
        props = assign({}, p18.defaultProps, props)
    end

    t5:__validateProps(props)
    t5.props = props
    t5._context = assign({}, p20.legacyContext)
    t5.state = assign({}, t5:__getDerivedState(t5.props, {}))

    if t5.init ~= nil then
        t5:init(t5.props)
        assign(t5.state, t5:__getDerivedState(t5.props, t5.state))
    end

    p20.legacyContext = t5._context
    t4.lifecyclePhase = ComponentLifecyclePhase.Render

    local v30 = t5:render()

    t4.lifecyclePhase = ComponentLifecyclePhase.ReconcileChildren
    p19.updateVirtualNodeWithRenderResult(p20, hostParent, v30)

    if t5.didMount ~= nil then
        t4.lifecyclePhase = ComponentLifecyclePhase.DidMount
        t5:didMount()
    end

    if t4.pendingState ~= nil then
        t5:__update(nil, nil)
    end

    t4.lifecyclePhase = ComponentLifecyclePhase.Idle
end

function t2.__unmount(p21) -- line: 357
    -- upvalues: ComponentLifecyclePhase (copy), Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p21) == Type.StatefulComponentInstance, "Invalid use of `__unmount`")
    end

    local v32 = p21[InternalData]
    local virtualNode, reconciler = v32.virtualNode, v32.reconciler

    if p21.willUnmount ~= nil then
        v32.lifecyclePhase = ComponentLifecyclePhase.WillUnmount
        p21:willUnmount()
    end

    for _, v33 in pairs(virtualNode.children) do
        reconciler.unmountVirtualNode(v33)
    end
end

function t2.__update(p22, p23, p24) -- line: 382
    -- upvalues: assign (copy), Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p22) == Type.StatefulComponentInstance, "Invalid use of `__update`")
        internalAssert(Type.of(p23) == Type.Element or p23 == nil, "Expected arg #1 to be of type Element or nil")
        internalAssert(typeof(p24) == "table" or p24 == nil, "Expected arg #2 to be of type table or nil")
    end

    local v37 = p22[InternalData]
    local componentClass = v37.componentClass
    local props = p22.props

    if p23 ~= nil then
        local props2 = p23.props

        if componentClass.defaultProps ~= nil then
            props2 = assign({}, componentClass.defaultProps, props2)
        end

        props = props2
        p22:__validateProps(props2)
    end

    local v38 = p24
    local n1 = 0

    while true do
        local pendingState

        if v37.pendingState ~= nil then
            pendingState = v37.pendingState
            v37.pendingState = nil
        end

        if v38 ~= nil or props ~= p22.props then
            local v39 = if pendingState == nil then v38 or p22.state else assign(pendingState, v38)
            local v40 = p22:__getDerivedState(props, v39)

            pendingState = if v40 ~= nil then assign({}, v39, v40) else v39
            v38 = nil
        end

        if not p22:__resolveUpdate(props, pendingState) then
            break
        end

        local v41 = n1 + 1

        if v41 > 100 then
            error(("The component %q has reached the setState update recursion limit.\nWhen using `setState` in `didUpdate`, make sure that it won't repeat infinitely!"):format((tostring(v37.componentClass))), 3)
        end

        if v37.pendingState == nil then
            return true
        end

        n1 = v41
    end

    return false
end

function t2.__resolveUpdate(p25, p26, p27) -- line: 459
    -- upvalues: ComponentLifecyclePhase (copy), Type (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    if v1.internalTypeChecks then
        internalAssert(Type.of(p25) == Type.StatefulComponentInstance, "Invalid use of `__resolveUpdate`")
    end

    local v43 = p25[InternalData]
    local virtualNode, reconciler = v43.virtualNode, v43.reconciler
    local props, state = p25.props, p25.state
    local v44 = if p26 == nil then props else p26
    local v45 = if p27 == nil then state else p27
    local v46 = p25.shouldUpdate == nil
    local v47

    if not v46 then
        v43.lifecyclePhase = ComponentLifecyclePhase.ShouldUpdate
        v47 = p25:shouldUpdate(v44, v45)
    end

    if v46 or v47 then
        if p25.willUpdate ~= nil then
            v43.lifecyclePhase = ComponentLifecyclePhase.WillUpdate
            p25:willUpdate(v44, v45)
        end

        v43.lifecyclePhase = ComponentLifecyclePhase.Render
        p25.props = v44
        p25.state = v45

        local v48 = virtualNode.instance:render()

        v43.lifecyclePhase = ComponentLifecyclePhase.ReconcileChildren
        reconciler.updateVirtualNodeWithRenderResult(virtualNode, virtualNode.hostParent, v48)

        if p25.didUpdate ~= nil then
            v43.lifecyclePhase = ComponentLifecyclePhase.DidUpdate
            p25:didUpdate(props, state)
        end

        v43.lifecyclePhase = ComponentLifecyclePhase.Idle

        return true
    end

    v43.lifecyclePhase = ComponentLifecyclePhase.Idle

    return false
end

return t2
