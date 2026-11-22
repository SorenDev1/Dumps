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

    it("should be invoked when updated via updateVirtualNode", function() -- line: 13
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local v2 = createSpy()

        MyComponent.willUpdate = v2.value

        function MyComponent.render(_) -- line: 20
            return nil
        end

        local v3 = createElement(MyComponent, {
            a = 5
        })
        local Test = v1.mountVirtualNode(v3, nil, "Test")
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
        assertDeepEqual(newState.newState, {})
    end)
    it("it should be invoked when updated via setState", function() -- line: 49
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local v5
        local v6 = createSpy()

        MyComponent.willUpdate = v6.value

        function MyComponent.init(p2) -- line: 57
            -- upvalues: v5 (ref)
            v5 = function(p3) -- line: 58
                -- upvalues: p2 (copy)
                p2:setState(p3)
            end

            p2:setState({
                foo = 1
            })
        end

        function MyComponent.render(_) -- line: 67
            return nil
        end

        local v7 = createElement(MyComponent)

        v1.mountVirtualNode(v7, nil, "Test")
        expect(v6.callCount).to.equal(0)
        v5({
            foo = 2
        })
        expect(v6.callCount).to.equal(1)

        local newState = v6:captureValues("self", "newProps", "newState")

        expect(Type.of(newState.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(newState.newProps, {})
        assertDeepEqual(newState.newState, {
            foo = 2
        })
    end)
end
