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

    it("should throw on mount if not overridden", function() -- line: 13
        -- upvalues: createElement (copy), Component (copy), v1 (copy)
        local v2 = createElement((Component:extend("MyComponent")))

        local function v3() -- line: 20
            -- upvalues: v2 (copy), v1 (copy)
            v1.mountVirtualNode(v2, nil, "Test")
        end

        local ok, result = pcall(v3)

        expect(ok).to.equal(false)
        expect(result:match("MyComponent")).to.be.ok()
        expect(result:match("render")).to.be.ok()
    end)
    it("should be invoked when a component is mounted", function() -- line: 29
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local Foo = Component:extend("Foo")
        local props, state
        local v4 = createSpy(function(p1) -- line: 34
            -- upvalues: props (ref), state (ref)
            props = p1.props
            state = p1.state
        end)

        Foo.render = v4.value

        local v5 = createElement(Foo)

        v1.mountVirtualNode(v5, nil, "Foo Test")
        expect(v4.callCount).to.equal(1)

        local self = v4:captureValues("self")

        expect(Type.of(self.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(props, {})
        assertDeepEqual(state, {})
    end)
    it("should be invoked when a component is updated via props", function() -- line: 55
        -- upvalues: assertDeepEqual (copy), createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local Foo = Component:extend("Foo")
        local props, state
        local v6 = createSpy(function(p2) -- line: 60
            -- upvalues: props (ref), state (ref)
            props = p2.props
            state = p2.state
        end)

        Foo.render = v6.value

        local t1 = {
            a = 2
        }
        local v7 = createElement(Foo, t1)
        local v8 = v1.mountVirtualNode(v7, nil, "Foo Test")

        expect(v6.callCount).to.equal(1)

        local self = v6:captureValues("self")
        local props2 = props
        local state2 = state

        expect(Type.of(self.self)).to.equal(Type.StatefulComponentInstance)
        assertDeepEqual(props2, t1)
        assertDeepEqual(state2, {})

        local t2 = {
            a = 3
        }
        local v9 = createElement(Foo, t2)

        v1.updateVirtualNode(v8, v9)
        expect(v6.callCount).to.equal(2)

        local self2 = v6:captureValues("self")
        local props3 = props
        local state3 = state

        expect(Type.of(self2.self)).to.equal(Type.StatefulComponentInstance)
        expect(props3).never.to.equal(props2)
        assertDeepEqual(props3, t2)
        expect(state3).to.equal(state2)
    end)
    it("should be invoked when a component is updated via state", function() -- line: 104
        -- upvalues: createElement (copy), createSpy (copy), Type (copy), Component (copy), v1 (copy)
        local Foo = Component:extend("Foo")
        local v10

        function Foo.init(p3) -- line: 108
            -- upvalues: v10 (ref)
            v10 = function(...) -- line: 109
                -- upvalues: p3 (copy)
                return p3:setState(...)
            end
        end

        local props, state
        local v11 = createSpy(function(p4) -- line: 116
            -- upvalues: props (ref), state (ref)
            props = p4.props
            state = p4.state
        end)

        Foo.render = v11.value

        local v12 = createElement(Foo)

        v1.mountVirtualNode(v12, nil, "Foo Test")
        expect(v11.callCount).to.equal(1)

        local self = v11:captureValues("self")
        local props2 = props
        local state2 = state

        expect(Type.of(self.self)).to.equal(Type.StatefulComponentInstance)
        v10({})
        expect(v11.callCount).to.equal(2)

        local self2 = v11:captureValues("self")

        expect(Type.of(self2.self)).to.equal(Type.StatefulComponentInstance)
        expect(props).to.equal(props2)
        expect(state).never.to.equal(state2)
    end)
    itSKIP("Test defaultProps on initial render", function() -- line: 147
    end)
    itSKIP("Test defaultProps on prop update", function() -- line: 148
    end)
    itSKIP("Test defaultProps on state update", function() -- line: 149
    end)
end
