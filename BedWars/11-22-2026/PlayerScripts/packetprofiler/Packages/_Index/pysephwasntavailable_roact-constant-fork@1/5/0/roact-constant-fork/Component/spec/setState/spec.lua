-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local createSpy = require(script.Parent.Parent.createSpy)
    local None = require(script.Parent.Parent.None)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    describe("setState", function() -- line: 12
        -- upvalues: createElement (copy), None (copy), Component (copy), v1 (copy)
        it("should not trigger an extra update when called in init", function() -- line: 13
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local n1 = 0
            local n2 = 0
            local state
            local InitComponent = Component:extend("InitComponent")

            function InitComponent.init(p1) -- line: 20
                p1:setState({
                    a = 1
                })
            end

            function InitComponent.willUpdate(_) -- line: 26
                -- upvalues: n2 (ref)
                n2 += 1
            end

            function InitComponent.render(p3) -- line: 30
                -- upvalues: n1 (ref), state (ref)
                n1 += 1
                state = p3.state

                return nil
            end

            local v2 = createElement(InitComponent)

            v1.mountVirtualTree(v2)
            expect(n1).to.equal(1)
            expect(n2).to.equal(0)
            expect(state.a).to.equal(1)
        end)
        it("should throw when called in render", function() -- line: 45
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")

            function TestComponent.render(p4) -- line: 48
                p4:setState({
                    a = 1
                })
            end

            local v3 = createElement(TestComponent)
            local mountVirtualTree = v1.mountVirtualTree
            local ok, result = pcall(mountVirtualTree, v3)

            expect(ok).to.equal(false)
            expect(result:match("render")).to.be.ok()
            expect(result:match("TestComponent")).to.be.ok()
        end)
        it("should throw when called in shouldUpdate", function() -- line: 63
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")

            function TestComponent.render(_) -- line: 66
                return nil
            end

            function TestComponent.shouldUpdate(p6) -- line: 70
                p6:setState({
                    a = 1
                })
            end

            local v4 = createElement(TestComponent)
            local v5 = createElement(TestComponent)
            local v6 = v1.mountVirtualTree(v4)
            local updateVirtualTree = v1.updateVirtualTree
            local ok, result = pcall(updateVirtualTree, v6, v5)

            expect(ok).to.equal(false)
            expect(result:match("shouldUpdate")).to.be.ok()
            expect(result:match("TestComponent")).to.be.ok()
        end)
        it("should throw when called in willUpdate", function() -- line: 88
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")

            function TestComponent.render(_) -- line: 91
                return nil
            end

            function TestComponent.willUpdate(p8) -- line: 95
                p8:setState({
                    a = 1
                })
            end

            local v7 = createElement(TestComponent)
            local v8 = createElement(TestComponent)
            local v9 = v1.mountVirtualTree(v7)
            local updateVirtualTree = v1.updateVirtualTree
            local ok, result = pcall(updateVirtualTree, v9, v8)

            expect(ok).to.equal(false)
            expect(result:match("willUpdate")).to.be.ok()
            expect(result:match("TestComponent")).to.be.ok()
        end)
        it("should not throw when called in willUnmount", function() -- line: 112
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")

            function TestComponent.render(_) -- line: 115
                return nil
            end

            function TestComponent.willUnmount(p10) -- line: 119
                p10:setState({
                    a = 1
                })
            end

            local v10 = createElement(TestComponent)
            local v11 = v1.mountVirtualTree(v10)
            local unmountVirtualTree = v1.unmountVirtualTree
            local v12 = pcall(unmountVirtualTree, v11)

            expect(v12).to.equal(true)
        end)
        it("should remove values from state when the value is None", function() -- line: 133
            -- upvalues: createElement (copy), None (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")
            local v13, v14

            function TestComponent.init(p11) -- line: 137
                -- upvalues: v13 (ref), v14 (ref)
                v13 = function(p12) -- line: 138
                    -- upvalues: p11 (copy)
                    p11:setState(p12)
                end

                v14 = function() -- line: 142
                    -- upvalues: p11 (copy)
                    return p11.state
                end

                p11:setState({
                    value = 0
                })
            end

            function TestComponent.render(_) -- line: 151
                return nil
            end

            local v15 = createElement(TestComponent)
            local Test = v1.mountVirtualNode(v15, nil, "Test")

            expect(v14().value).to.equal(0)
            v13({
                value = None
            })
            expect(v14().value).to.equal(nil)
            v1.unmountVirtualNode(Test)
        end)
        it("should invoke functions to compute a partial state", function() -- line: 169
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")
            local v16, v17, v18

            function TestComponent.init(p14) -- line: 173
                -- upvalues: v16 (ref), v17 (ref), v18 (ref)
                v16 = function(p15) -- line: 174
                    -- upvalues: p14 (copy)
                    p14:setState(p15)
                end

                v17 = function() -- line: 178
                    -- upvalues: p14 (copy)
                    return p14.state
                end

                v18 = function() -- line: 182
                    -- upvalues: p14 (copy)
                    return p14.props
                end

                p14:setState({
                    value = 0
                })
            end

            function TestComponent.render(_) -- line: 191
                return nil
            end

            local v19 = createElement(TestComponent)
            local Test = v1.mountVirtualNode(v19, nil, "Test")

            expect(v17().value).to.equal(0)
            v16(function(p17, p18) -- line: 200
                -- upvalues: v17 (ref), v18 (ref)
                expect(p17).to.equal(v17())
                expect(p18).to.equal(v18())

                return {
                    value = p17.value + 1
                }
            end)
            expect(v17().value).to.equal(1)
            v1.unmountVirtualNode(Test)
        end)
        it("should cancel rendering if the function returns nil", function() -- line: 214
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local TestComponent = Component:extend("TestComponent")
            local v20
            local n3 = 0

            function TestComponent.init(p19) -- line: 219
                -- upvalues: v20 (ref)
                v20 = function(p20) -- line: 220
                    -- upvalues: p19 (copy)
                    p19:setState(p20)
                end

                p19:setState({
                    value = 0
                })
            end

            function TestComponent.render(_) -- line: 229
                -- upvalues: n3 (ref)
                n3 += 1

                return nil
            end

            local v21 = createElement(TestComponent)
            local Test = v1.mountVirtualNode(v21, nil, "Test")

            expect(n3).to.equal(1)

            local v22 = v20

            v22(function(_, _) -- line: 238
                return nil
            end)
            expect(n3).to.equal(1)
            v1.unmountVirtualNode(Test)
        end)
    end)
    describe("setState suspension", function() -- line: 248
        -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
        it("should defer setState triggered while reconciling", function() -- line: 249
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local Child = Component:extend("Child")
            local v23

            function Child.render(_) -- line: 253
                return nil
            end

            function Child.didMount(p25) -- line: 257
                p25.props.callback()
            end

            local Parent = Component:extend("Parent")

            function Parent.init(p26) -- line: 263
                -- upvalues: v23 (ref)
                v23 = function() -- line: 264
                    -- upvalues: p26 (copy)
                    return p26.state
                end
            end

            function Parent.render(p27) -- line: 269
                -- upvalues: Child (copy), createElement (copy)
                return createElement(Child, {
                    callback = function() -- callback | line: 271
                        -- upvalues: p27 (copy)
                        p27:setState({
                            foo = "bar"
                        })
                    end
                })
            end

            local v24 = createElement(Parent)
            local Test = v1.mountVirtualNode(v24, nil, "Test")

            expect(Test).to.be.ok()
            expect(v23().foo).to.equal("bar")
        end)
        it("should defer setState triggered while reconciling during an update", function() -- line: 289
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local Child = Component:extend("Child")
            local v25

            function Child.render(_) -- line: 293
                return nil
            end

            function Child.didUpdate(p29) -- line: 297
                p29.props.callback()
            end

            local Parent = Component:extend("Parent")

            function Parent.init(p30) -- line: 303
                -- upvalues: v25 (ref)
                v25 = function() -- line: 304
                    -- upvalues: p30 (copy)
                    return p30.state
                end
            end

            function Parent.render(p31) -- line: 309
                -- upvalues: Child (copy), createElement (copy)
                return createElement(Child, {
                    callback = function() -- callback | line: 311
                        -- upvalues: p31 (copy)
                        if not p31.state.foo then
                            p31:setState({
                                foo = "bar"
                            })
                        end
                    end
                })
            end

            local v26 = createElement(Parent)
            local Test = v1.mountVirtualNode(v26, nil, "Test")

            expect(Test).to.be.ok()
            expect(v25().foo).to.equal(nil)

            local v27 = v1.updateVirtualNode(Test, createElement(Parent))

            expect(v27).to.be.ok()
            expect(v25().foo).to.equal("bar")
            v1.unmountVirtualNode(v27)
        end)
        it("should combine pending state changes properly", function() -- line: 339
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local Child = Component:extend("Child")
            local v28

            function Child.render(_) -- line: 343
                return nil
            end

            function Child.didMount(p33) -- line: 347
                p33.props.callback("foo", 1)
                p33.props.callback("bar", 3)
            end

            local Parent = Component:extend("Parent")

            function Parent.init(p34) -- line: 354
                -- upvalues: v28 (ref)
                v28 = function() -- line: 355
                    -- upvalues: p34 (copy)
                    return p34.state
                end
            end

            function Parent.render(p35) -- line: 360
                -- upvalues: Child (copy), createElement (copy)
                return createElement(Child, {
                    callback = function(p36, p37) -- callback | line: 362
                        -- upvalues: p35 (copy)
                        p35:setState({
                            [p36] = p37
                        })
                    end
                })
            end

            local v29 = createElement(Parent)
            local Test = v1.mountVirtualNode(v29, nil, "Test")

            expect(Test).to.be.ok()
            expect(v28().foo).to.equal(1)
            expect(v28().bar).to.equal(3)
            v1.unmountVirtualNode(Test)
        end)
        it("should abort properly when functional setState returns nil while deferred", function() -- line: 383
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local Child = Component:extend("Child")

            function Child.render(_) -- line: 386
                return nil
            end

            function Child.didMount(p39) -- line: 390
                p39.props.callback()
            end

            local Parent = Component:extend("Parent")
            local v30 = createSpy(function(p40) -- line: 396
                -- upvalues: Child (copy), createElement (copy)
                return createElement(Child, {
                    callback = function() -- callback | line: 398
                        -- upvalues: p40 (copy)
                        p40:setState(function() -- line: 399
                            return nil
                        end)
                    end
                })
            end)

            Parent.render = v30.value

            local v31 = createElement(Parent)
            local Test = v1.mountVirtualNode(v31, nil, "Test")

            expect(Test).to.be.ok()
            expect(v30.callCount).to.equal(1)
            v1.unmountVirtualNode(Test)
        end)
        it("should still apply pending state if a subsequent state update was aborted", function() -- line: 421
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local Child = Component:extend("Child")
            local v32

            function Child.render(_) -- line: 425
                return nil
            end

            function Child.didMount(p42) -- line: 429
                p42.props.callback(function() -- line: 430
                    return {
                        foo = 1
                    }
                end)
                p42.props.callback(function() -- line: 435
                    return nil
                end)
            end

            local Parent = Component:extend("Parent")

            function Parent.init(p43) -- line: 442
                -- upvalues: v32 (ref)
                v32 = function() -- line: 443
                    -- upvalues: p43 (copy)
                    return p43.state
                end
            end

            function Parent.render(p44) -- line: 448
                -- upvalues: Child (copy), createElement (copy)
                return createElement(Child, {
                    callback = function(p45) -- callback | line: 450
                        -- upvalues: p44 (copy)
                        p44:setState(p45)
                    end
                })
            end

            local v33 = createElement(Parent)
            local Test = v1.mountVirtualNode(v33, nil, "Test")

            expect(Test).to.be.ok()
            expect(v32().foo).to.equal(1)
            v1.unmountVirtualNode(Test)
        end)
        it("should not re-process new state when pending state is present after update", function() -- line: 468
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local v34, v35
            local MyComponent = Component:extend("MyComponent")

            function MyComponent.init(p46) -- line: 474
                -- upvalues: v34 (ref), v35 (ref)
                p46:setState({
                    hasUpdatedOnce = false,
                    counter = 0
                })

                v34 = function(p47) -- line: 480
                    -- upvalues: p46 (copy)
                    p46:setState(p47)
                end

                v35 = function() -- line: 484
                    -- upvalues: p46 (copy)
                    return p46.state
                end
            end

            function MyComponent.render(_) -- line: 489
                return nil
            end

            function MyComponent.didUpdate(p49) -- line: 493
                if p49.state.hasUpdatedOnce == false then
                    p49:setState({
                        hasUpdatedOnce = true
                    })
                end
            end

            local v36 = createElement(MyComponent)

            v1.mountVirtualNode(v36, nil, "Test")
            expect(v35().hasUpdatedOnce).to.equal(false)
            expect(v35().counter).to.equal(0)

            local v37 = v34

            v37(function(p50) -- line: 510
                return {
                    counter = p50.counter + 1
                }
            end)
            expect(v35().hasUpdatedOnce).to.equal(true)
            expect(v35().counter).to.equal(1)
        end)
        it("should throw when an infinite update is triggered", function() -- line: 520
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local InfiniteUpdater = Component:extend("InfiniteUpdater")

            function InfiniteUpdater.render(_) -- line: 523
                return nil
            end

            function InfiniteUpdater.didMount(p52) -- line: 527
                p52:setState({})
            end

            function InfiniteUpdater.didUpdate(p53) -- line: 531
                p53:setState({})
            end

            local v38 = createElement(InfiniteUpdater)
            local mountVirtualNode = v1.mountVirtualNode
            local Test, Test2 = pcall(mountVirtualNode, v38, nil, "Test")

            expect(Test).to.equal(false)
            expect(Test2:find("InfiniteUpdater")).to.be.ok()
            expect(Test2:find("reached the setState update recursion limit")).to.be.ok()
        end)
        itSKIP("should process single updates with both new and pending state", function() -- line: 546
        end)
        it("should call trigger update after didMount when setting state in didMount", function() -- line: 553
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")

            function MyComponent.init(p54) -- line: 564
                p54:setState({
                    status = "initial mount"
                })
                p54.isMounted = false
            end

            function MyComponent.render(_) -- line: 572
                return nil
            end

            function MyComponent.didMount(p56) -- line: 576
                p56:setState({
                    status = "mounted"
                })
                p56.isMounted = true
            end

            function MyComponent.didUpdate(p57, _, p59) -- line: 584
                expect(p59.status).to.equal("initial mount")
                expect(p57.state.status).to.equal("mounted")
                expect(p57.isMounted).to.equal(true)
            end

            local v39 = createElement(MyComponent)
            local Test = v1.mountVirtualNode(v39, nil, "Test")

            expect(Test).to.be.ok()
        end)
    end)
end
