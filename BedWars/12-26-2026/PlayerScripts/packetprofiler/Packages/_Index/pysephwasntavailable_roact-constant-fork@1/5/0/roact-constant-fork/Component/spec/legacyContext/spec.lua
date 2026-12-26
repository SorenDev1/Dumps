-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.Parent.assertDeepEqual)
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should be provided as a mutable self._context in Component:init", function() -- line: 11
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Provider = Component:extend("Provider")

        function Provider.init(p1) -- line: 14
            p1._context.foo = "bar"
        end

        function Provider.render(_) -- line: 18
        end

        local v2 = createElement(Provider)
        local Provider2 = v1.mountVirtualNode(v2, nil, "Provider")
        local t1 = {
            foo = "bar"
        }

        assertDeepEqual(Provider2.legacyContext, t1)
    end)
    it("should be inherited from parent stateful nodes", function() -- line: 32
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local _context

        function Consumer.init(p3) -- line: 36
            -- upvalues: _context (ref)
            _context = p3._context
        end

        function Consumer.render(_) -- line: 40
        end

        local Parent = Component:extend("Parent")

        function Parent.render(_) -- line: 44
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v3 = createElement(Parent)
        local t2 = {
            hello = "world",
            value = 6
        }
        local v4 = v1.mountVirtualNode(v3, nil, "Parent", nil, t2)

        expect(_context).never.to.equal(t2)
        expect(_context).never.to.equal(v4.legacyContext)
        assertDeepEqual(v4.legacyContext, t2)
        assertDeepEqual(_context, t2)
    end)
    it("should be inherited from parent function nodes", function() -- line: 63
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local _context

        function Consumer.init(p6) -- line: 67
            -- upvalues: _context (ref)
            _context = p6._context
        end

        function Consumer.render(_) -- line: 71
        end

        local function Parent() -- line: 73
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v5 = createElement(Parent)
        local t3 = {
            hello = "world",
            value = 6
        }
        local v6 = v1.mountVirtualNode(v5, nil, "Parent", nil, t3)

        expect(_context).never.to.equal(t3)
        expect(_context).never.to.equal(v6.legacyContext)
        assertDeepEqual(v6.legacyContext, t3)
        assertDeepEqual(_context, t3)
    end)
    it("should contain values put into the tree by parent nodes", function() -- line: 92
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local Consumer = Component:extend("Consumer")
        local _context

        function Consumer.init(p8) -- line: 96
            -- upvalues: _context (ref)
            _context = p8._context
        end

        function Consumer.render(_) -- line: 100
        end

        local Provider = Component:extend("Provider")

        function Provider.init(p10) -- line: 104
            p10._context.frob = "ulator"
        end

        function Provider.render(_) -- line: 108
            -- upvalues: Consumer (copy), createElement (copy)
            return createElement(Consumer)
        end

        local v7 = createElement(Provider)
        local t4 = {
            dont = "try it"
        }
        local v8 = v1.mountVirtualNode(v7, nil, "Consumer", nil, t4)
        local t5 = {
            dont = "try it"
        }
        local t6 = {
            dont = "try it",
            frob = "ulator"
        }

        expect(v8.legacyContext).never.to.equal(t4)
        expect(_context).never.to.equal(t4)
        expect(_context).never.to.equal(v8.legacyContext)
        assertDeepEqual(t4, t5)
        assertDeepEqual(v8.legacyContext, t6)
        assertDeepEqual(_context, t6)
    end)
    it("should transfer context to children that are replaced", function() -- line: 139
        -- upvalues: assertDeepEqual (copy), createElement (copy), Component (copy), v1 (copy)
        local ConsumerA = Component:extend("ConsumerA")
        local _context

        function ConsumerA.init(p12) -- line: 143
            -- upvalues: _context (ref)
            p12._context.A = "hello"
            _context = p12._context
        end

        function ConsumerA.render(_) -- line: 149
        end

        local ConsumerB = Component:extend("ConsumerB")
        local _context2

        function ConsumerB.init(p14) -- line: 154
            -- upvalues: _context2 (ref)
            p14._context.B = "hello"
            _context2 = p14._context
        end

        function ConsumerB.render(_) -- line: 160
        end

        local Provider = Component:extend("Provider")

        function Provider.init(p16) -- line: 164
            p16._context.frob = "ulator"
        end

        function Provider.render(p17) -- line: 168
            -- upvalues: ConsumerA (copy), ConsumerB (copy), createElement (copy)
            if p17.props.useConsumerB then
                return createElement(ConsumerB)
            end

            return createElement(ConsumerA)
        end

        local v9 = createElement(Provider)
        local Consumer = v1.mountVirtualNode(v9, nil, "Consumer")

        assertDeepEqual(_context, {
            frob = "ulator",
            A = "hello"
        })

        local t7 = {
            frob = "ulator",
            B = "hello"
        }
        local v10 = createElement(Provider, {
            useConsumerB = true
        })

        v1.updateVirtualNode(Consumer, v10)
        assertDeepEqual(_context2, t7)
    end)
end
