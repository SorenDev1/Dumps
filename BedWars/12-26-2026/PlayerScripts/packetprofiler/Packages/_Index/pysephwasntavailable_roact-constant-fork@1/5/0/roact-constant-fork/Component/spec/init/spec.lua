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

    it("should be invoked with props when mounted", function() -- line: 13
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local MyComponent = Component:extend("MyComponent")
        local v2 = createSpy()

        MyComponent.init = v2.value

        function MyComponent.render(_) -- line: 20
            return nil
        end

        local t1 = {
            a = 5
        }
        local v3 = createElement(MyComponent, t1)

        v1.mountVirtualNode(v3, nil, "Some Component Key")
        expect(v2.callCount).to.equal(1)

        local props = v2:captureValues("self", "props")

        expect(Type.of(props.self)).to.equal(Type.StatefulComponentInstance)
        expect((typeof(props.props))).to.equal("table")
        assertDeepEqual(props.props, t1)
    end)
end
