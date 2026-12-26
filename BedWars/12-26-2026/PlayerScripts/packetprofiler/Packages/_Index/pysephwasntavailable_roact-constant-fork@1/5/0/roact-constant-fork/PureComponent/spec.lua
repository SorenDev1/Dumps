-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.createElement)
    local NoopRenderer = require(script.Parent.NoopRenderer)
    local createReconciler = require(script.Parent.createReconciler)
    local PureComponent = require(script.Parent.PureComponent)
    local v1 = createReconciler(NoopRenderer)

    it("should be extendable", function() -- line: 10
        -- upvalues: PureComponent (copy)
        local MyComponent = PureComponent:extend("MyComponent")

        expect(MyComponent).to.be.ok()
    end)
    it("should skip updates for shallow-equal props", function() -- line: 16
        -- upvalues: createElement (copy), PureComponent (copy), v1 (copy)
        local n1 = 0
        local v2
        local PureChild = PureComponent:extend("PureChild")

        function PureChild.willUpdate(_) -- line: 22
            -- upvalues: n1 (ref)
            n1 += 1
        end

        function PureChild.render(_) -- line: 26
            return nil
        end

        local PureContainer = PureComponent:extend("PureContainer")

        function PureContainer.init(p3) -- line: 32
            p3.state = {
                value = 0
            }
        end

        function PureContainer.didMount(p4) -- line: 38
            -- upvalues: v2 (ref)
            v2 = function(p5) -- line: 39
                -- upvalues: p4 (copy)
                p4:setState({
                    value = p5
                })
            end
        end

        function PureContainer.render(p6) -- line: 46
            -- upvalues: PureChild (copy), createElement (copy)
            return createElement(PureChild, {
                value = p6.state.value
            })
        end

        local v3 = createElement(PureContainer)
        local v4 = v1.mountVirtualTree(v3, nil, "PureComponent Tree")

        expect(n1).to.equal(0)
        v2(1)
        expect(n1).to.equal(1)
        v2(1)
        expect(n1).to.equal(1)
        v2(2)
        expect(n1).to.equal(2)
        v2(1)
        expect(n1).to.equal(3)
        v1.unmountVirtualTree(v4)
    end)
end
