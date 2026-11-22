-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.Parent.assertDeepEqual)
    local createSpy = require(script.Parent.Parent.createSpy)
    local createElement = require(script.Parent.Parent.createElement)
    local createFragment = require(script.Parent.Parent.createFragment)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should be invoked on initial mount", function() -- line: 13
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v2 = createSpy()
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.getDerivedStateFromProps = v2.value

        function WithDerivedState.render(_) -- line: 19
            return nil
        end

        local v3 = createElement(WithDerivedState, {
            someProp = 1
        })

        v1.mountVirtualNode(v3, nil, "WithDerivedState")
        expect(v2.callCount).to.equal(1)

        local state = v2:captureValues("props", "state")

        assertDeepEqual(state.props, {
            someProp = 1
        })
        assertDeepEqual(state.state, {})
    end)
    it("should be invoked when updated via props", function() -- line: 39
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v4 = createSpy()
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.getDerivedStateFromProps = v4.value

        function WithDerivedState.render(_) -- line: 45
            return nil
        end

        local WithDerivedState2 = v1.mountVirtualNode(createElement(WithDerivedState, {
            someProp = 1
        }), nil, "WithDerivedState")

        v1.updateVirtualNode(WithDerivedState2, createElement(WithDerivedState, {
            someProp = 2
        }))
        expect(v4.callCount).to.equal(2)

        local state = v4:captureValues("props", "state")

        assertDeepEqual(state.props, {
            someProp = 2
        })
        assertDeepEqual(state.state, {})
    end)
    it("should be invoked when updated via state", function() -- line: 75
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v5 = createSpy()
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.getDerivedStateFromProps = v5.value

        function WithDerivedState.init(p3) -- line: 81
            p3:setState({
                someState = 1
            })
        end

        function WithDerivedState.render(_) -- line: 87
            return nil
        end

        local v6 = createElement(WithDerivedState)
        local WithDerivedState2 = v1.mountVirtualNode(v6, nil, "WithDerivedState")

        v1.updateVirtualNode(WithDerivedState2, v6, {
            someState = 2
        })
        expect(v5.callCount).to.equal(4)

        local state = v5:captureValues("props", "state")

        assertDeepEqual(state.props, {})
        assertDeepEqual(state.state, {
            someState = 2
        })
    end)
    it("should be invoked when updating via state in init (which skips reconciliation)", function() -- line: 114
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v7 = createSpy()
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.getDerivedStateFromProps = v7.value

        function WithDerivedState.init(p5) -- line: 120
            p5:setState({
                stateFromInit = 1
            })
        end

        function WithDerivedState.render(_) -- line: 126
            return nil
        end

        local v8 = createElement(WithDerivedState, {
            someProp = 1
        })

        v1.mountVirtualNode(v8, nil, "WithDerivedState")
        expect(v7.callCount).to.equal(3)

        local state = v7:captureValues("props", "state")

        assertDeepEqual(state.props, {
            someProp = 1
        })
        assertDeepEqual(state.state, {
            stateFromInit = 1
        })
    end)
    it("should receive defaultProps", function() -- line: 154
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v9 = createSpy()
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.defaultProps = {
            someDefaultProp = "foo"
        }
        WithDerivedState.getDerivedStateFromProps = v9.value

        function WithDerivedState.render(_) -- line: 164
            return nil
        end

        local v10 = createElement(WithDerivedState, {
            someProp = 1
        })
        local WithDerivedState2 = v1.mountVirtualNode(v10, nil, "WithDerivedState")

        expect(v9.callCount).to.equal(1)
        assertDeepEqual(v9:captureValues("props", "state").props, {
            someDefaultProp = "foo",
            someProp = 1
        })

        local v11 = createElement(WithDerivedState, {
            someProp = 2
        })

        v1.updateVirtualNode(WithDerivedState2, v11)
        expect(v9.callCount).to.equal(2)
        assertDeepEqual(v9:captureValues("props", "state").props, {
            someDefaultProp = "foo",
            someProp = 2
        })
    end)
    it("should derive state for all setState updates, even when deferred", function() -- line: 202
        -- upvalues: createSpy (copy), createElement (copy), createFragment (copy), Component (copy), v1 (copy)
        local Child = Component:extend("Child")
        local v12 = createSpy(function() -- line: 204
            return {}
        end)
        local v13 = createSpy()

        function Child.render(_) -- line: 209
            return nil
        end

        function Child.didMount(p9) -- line: 213
            p9.props.callback()
        end

        local Parent = Component:extend("Parent")

        Parent.getDerivedStateFromProps = v13.value

        function Parent.render(p10) -- line: 221
            -- upvalues: Child (copy), v12 (copy), createElement (copy), createFragment (copy)
            local function v14() -- line: 222
                -- upvalues: p10 (copy), v12 (copy)
                p10:setState(v12.value)
            end

            return createFragment({
                ChildA = createElement(Child, {
                    callback = v14
                }),
                ChildB = createElement(Child, {
                    callback = v14
                })
            })
        end

        local v15 = createElement(Parent)

        v1.mountVirtualNode(v15, nil, "Test")
        expect(v12.callCount).to.equal(2)
        expect(v13.callCount).to.equal(3)
    end)
    it("should have derived state after assigning to state in init", function() -- line: 248
        -- upvalues: assertDeepEqual (copy), createSpy (copy), createElement (copy), Component (copy), v1 (copy)
        local v16
        local v17 = createSpy(function() -- line: 250
            return {
                derived = true
            }
        end)
        local WithDerivedState = Component:extend("WithDerivedState")

        WithDerivedState.getDerivedStateFromProps = v17.value

        function WithDerivedState.init(p11) -- line: 259
            -- upvalues: v16 (ref)
            p11.state = {
                init = true
            }

            v16 = function() -- line: 264
                -- upvalues: p11 (copy)
                return p11.state
            end
        end

        function WithDerivedState.render(_) -- line: 269
            return nil
        end

        local v18 = createElement(WithDerivedState)

        v1.mountVirtualNode(v18, nil, "WithDerivedState")
        expect(v17.callCount).to.equal(2)
        assertDeepEqual(v16(), {
            init = true,
            derived = true
        })
    end)
end
