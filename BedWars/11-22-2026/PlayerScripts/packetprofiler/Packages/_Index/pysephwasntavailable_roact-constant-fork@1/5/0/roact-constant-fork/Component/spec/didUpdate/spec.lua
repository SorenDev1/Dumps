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

        MyComponent.didUpdate = v2.value

        function MyComponent.render(_) -- line: 19
            return nil
        end

        local t1 = {
            a = 5
        }
        local v3 = createElement(MyComponent, t1)
        local Test = v1.mountVirtualNode(v3, nil, "Test")

        expect(v2.callCount).to.equal(0)

        local v4 = createElement(MyComponent, {
            a = 6,
            b = 2
        })

        v1.updateVirtualNode(Test, v4)
        expect(v2.callCount).to.equal(1)

        local oldState = v2:captureValues("self", "oldProps", "oldState")

        expect(Type.of(oldState.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(oldState.oldProps, t1)
        assertDeepEqual(oldState.oldState, {})
    end)
    it("should be invoked when updated via setState", function() -- line: 50
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local v5 = createSpy()

        MyComponent.didUpdate = v5.value

        local t3 = {
            a = 4
        }
        local v6

        function MyComponent.init(p2) -- line: 61
            -- upvalues: t3 (copy), v6 (ref)
            v6 = function(...) -- line: 62
                -- upvalues: p2 (copy)
                return p2:setState(...)
            end

            p2:setState(t3)
        end

        function MyComponent.render(_) -- line: 69
        end

        local v7 = createElement(MyComponent)

        v1.mountVirtualNode(v7, nil, "Test")
        expect(v5.callCount).to.equal(0)
        v6({
            a = 5
        })
        expect(v5.callCount).to.equal(1)

        local oldState = v5:captureValues("self", "oldProps", "oldState")

        expect(Type.of(oldState.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(oldState.oldProps, {})
        assertDeepEqual(oldState.oldState, t3)
    end)
end
