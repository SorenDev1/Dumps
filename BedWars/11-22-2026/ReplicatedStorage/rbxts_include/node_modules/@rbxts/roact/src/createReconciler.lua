-- https://lua.expert

local Type = require(script.Parent.Type)
local ElementKind = require(script.Parent.ElementKind)
local ElementUtils = require(script.Parent.ElementUtils)
local Children = require(script.Parent.PropMarkers.Children)
local Symbol = require(script.Parent.Symbol)
local internalAssert = require(script.Parent.internalAssert)
local v1 = require(script.Parent.GlobalConfig).get()
local InternalData = Symbol.named("InternalData")

local function createReconciler(p1) -- line: 25
    -- upvalues: Type (copy), ElementKind (copy), ElementUtils (copy), Children (copy), internalAssert (copy), v1 (copy), InternalData (copy)
    local t1, mountVirtualNode, updateVirtualNode, unmountVirtualNode

    local function replaceVirtualNode(p2, p3) -- line: 37
        -- upvalues: mountVirtualNode (ref), unmountVirtualNode (ref)
        local hostParent, hostKey, depth, parent = p2.hostParent, p2.hostKey, p2.depth, p2.parent
        local v2 = p2.originalContext or p2.context
        local parentLegacyContext = p2.parentLegacyContext

        if not p2.wasUnmounted then
            unmountVirtualNode(p2)
        end

        local v3 = mountVirtualNode(p3, hostParent, hostKey, v2, parentLegacyContext)

        if v3 ~= nil then
            v3.depth = depth
            v3.parent = parent
        end

        return v3
    end

    local function updateChildren(p4, p5, p6) -- line: 70
        -- upvalues: mountVirtualNode (ref), updateVirtualNode (ref), unmountVirtualNode (ref), Type (copy), ElementUtils (copy), internalAssert (copy), v1 (copy)
        if v1.internalTypeChecks then
            internalAssert(Type.of(p4) == Type.VirtualNode, "Expected arg #1 to be of type VirtualNode")
        end

        p4.updateChildrenCount += 1

        local updateChildrenCount = p4.updateChildrenCount
        local t2 = {}

        for v5, v6 in pairs(p4.children) do
            local v7 = ElementUtils.getElementByKey(p6, v5)
            local v8 = updateVirtualNode(v6, v7)

            if p4.updateChildrenCount ~= updateChildrenCount then
                if v8 and v8 ~= p4.children[v5] then
                    unmountVirtualNode(v8)
                end

                return
            end

            if v8 ~= nil then
                p4.children[v5] = v8
            else
                t2[v5] = true
            end
        end

        for v9 in pairs(t2) do
            p4.children[v9] = nil
        end

        for v10, v11 in ElementUtils.iterateElements(p6) do
            local v12 = if v10 == ElementUtils.UseParentKey then p4.hostKey else v10

            if p4.children[v10] == nil then
                local v13 = mountVirtualNode(v11, p5, v12, p4.context, p4.legacyContext)

                if p4.updateChildrenCount ~= updateChildrenCount then
                    if v13 then
                        unmountVirtualNode(v13)
                    end

                    return
                end

                if v13 ~= nil then
                    v13.depth = p4.depth + 1
                    v13.parent = p4
                    p4.children[v10] = v13
                end
            end
        end
    end

    local function updateVirtualNodeWithChildren(p7, p8, p9) -- line: 143
        -- upvalues: updateChildren (copy)
        updateChildren(p7, p8, p9)
    end

    local function updateVirtualNodeWithRenderResult(p10, p11, p12) -- line: 147
        -- upvalues: updateChildren (copy), Type (copy)
        if Type.of(p12) ~= Type.Element and p12 ~= nil and typeof(p12) ~= "boolean" then
            error(("%s\n%s"):format("Component returned invalid children:", p10.currentElement.source or "<enable element tracebacks>"), 0)
        else
            updateChildren(p10, p11, p12)
        end
    end

    function unmountVirtualNode(p13) -- line: 164
        -- upvalues: p1 (copy), t1 (ref), unmountVirtualNode (ref), Type (copy), ElementKind (copy), internalAssert (copy), v1 (copy)
        if v1.internalTypeChecks then
            internalAssert(Type.of(p13) == Type.VirtualNode, "Expected arg #1 to be of type VirtualNode")
        end

        p13.wasUnmounted = true

        local v15 = ElementKind.of(p13.currentElement)

        if v15 == ElementKind.Host then
            p1.unmountHostNode(t1, p13)
        elseif v15 == ElementKind.Function then
            for _, v16 in pairs(p13.children) do
                unmountVirtualNode(v16)
            end
        elseif v15 == ElementKind.Stateful then
            p13.instance:__unmount()
        elseif v15 == ElementKind.Portal or v15 == ElementKind.Fragment then
            for _, v17 in pairs(p13.children) do
                unmountVirtualNode(v17)
            end
        else
            error(("Unknown ElementKind %q"):format((tostring(v15))), 2)
        end
    end

    local function updateFunctionVirtualNode(p14, p15) -- line: 195
        -- upvalues: updateVirtualNodeWithRenderResult (copy)
        local v19 = p15.component(p15.props)

        updateVirtualNodeWithRenderResult(p14, p14.hostParent, v19)

        return p14
    end

    local function updatePortalVirtualNode(p16, p17) -- line: 203
        -- upvalues: p1 (copy), mountVirtualNode (ref), unmountVirtualNode (ref), updateChildren (copy), Children (copy)
        local target = p16.currentElement.props.target
        local target2 = p17.props.target

        assert(p1.isHostObject(target2), "Expected target to be host object")

        if target2 == target then
            updateChildren(p16, target2, p17.props[Children])

            return p16
        end

        local hostParent, hostKey, depth, parent = p16.hostParent, p16.hostKey, p16.depth, p16.parent
        local v22 = p16.originalContext or p16.context
        local parentLegacyContext = p16.parentLegacyContext

        if not p16.wasUnmounted then
            unmountVirtualNode(p16)
        end

        local v23 = mountVirtualNode(p17, hostParent, hostKey, v22, parentLegacyContext)

        if v23 ~= nil then
            v23.depth = depth
            v23.parent = parent
        end

        return v23
    end

    local function updateFragmentVirtualNode(p18, p19) -- line: 222
        -- upvalues: updateChildren (copy)
        updateChildren(p18, p18.hostParent, p19.elements)

        return p18
    end

    function updateVirtualNode(p20, p21, p22) -- line: 240
        -- upvalues: p1 (copy), t1 (ref), mountVirtualNode (ref), unmountVirtualNode (ref), updateChildren (copy), updateVirtualNodeWithRenderResult (copy), Type (copy), ElementKind (copy), Children (copy), internalAssert (copy), v1 (copy)
        if v1.internalTypeChecks then
            internalAssert(Type.of(p20) == Type.VirtualNode, "Expected arg #1 to be of type VirtualNode")
        end

        if v1.typeChecks then
            assert(Type.of(p21) == Type.Element or typeof(p21) == "boolean" or p21 == nil, "Expected arg #2 to be of type Element, boolean, or nil")
        end

        if p20.currentElement == p21 and p22 == nil then
            return p20
        end

        if typeof(p21) == "boolean" or p21 == nil then
            unmountVirtualNode(p20)

            return nil
        end

        if p20.currentElement.component == p21.component then
            local v26 = ElementKind.of(p21)
            local v27, v28

            if v26 == ElementKind.Host then
                v27 = p1.updateHostNode(t1, p20, p21)
                v28 = true
            else
                v27 = p20

                if v26 == ElementKind.Function then
                    local v29 = p21.component(p21.props)

                    updateVirtualNodeWithRenderResult(p20, p20.hostParent, v29)
                    v28 = true
                elseif v26 == ElementKind.Stateful then
                    v28 = p20.instance:__update(p21, p22)
                else
                    if v26 == ElementKind.Portal then
                        local target = p20.currentElement.props.target
                        local target2 = p21.props.target

                        assert(p1.isHostObject(target2), "Expected target to be host object")

                        if target2 == target then
                            updateChildren(p20, target2, p21.props[Children])
                        else
                            local hostParent, hostKey, depth, parent = p20.hostParent, p20.hostKey, p20.depth, p20.parent
                            local v32 = p20.originalContext or p20.context
                            local parentLegacyContext = p20.parentLegacyContext

                            if not p20.wasUnmounted then
                                unmountVirtualNode(p20)
                            end

                            v27 = mountVirtualNode(p21, hostParent, hostKey, v32, parentLegacyContext)

                            if v27 ~= nil then
                                v27.depth = depth
                                v27.parent = parent
                            end
                        end
                    elseif v26 == ElementKind.Fragment then
                        updateChildren(p20, p20.hostParent, p21.elements)
                    else
                        error(("Unknown ElementKind %q"):format((tostring(v26))), 2)
                    end

                    v28 = true
                end
            end

            if v28 then
                v27.currentElement = p21
            end

            return v27
        end

        local hostParent, hostKey, depth, parent = p20.hostParent, p20.hostKey, p20.depth, p20.parent
        local v33 = p20.originalContext or p20.context
        local parentLegacyContext = p20.parentLegacyContext

        if not p20.wasUnmounted then
            unmountVirtualNode(p20)
        end

        local v34 = mountVirtualNode(p21, hostParent, hostKey, v33, parentLegacyContext)

        if v34 ~= nil then
            v34.depth = depth
            v34.parent = parent
        end

        return v34
    end

    local function createVirtualNode(p23, p24, p25, p26, p27) -- line: 297
        -- upvalues: p1 (copy), Type (copy), internalAssert (copy), v1 (copy)
        if v1.internalTypeChecks then
            internalAssert(p1.isHostObject(p24) or p24 == nil, "Expected arg #2 to be a host object")
            internalAssert(typeof(p26) == "table" or p26 == nil, "Expected arg #4 to be of type table or nil")
            internalAssert(typeof(p27) == "table" or p27 == nil, "Expected arg #5 to be of type table or nil")
        end

        if v1.typeChecks then
            assert(p25 ~= nil, "Expected arg #3 to be non-nil")
            assert(Type.of(p23) == Type.Element or typeof(p23) == "boolean", "Expected arg #1 to be of type Element or boolean")
        end

        return {
            [Type] = Type.VirtualNode,
            currentElement = p23,
            depth = 1,
            parent = nil,
            children = {},
            hostParent = p24,
            hostKey = p25,
            updateChildrenCount = 0,
            wasUnmounted = false,
            legacyContext = p27,
            parentLegacyContext = p27,
            context = p26 or {},
            originalContext = nil
        }
    end

    local function mountFunctionVirtualNode(p28) -- line: 345
        -- upvalues: updateVirtualNodeWithRenderResult (copy)
        local currentElement = p28.currentElement
        local v40 = currentElement.component(currentElement.props)

        updateVirtualNodeWithRenderResult(p28, p28.hostParent, v40)
    end

    local function mountPortalVirtualNode(p29) -- line: 353
        -- upvalues: p1 (copy), updateChildren (copy), Children (copy)
        local currentElement = p29.currentElement
        local target = currentElement.props.target
        local v41 = currentElement.props[Children]

        assert(p1.isHostObject(target), "Expected target to be host object")
        updateChildren(p29, target, v41)
    end

    local function mountFragmentVirtualNode(p30) -- line: 364
        -- upvalues: updateChildren (copy)
        local elements = p30.currentElement.elements

        updateChildren(p30, p30.hostParent, elements)
    end

    function mountVirtualNode(p31, p32, p33, p34, p35) -- line: 375
        -- upvalues: p1 (copy), t1 (ref), updateChildren (copy), updateVirtualNodeWithRenderResult (copy), createVirtualNode (copy), Type (copy), ElementKind (copy), Children (copy), internalAssert (copy), v1 (copy)
        if v1.internalTypeChecks then
            internalAssert(p1.isHostObject(p32) or p32 == nil, "Expected arg #2 to be a host object")
            internalAssert(typeof(p35) == "table" or p35 == nil, "Expected arg #5 to be of type table or nil")
        end

        if v1.typeChecks then
            assert(p33 ~= nil, "Expected arg #3 to be non-nil")
            assert(Type.of(p31) == Type.Element or typeof(p31) == "boolean", "Expected arg #1 to be of type Element or boolean")
        end

        if typeof(p31) == "boolean" then
            return nil
        end

        local v47 = ElementKind.of(p31)
        local v48 = createVirtualNode(p31, p32, p33, p34, p35)

        if v47 == ElementKind.Host then
            p1.mountHostNode(t1, v48)
        elseif v47 == ElementKind.Function then
            local currentElement = v48.currentElement
            local v49 = currentElement.component(currentElement.props)

            updateVirtualNodeWithRenderResult(v48, v48.hostParent, v49)
        elseif v47 == ElementKind.Stateful then
            p31.component:__mount(t1, v48)
        elseif v47 == ElementKind.Portal then
            local currentElement = v48.currentElement
            local target = currentElement.props.target
            local v50 = currentElement.props[Children]

            assert(p1.isHostObject(target), "Expected target to be host object")
            updateChildren(v48, target, v50)
        elseif v47 == ElementKind.Fragment then
            local elements = v48.currentElement.elements

            updateChildren(v48, v48.hostParent, elements)
        else
            error(("Unknown ElementKind %q"):format((tostring(v47))), 2)
        end

        return v48
    end

    t1 = {
        mountVirtualTree = function(p36, p37, p38) -- mountVirtualTree | line: 424
            -- upvalues: p1 (copy), mountVirtualNode (ref), Type (copy), v1 (copy), InternalData (copy)
            if v1.typeChecks then
                assert(Type.of(p36) == Type.Element, "Expected arg #1 to be of type Element")
                assert(p1.isHostObject(p37) or p37 == nil, "Expected arg #2 to be a host object")
            end

            local v54 = if p38 == nil then "RoactTree" else p38
            local t5 = {
                [Type] = Type.VirtualTree,
                [InternalData] = {
                    rootNode = nil,
                    mounted = true
                }
            }

            t5[InternalData].rootNode = mountVirtualNode(p36, p37, v54)

            return t5
        end,
        unmountVirtualTree = function(p39) -- unmountVirtualTree | line: 455
            -- upvalues: unmountVirtualNode (ref), Type (copy), v1 (copy), InternalData (copy)
            local v55 = p39[InternalData]

            if v1.typeChecks then
                assert(Type.of(p39) == Type.VirtualTree, "Expected arg #1 to be a Roact handle")
                assert(v55.mounted, "Cannot unmounted a Roact tree that has already been unmounted")
            end

            v55.mounted = false

            if v55.rootNode ~= nil then
                unmountVirtualNode(v55.rootNode)
            end
        end,
        updateVirtualTree = function(p40, p41) -- updateVirtualTree | line: 473
            -- upvalues: updateVirtualNode (ref), Type (copy), v1 (copy), InternalData (copy)
            local v57 = p40[InternalData]

            if v1.typeChecks then
                assert(Type.of(p40) == Type.VirtualTree, "Expected arg #1 to be a Roact handle")
                assert(Type.of(p41) == Type.Element, "Expected arg #2 to be a Roact Element")
            end

            v57.rootNode = updateVirtualNode(v57.rootNode, p41)

            return p40
        end,
        createVirtualNode = createVirtualNode,
        mountVirtualNode = mountVirtualNode,
        unmountVirtualNode = unmountVirtualNode,
        updateVirtualNode = updateVirtualNode,
        updateVirtualNodeWithChildren = updateVirtualNodeWithChildren,
        updateVirtualNodeWithRenderResult = updateVirtualNodeWithRenderResult
    }

    return t1
end

return createReconciler
