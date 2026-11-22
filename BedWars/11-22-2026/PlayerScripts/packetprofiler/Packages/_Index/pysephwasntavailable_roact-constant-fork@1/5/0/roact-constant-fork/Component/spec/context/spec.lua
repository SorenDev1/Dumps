-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.Parent.assertDeepEqual)
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local oneChild = require(script.Parent.Parent.oneChild)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should be provided as an internal api on Component", function() -- line: 12
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Provider = Component:extend("Provider")

        function Provider.init(p1) -- line: 15
            p1:__addContext("foo", "bar")
        end

        function Provider.render(_) -- line: 19
        end

        local v2 = createElement(Provider)
        local Provider2 = v1.mountVirtualNode(v2, nil, "Provider")
        local t1 = {
            foo = "bar"
        }

        assertDeepEqual(Provider2.context, t1)
    end)
    it("should be inherited from parent stateful nodes", function() -- line: 33
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local t2

        function Consumer.init(p3) -- line: 37
            -- upvalues: t2 (ref)
            t2 = {
                hello = p3:__getContext("hello"),
                value = p3:__getContext("value")
            }
        end

        function Consumer.render(_) -- line: 44
        end

        local Parent = Component:extend("Parent")

        function Parent.render(_) -- line: 48
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v3 = createElement(Parent)
        local t3 = {
            hello = "world",
            value = 6
        }
        local v4 = v1.mountVirtualNode(v3, nil, "Parent", t3)

        expect(t2).never.to.equal(t3)
        expect(t2).never.to.equal(v4.context)
        assertDeepEqual(v4.context, t3)
        assertDeepEqual(t2, t3)
    end)
    it("should be inherited from parent function nodes", function() -- line: 67
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local t4

        function Consumer.init(p6) -- line: 71
            -- upvalues: t4 (ref)
            t4 = {
                hello = p6:__getContext("hello"),
                value = p6:__getContext("value")
            }
        end

        function Consumer.render(_) -- line: 78
        end

        local function Parent() -- line: 80
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v5 = createElement(Parent)
        local t5 = {
            hello = "world",
            value = 6
        }
        local v6 = v1.mountVirtualNode(v5, nil, "Parent", t5)

        expect(t4).never.to.equal(t5)
        expect(t4).never.to.equal(v6.context)
        assertDeepEqual(v6.context, t5)
        assertDeepEqual(t4, t5)
    end)
    it("should not copy the context table if it doesn't need to", function() -- line: 99
        -- upvalues: assertDeepEqual (copy), createElement (copy), oneChild (copy), Component (copy), v1 (copy)
        local Parent = Component:extend("Parent")

        function Parent.init(p8) -- line: 102
            p8:__addContext("parent", "I'm here!")
        end

        function Parent.render(_) -- line: 106
            -- upvalues: createElement (copy)
            return createElement(function() -- line: 108
            end)
        end

        local v7 = createElement(Parent)
        local Parent2 = v1.mountVirtualNode(v7, nil, "Parent")
        local t6 = {
            parent = "I'm here!"
        }

        assertDeepEqual(Parent2.context, t6)

        local v8 = oneChild(Parent2.children)

        expect(Parent2.context).to.equal(v8.context)
    end)
    it("should not allow context to move up the tree", function() -- line: 128
        -- upvalues: assertDeepEqual (copy), createElement (copy), oneChild (copy), Component (copy), v1 (copy)
        local ChildProvider = Component:extend("ChildProvider")

        function ChildProvider.init(p10) -- line: 131
            p10:__addContext("child", "I'm here too!")
        end

        function ChildProvider.render(_) -- line: 135
        end

        local ParentProvider = Component:extend("ParentProvider")

        function ParentProvider.init(p12) -- line: 139
            p12:__addContext("parent", "I'm here!")
        end

        function ParentProvider.render(_) -- line: 143
            -- upvalues: ChildProvider (copy), createElement (copy)
            return createElement(ChildProvider)
        end

        local v9 = createElement(ParentProvider)
        local Parent = v1.mountVirtualNode(v9, nil, "Parent")
        local v10 = oneChild(Parent.children)
        local t7 = {
            parent = "I'm here!"
        }
        local t8 = {
            parent = "I'm here!",
            child = "I'm here too!"
        }

        assertDeepEqual(Parent.context, t7)
        assertDeepEqual(v10.context, t8)
    end)
    it("should contain values put into the tree by parent nodes", function() -- line: 168
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local t9

        function Consumer.init(p14) -- line: 172
            -- upvalues: t9 (ref)
            t9 = {
                dont = p14:__getContext("dont"),
                frob = p14:__getContext("frob")
            }
        end

        function Consumer.render(_) -- line: 179
        end

        local Provider = Component:extend("Provider")

        function Provider.init(p16) -- line: 183
            p16:__addContext("frob", "ulator")
        end

        function Provider.render(_) -- line: 187
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v11 = createElement(Provider)
        local t10 = {
            dont = "try it"
        }
        local v12 = v1.mountVirtualNode(v11, nil, "Consumer", t10)
        local t11 = {
            dont = "try it"
        }
        local t12 = {
            dont = "try it",
            frob = "ulator"
        }

        expect(v12.context).never.to.equal(t10)
        expect(t9).never.to.equal(t10)
        expect(t9).never.to.equal(v12.context)
        assertDeepEqual(t10, t11)
        assertDeepEqual(v12.context, t12)
        assertDeepEqual(t9, t12)
    end)
    it("should transfer context to children that are replaced", function() -- line: 218
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local ConsumerA = Component:extend("ConsumerA")

        local function captureAllContext(p18) -- line: 221
            return {
                A = p18:__getContext("A"),
                B = p18:__getContext("B"),
                frob = p18:__getContext("frob")
            }
        end

        local v13

        function ConsumerA.init(p19) -- line: 230
            -- upvalues: captureAllContext (copy), v13 (ref)
            p19:__addContext("A", "hello")
            v13 = captureAllContext(p19)
        end

        function ConsumerA.render(_) -- line: 236
        end

        local ConsumerB = Component:extend("ConsumerB")
        local v14

        function ConsumerB.init(p21) -- line: 241
            -- upvalues: captureAllContext (copy), v14 (ref)
            p21:__addContext("B", "hello")
            v14 = captureAllContext(p21)
        end

        function ConsumerB.render(_) -- line: 247
        end

        local Provider = Component:extend("Provider")

        function Provider.init(p23) -- line: 251
            p23:__addContext("frob", "ulator")
        end

        function Provider.render(p24) -- line: 255
            -- upvalues: ConsumerA (copy), ConsumerB (copy), createElement (copy)
            if p24.props.useConsumerB then
                return createElement(ConsumerB)
            end

            return createElement(ConsumerA)
        end

        local v15 = createElement(Provider)
        local Consumer = v1.mountVirtualNode(v15, nil, "Consumer")

        assertDeepEqual(v13, {
            frob = "ulator",
            A = "hello"
        })

        local t13 = {
            frob = "ulator",
            B = "hello"
        }
        local v16 = createElement(Provider, {
            useConsumerB = true
        })

        v1.updateVirtualNode(Consumer, v16)
        assertDeepEqual(v14, t13)
    end)
end
