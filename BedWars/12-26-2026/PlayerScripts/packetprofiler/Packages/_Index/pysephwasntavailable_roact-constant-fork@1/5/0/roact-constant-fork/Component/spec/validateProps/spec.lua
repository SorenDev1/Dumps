-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.Parent.createElement)
    local createReconciler = require(script.Parent.Parent.createReconciler)
    local createSpy = require(script.Parent.Parent.createSpy)
    local NoopRenderer = require(script.Parent.Parent.NoopRenderer)
    local GlobalConfig = require(script.Parent.Parent.GlobalConfig)
    local Component = require(script.Parent.Parent.Component)
    local v1 = createReconciler(NoopRenderer)

    it("should be invoked when mounted", function() -- line: 12
        -- upvalues: createElement (copy), createSpy (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t1 = {
            propValidation = true
        }

        GlobalConfig.scoped(t1, function() -- line: 17
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")
            local v2 = createSpy(function() -- line: 20
                return true
            end)

            MyComponent.validateProps = v2.value

            function MyComponent.render(_) -- line: 26
                return nil
            end

            local v3 = createElement(MyComponent)

            v1.mountVirtualNode(v3, nil, "Test")
            expect(v2.callCount).to.equal(1)
        end)
    end)
    it("should be invoked when props change", function() -- line: 39
        -- upvalues: createElement (copy), createSpy (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t2 = {
            propValidation = true
        }

        GlobalConfig.scoped(t2, function() -- line: 44
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")
            local v4 = createSpy(function() -- line: 47
                return true
            end)

            MyComponent.validateProps = v4.value

            function MyComponent.render(_) -- line: 53
                return nil
            end

            local v5 = createElement(MyComponent, {
                a = 1
            })
            local Test = v1.mountVirtualNode(v5, nil, "Test")

            expect(v4.callCount).to.equal(1)
            v4:assertCalledWithDeepEqual({
                a = 1
            })

            local v6 = createElement(MyComponent, {
                a = 2
            })

            v1.updateVirtualNode(Test, v6)
            expect(v4.callCount).to.equal(2)
            v4:assertCalledWithDeepEqual({
                a = 2
            })
        end)
    end)
    it("should not be invoked when state changes", function() -- line: 76
        -- upvalues: createElement (copy), createSpy (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t3 = {
            propValidation = true
        }

        GlobalConfig.scoped(t3, function() -- line: 81
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")
            local v7
            local v8 = createSpy(function() -- line: 85
                return true
            end)

            MyComponent.validateProps = v8.value

            function MyComponent.init(p3) -- line: 91
                -- upvalues: v7 (ref)
                v7 = function(p4) -- line: 92
                    -- upvalues: p3 (copy)
                    p3:setState(p4)
                end
            end

            function MyComponent.render(_) -- line: 97
                return nil
            end

            local v9 = createElement(MyComponent, {
                a = 1
            })

            v1.mountVirtualNode(v9, nil, "Test")
            expect(v8.callCount).to.equal(1)
            v8:assertCalledWithDeepEqual({
                a = 1
            })
            v7({
                b = 1
            })
            expect(v8.callCount).to.equal(1)
        end)
    end)
    it("should throw if validateProps is not a function", function() -- line: 119
        -- upvalues: createElement (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t4 = {
            propValidation = true
        }

        GlobalConfig.scoped(t4, function() -- line: 124
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")

            MyComponent.validateProps = 1

            function MyComponent.render(_) -- line: 128
                return nil
            end

            local v10 = createElement(MyComponent)

            expect(function() -- line: 136
                -- upvalues: v10 (copy), v1 (copy)
                v1.mountVirtualNode(v10, nil, "Test")
            end).to.throw()
        end)
    end)
    it("should throw if validateProps returns false", function() -- line: 142
        -- upvalues: createElement (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t5 = {
            propValidation = true
        }

        GlobalConfig.scoped(t5, function() -- line: 147
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")

            MyComponent.validateProps = function() -- line: 149
                return false
            end

            function MyComponent.render(_) -- line: 153
                return nil
            end

            local v11 = createElement(MyComponent)

            expect(function() -- line: 161
                -- upvalues: v11 (copy), v1 (copy)
                v1.mountVirtualNode(v11, nil, "Test")
            end).to.throw()
        end)
    end)
    it("should include the component name in the error message", function() -- line: 167
        -- upvalues: createElement (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t6 = {
            propValidation = true
        }

        GlobalConfig.scoped(t6, function() -- line: 172
            -- upvalues: createElement (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")

            MyComponent.validateProps = function() -- line: 174
                return false
            end

            function MyComponent.render(_) -- line: 178
                return nil
            end

            local v12 = createElement(MyComponent)

            local function v13() -- line: 186
                -- upvalues: v12 (copy), v1 (copy)
                v1.mountVirtualNode(v12, nil, "Test")
            end

            local ok, result = pcall(v13)

            expect(ok).to.equal(false)

            local MyComponent2 = result:find("MyComponent")

            expect(MyComponent2).to.be.ok()
        end)
    end)
    it("should be invoked after defaultProps are applied", function() -- line: 196
        -- upvalues: createElement (copy), createSpy (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t7 = {
            propValidation = true
        }

        GlobalConfig.scoped(t7, function() -- line: 201
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")
            local v14 = createSpy(function() -- line: 204
                return true
            end)

            MyComponent.validateProps = v14.value

            function MyComponent.render(_) -- line: 210
                return nil
            end

            MyComponent.defaultProps = {
                b = 2
            }

            local v15 = createElement(MyComponent, {
                a = 1
            })
            local Test = v1.mountVirtualNode(v15, nil, "Test")

            expect(v14.callCount).to.equal(1)
            v14:assertCalledWithDeepEqual({
                a = 1,
                b = 2
            })

            local v16 = createElement(MyComponent, {
                a = 2
            })

            v1.updateVirtualNode(Test, v16)
            expect(v14.callCount).to.equal(2)
            v14:assertCalledWithDeepEqual({
                a = 2,
                b = 2
            })
        end)
    end)
    it("should not be invoked if the flag is off", function() -- line: 239
        -- upvalues: createElement (copy), createSpy (copy), GlobalConfig (copy), Component (copy), v1 (copy)
        local t8 = {
            propValidation = false
        }

        GlobalConfig.scoped(t8, function() -- line: 244
            -- upvalues: createElement (copy), createSpy (copy), Component (copy), v1 (copy)
            local MyComponent = Component:extend("MyComponent")
            local v17 = createSpy(function() -- line: 247
                return true
            end)

            MyComponent.validateProps = v17.value

            function MyComponent.render(_) -- line: 253
                return nil
            end

            local v18 = createElement(MyComponent, {
                a = 1
            })
            local Test = v1.mountVirtualNode(v18, nil, "Test")

            expect(v17.callCount).to.equal(0)

            local v19 = createElement(MyComponent, {
                a = 2
            })

            v1.updateVirtualNode(Test, v19)
            expect(v17.callCount).to.equal(0)
        end)
    end)
end
