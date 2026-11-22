-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local GlobalConfig = require(script.Parent.Parent.GlobalConfig)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should return stack traces in initial renders", function() -- line: 11
        -- upvalues: createElement (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local TestComponent = Component:extend("TestComponent")
        local v2

        function TestComponent.init(p1) -- line: 15
            -- upvalues: v2 (ref)
            v2 = p1:getElementTraceback()
        end

        function TestComponent.render(_) -- line: 19
            return nil
        end

        local t1 = {
            elementTracing = true
        }

        GlobalConfig.scoped(t1, function() -- line: 27
            -- upvalues: TestComponent (copy), createElement (copy), v1 (copy)
            local v3 = createElement(TestComponent)

            v1.mountVirtualNode(v3, nil, "Some key")
        end)
        expect(v2).to.be.a("string")
    end)
    itSKIP("it should return an updated stack trace after an update", function() -- line: 38
    end)
    it("should return nil when elementTracing is off", function() -- line: 40
        -- upvalues: createElement (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local v4
        local t2 = {
            elementTracing = false
        }
        local TestComponent = Component:extend("TestComponent")

        function TestComponent.init(p3) -- line: 49
            -- upvalues: v4 (ref)
            v4 = p3:getElementTraceback()
        end

        function TestComponent.render(_) -- line: 53
            return nil
        end

        GlobalConfig.scoped(t2, function() -- line: 57
            -- upvalues: TestComponent (copy), createElement (copy), v1 (copy)
            local v5 = createElement(TestComponent)

            v1.mountVirtualNode(v5, nil, "Some key")
        end)
        expect(v4).to.equal(nil)
    end)
end
