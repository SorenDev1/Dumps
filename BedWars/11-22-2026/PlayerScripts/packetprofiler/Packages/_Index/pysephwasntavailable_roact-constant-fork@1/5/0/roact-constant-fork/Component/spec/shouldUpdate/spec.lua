-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.Parent.assertDeepEqual)
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local createSpy = require(script.Parent.Parent.createSpy)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Type = require(script.Parent.Parent.Type)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should be invoked when props update", function() -- line: 13
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local props, state
        local v2 = createSpy(function(p1) -- line: 18
            -- upvalues: props (ref), state (ref)
            props = p1.props
            state = p1.state

            return true
        end)

        MyComponent.shouldUpdate = v2.value

        function MyComponent.render(_) -- line: 27
            return nil
        end

        local t1 = {
            a = 5
        }
        local v3 = createElement(MyComponent, t1)
        local Test = v1.mountVirtualNode(v3, nil, "Test")

        expect(v2.callCount).to.equal(0)

        local t2 = {
            a = 6,
            b = 2
        }
        local v4 = createElement(MyComponent, t2)

        v1.updateVirtualNode(Test, v4)
        expect(v2.callCount).to.equal(1)

        local newState = v2:captureValues("self", "newProps", "newState")

        expect(Type.of(newState.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(newState.newProps, t2)
        assertDeepEqual(props, t1)
        expect(newState.newState).to.equal(state)
        assertDeepEqual(state, {})
    end)
    it("should be invoked when state is updated", function() -- line: 63
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local t3 = {
            a = 1
        }
        local v5, state

        function MyComponent.init(p3) -- line: 72
            -- upvalues: t3 (copy), v5 (ref), state (ref)
            v5 = function(...) -- line: 73
                -- upvalues: p3 (copy)
                return p3:setState(...)
            end

            p3:setState(t3)
            state = p3.state
        end

        local props, state2
        local v6 = createSpy(function(p4) -- line: 84
            -- upvalues: props (ref), state2 (ref)
            props = p4.props
            state2 = p4.state

            return true
        end)

        MyComponent.shouldUpdate = v6.value

        function MyComponent.render(_) -- line: 93
            return nil
        end

        local v7 = createElement(MyComponent)

        v1.mountVirtualNode(v7, nil, "Test")
        expect(v6.callCount).to.equal(0)

        local t4 = {
            a = 2,
            b = 3
        }

        v5(t4)
        expect(v6.callCount).to.equal(1)

        local newState = v6:captureValues("self", "newProps", "newState")

        expect(Type.of(newState.self)).to.equal(Type.StatefulComponentInstance)
        expect(newState.newProps).to.equal(props)
        assertDeepEqual(props, {})
        assertDeepEqual(state2, t3)
        expect(state2).to.equal(state)
        assertDeepEqual(newState.newState, t4)
    end)
    it("should not abort an update when returning true", function() -- line: 126
        -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")

        function MyComponent.shouldUpdate(_) -- line: 129
            return true
        end

        local v8 = createSpy()

        MyComponent.render = v8.value

        local v9 = createElement(MyComponent)
        local Test = v1.mountVirtualNode(v9, nil, "Test")

        expect(v8.callCount).to.equal(1)

        local v10 = createElement(MyComponent)

        v1.updateVirtualNode(Test, v10)
        expect(v8.callCount).to.equal(2)
    end)
    it("should abort an update when retuning false", function() -- line: 151
        -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")

        function MyComponent.shouldUpdate(_) -- line: 154
            return false
        end

        local v11 = createSpy()

        MyComponent.render = v11.value

        local v12 = createElement(MyComponent)
        local Test = v1.mountVirtualNode(v12, nil, "Test")

        expect(v11.callCount).to.equal(1)

        local v13 = createElement(MyComponent)

        v1.updateVirtualNode(Test, v13)
        expect(v11.callCount).to.equal(1)
    end)
end
