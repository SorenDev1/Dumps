-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.Parent.assertDeepEqual)
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local None = require(script.Parent.Parent.None)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should fill in when mounting before init", function() -- line: 12
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local t1 = {
            a = 3,
            b = 2
        }
        local Foo = Component:extend("Foo")

        Foo.defaultProps = t1

        local props

        function Foo.init(p1) -- line: 23
            -- upvalues: props (ref)
            props = p1.props
        end

        function Foo.render(_) -- line: 27
        end

        local t2 = {
            b = 4,
            c = 6
        }
        local v2 = createElement(Foo, t2)

        v1.mountVirtualNode(v2, nil, "Some Foo")

        local t3 = {
            a = t1.a,
            b = t2.b,
            c = t2.c
        }

        assertDeepEqual(props, t3)
    end)
    it("should fill in when updating via props", function() -- line: 49
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local t4 = {
            a = 3,
            b = 2
        }
        local Foo = Component:extend("Foo")

        Foo.defaultProps = t4

        local props

        function Foo.render(p3) -- line: 60
            -- upvalues: props (ref)
            props = p3.props
        end

        local v3 = createElement(Foo, {
            b = 4,
            c = 6
        })
        local v4 = v1.mountVirtualNode(v3, nil, "Some Foo")
        local t6 = {
            c = 5
        }
        local v5 = createElement(Foo, t6)

        v1.updateVirtualNode(v4, v5)

        local t7 = {
            a = t4.a,
            b = t4.b,
            c = t6.c
        }

        assertDeepEqual(props, t7)
    end)
    it("should respect None to override a default prop with nil", function() -- line: 91
        -- upvalues: assertDeepEqual (copy), createElement (copy), None (copy), Component (copy), v1 (copy)
        local t8 = {
            a = 3,
            b = 2
        }
        local Foo = Component:extend("Foo")

        Foo.defaultProps = t8

        local props

        function Foo.render(p4) -- line: 102
            -- upvalues: props (ref)
            props = p4.props
        end

        local t9 = {
            c = 4,
            b = None
        }
        local v6 = createElement(Foo, t9)

        v1.mountVirtualNode(v6, nil, "Some Foo")

        local t10 = {
            b = nil,
            a = t8.a,
            c = t9.c
        }

        assertDeepEqual(props, t10)
    end)
end
