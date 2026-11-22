-- https://lua.expert

return function() -- line: 1
    local assign = require(script.Parent.assign)
    local createElement = require(script.Parent.createElement)
    local createFragment = require(script.Parent.createFragment)
    local createSpy = require(script.Parent.createSpy)
    local NoopRenderer = require(script.Parent.NoopRenderer)
    local Type = require(script.Parent.Type)
    local ElementKind = require(script.Parent.ElementKind)
    local createReconciler = require(script.Parent.createReconciler)
    local v1 = createReconciler(NoopRenderer)

    describe("tree operations", function() -- line: 14
        -- upvalues: createElement (copy), v1 (copy)
        it("should mount and unmount", function() -- line: 15
            -- upvalues: createElement (copy), v1 (copy)
            local v2 = v1.mountVirtualTree(createElement("StringValue"))

            expect(v2).to.be.ok()
            v1.unmountVirtualTree(v2)
        end)
        it("should mount, update, and unmount", function() -- line: 23
            -- upvalues: createElement (copy), v1 (copy)
            local v3 = v1.mountVirtualTree(createElement("StringValue"))

            expect(v3).to.be.ok()
            v1.updateVirtualTree(v3, createElement("StringValue"))
            v1.unmountVirtualTree(v3)
        end)
    end)
    describe("booleans", function() -- line: 34
        -- upvalues: createElement (copy), v1 (copy)
        it("should mount booleans as nil", function() -- line: 35
            -- upvalues: v1 (copy)
            local test = v1.mountVirtualNode(false, nil, "test")

            expect(test).to.equal(nil)
        end)
        it("should unmount nodes if they are updated to a boolean value", function() -- line: 40
            -- upvalues: createElement (copy), v1 (copy)
            local test = v1.mountVirtualNode(createElement("StringValue"), nil, "test")

            expect(test).to.be.ok()

            local v4 = v1.updateVirtualNode(test, true)

            expect(v4).to.equal(nil)
        end)
    end)
    describe("invalid elements", function() -- line: 51
        -- upvalues: createElement (copy), v1 (copy)
        it("should throw errors when attempting to mount invalid elements", function() -- line: 52
            -- upvalues: createElement (copy), v1 (copy)
            local function v5() -- line: 54
                return "Hello"
            end

            local function v6() -- line: 57
                return 1
            end

            local function v7() -- line: 60
                return function() -- line: 61
                end
            end

            local function v8() -- line: 63
                return {}
            end

            expect(function() -- line: 70
                -- upvalues: v5 (copy), createElement (copy), v1 (copy)
                v1.mountVirtualNode(createElement(v5), nil, "Some Key")
            end).to.throw()
            expect(function() -- line: 74
                -- upvalues: v6 (copy), createElement (copy), v1 (copy)
                v1.mountVirtualNode(createElement(v6), nil, "Some Key")
            end).to.throw()
            expect(function() -- line: 78
                -- upvalues: v7 (copy), createElement (copy), v1 (copy)
                v1.mountVirtualNode(createElement(v7), nil, "Some Key")
            end).to.throw()
            expect(function() -- line: 82
                -- upvalues: v8 (copy), createElement (copy), v1 (copy)
                v1.mountVirtualNode(createElement(v8), nil, "Some Key")
            end).to.throw()
        end)
    end)
    describe("Host components", function() -- line: 88
        -- upvalues: assign (copy), createElement (copy), createSpy (copy), NoopRenderer (copy), Type (copy), createReconciler (copy)
        it("should invoke the renderer to mount host nodes", function() -- line: 89
            -- upvalues: assign (copy), createElement (copy), createSpy (copy), NoopRenderer (copy), Type (copy), createReconciler (copy)
            local v9 = createSpy(NoopRenderer.mountHostNode)
            local v11 = createReconciler((assign({}, NoopRenderer, {
                mountHostNode = v9.value
            })))
            local StringValue = createElement("StringValue")
            local v12 = v11.mountVirtualNode(StringValue, nil, "Some Key")

            expect(Type.of(v12)).to.equal(Type.VirtualNode)
            expect(v9.callCount).to.equal(1)

            local node = v9:captureValues("reconciler", "node")

            expect(node.reconciler).to.equal(v11)
            expect(node.node).to.equal(v12)
        end)
        it("should invoke the renderer to update host nodes", function() -- line: 113
            -- upvalues: assign (copy), createElement (copy), createSpy (copy), NoopRenderer (copy), Type (copy), createReconciler (copy)
            local v13 = createSpy(NoopRenderer.updateHostNode)
            local v15 = createReconciler((assign({}, NoopRenderer, {
                mountHostNode = NoopRenderer.mountHostNode,
                updateHostNode = v13.value
            })))
            local StringValue = createElement("StringValue")
            local Key = v15.mountVirtualNode(StringValue, nil, "Key")

            expect(Type.of(Key)).to.equal(Type.VirtualNode)

            local StringValue2 = createElement("StringValue")
            local v16 = v15.updateVirtualNode(Key, StringValue2)

            expect(v16).to.equal(Key)
            expect(v13.callCount).to.equal(1)

            local newElement = v13:captureValues("reconciler", "node", "newElement")

            expect(newElement.reconciler).to.equal(v15)
            expect(newElement.node).to.equal(Key)
            expect(newElement.newElement).to.equal(StringValue2)
        end)
        it("should invoke the renderer to unmount host nodes", function() -- line: 144
            -- upvalues: assign (copy), createElement (copy), createSpy (copy), NoopRenderer (copy), Type (copy), createReconciler (copy)
            local v17 = createSpy(NoopRenderer.unmountHostNode)
            local v19 = createReconciler((assign({}, NoopRenderer, {
                mountHostNode = NoopRenderer.mountHostNode,
                unmountHostNode = v17.value
            })))
            local StringValue = createElement("StringValue")
            local Key = v19.mountVirtualNode(StringValue, nil, "Key")

            expect(Type.of(Key)).to.equal(Type.VirtualNode)
            v19.unmountVirtualNode(Key)
            expect(v17.callCount).to.equal(1)

            local node = v17:captureValues("reconciler", "node")

            expect(node.reconciler).to.equal(v19)
            expect(node.node).to.equal(Key)
        end)
    end)
    describe("Function components", function() -- line: 172
        -- upvalues: createElement (copy), createFragment (copy), createSpy (copy), Type (copy), v1 (copy)
        it("should mount and unmount function components", function() -- line: 173
            -- upvalues: createElement (copy), createSpy (copy), Type (copy), v1 (copy)
            local v20 = createSpy(function(_) -- line: 174
                return nil
            end)
            local v21 = createElement(v20.value, {
                someValue = 5
            })
            local v22 = v1.mountVirtualNode(v21, nil, "A Key")

            expect(Type.of(v22)).to.equal(Type.VirtualNode)
            expect(v20.callCount).to.equal(1)

            local props = v20:captureValues("props")

            expect(props.props).to.be.a("table")
            expect(props.props.someValue).to.equal(5)
            v1.unmountVirtualNode(v22)
            expect(v20.callCount).to.equal(1)
        end)
        it("should mount single children of function components", function() -- line: 199
            -- upvalues: createElement (copy), createSpy (copy), Type (copy), v1 (copy)
            local v23 = createSpy(function(_) -- line: 200
                return nil
            end)
            local v24 = createSpy(function(p3) -- line: 204
                -- upvalues: v23 (copy), createElement (copy)
                return createElement(v23.value, {
                    value = p3.value + 1
                })
            end)
            local v25 = createElement(v24.value, {
                value = 13
            })
            local v26 = v1.mountVirtualNode(v25, nil, "A Key")

            expect(Type.of(v26)).to.equal(Type.VirtualNode)
            expect(v24.callCount).to.equal(1)
            expect(v23.callCount).to.equal(1)

            local props = v24:captureValues("props")
            local props2 = v23:captureValues("props")

            expect(props.props).to.be.a("table")
            expect(props.props.value).to.equal(13)
            expect(props2.props).to.be.a("table")
            expect(props2.props.value).to.equal(14)
            v1.unmountVirtualNode(v26)
            expect(v24.callCount).to.equal(1)
            expect(v23.callCount).to.equal(1)
        end)
        it("should mount fragments returned by function components", function() -- line: 237
            -- upvalues: createElement (copy), createFragment (copy), createSpy (copy), Type (copy), v1 (copy)
            local v27 = createSpy(function(_) -- line: 238
                return nil
            end)
            local v28 = createSpy(function(_) -- line: 242
                return nil
            end)
            local v29 = createSpy(function(p6) -- line: 246
                -- upvalues: v27 (copy), v28 (copy), createElement (copy), createFragment (copy)
                return createFragment({
                    A = createElement(v27.value, {
                        value = p6.value + 1
                    }),
                    B = createElement(v28.value, {
                        value = p6.value + 5
                    })
                })
            end)
            local v30 = createElement(v29.value, {
                value = 17
            })
            local v31 = v1.mountVirtualNode(v30, nil, "A Key")

            expect(Type.of(v31)).to.equal(Type.VirtualNode)
            expect(v29.callCount).to.equal(1)
            expect(v27.callCount).to.equal(1)
            expect(v28.callCount).to.equal(1)

            local props = v29:captureValues("props")
            local props2 = v27:captureValues("props")
            local props3 = v28:captureValues("props")

            expect(props.props).to.be.a("table")
            expect(props.props.value).to.equal(17)
            expect(props2.props).to.be.a("table")
            expect(props2.props.value).to.equal(18)
            expect(props3.props).to.be.a("table")
            expect(props3.props.value).to.equal(22)
            v1.unmountVirtualNode(v31)
            expect(v29.callCount).to.equal(1)
            expect(v27.callCount).to.equal(1)
            expect(v28.callCount).to.equal(1)
        end)
    end)
    describe("Fragments", function() -- line: 291
        -- upvalues: createElement (copy), createFragment (copy), createSpy (copy), ElementKind (copy), v1 (copy)
        it("should mount fragments", function() -- line: 292
            -- upvalues: createFragment (copy), ElementKind (copy), v1 (copy)
            local v32 = createFragment({})
            local test = v1.mountVirtualNode(v32, nil, "test")

            expect(test).to.be.ok()
            expect(ElementKind.of(test.currentElement)).to.equal(ElementKind.Fragment)
        end)
        it("should mount an empty fragment", function() -- line: 300
            -- upvalues: createFragment (copy), v1 (copy)
            local v33 = createFragment({})
            local test = v1.mountVirtualNode(v33, nil, "test")

            expect(test).to.be.ok()

            local v34 = next(test.children)

            expect(v34).to.never.be.ok()
        end)
        it("should mount all fragment's children", function() -- line: 310
            -- upvalues: createElement (copy), createFragment (copy), createSpy (copy), v1 (copy)
            local v35 = createSpy(function(_) -- line: 311
                return nil
            end)
            local t1 = {}

            for i = 1, 5 do
                t1["key" .. tostring(i)] = createElement(v35.value, {})
            end

            local v36 = createFragment(t1)
            local test = v1.mountVirtualNode(v36, nil, "test")

            expect(test).to.be.ok()
            expect(v35.callCount).to.equal(5)
        end)
    end)
end
