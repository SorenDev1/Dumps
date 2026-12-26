-- https://lua.expert

return function() -- line: 1
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Component = require(script.Parent.Component)
    local NoopRenderer = require(script.Parent.NoopRenderer)
    local Children = require(script.Parent.PropMarkers.Children)
    local createContext = require(script.Parent.createContext)
    local createElement = require(script.Parent.createElement)
    local createFragment = require(script.Parent.createFragment)
    local createReconciler = require(script.Parent.createReconciler)
    local createSpy = require(script.Parent.createSpy)
    local v1 = createReconciler(NoopRenderer)
    local v2 = createReconciler(require(script.Parent.RobloxRenderer))

    it("should return a table", function() -- line: 18
        -- upvalues: createContext (copy)
        local Test = createContext("Test")

        expect(Test).to.be.ok()
        expect((type(Test))).to.equal("table")
    end)
    it("should contain a Provider and a Consumer", function() -- line: 24
        -- upvalues: createContext (copy)
        local Test = createContext("Test")

        expect(Test.Provider).to.be.ok()
        expect(Test.Consumer).to.be.ok()
    end)
    describe("Provider", function() -- line: 30
        -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
        it("should render its children", function() -- line: 31
            -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
            local Test = createContext("Test")
            local v3 = createSpy(function() -- line: 34
                return nil
            end)
            local v4 = createElement(Test.Provider, {
                value = "Test"
            }, {
                Listener = createElement(v3.value)
            })
            local v5 = v1.mountVirtualTree(v4, nil, "Provide Tree")

            v1.unmountVirtualTree(v5)
            expect(v3.callCount).to.equal(1)
        end)
    end)
    describe("Consumer", function() -- line: 51
        -- upvalues: Component (copy), Children (copy), createContext (copy), createElement (copy), createFragment (copy), createSpy (copy), v1 (copy)
        it("should expect a render function", function() -- line: 52
            -- upvalues: createContext (copy), createElement (copy), v1 (copy)
            local v6 = createElement(createContext("Test").Consumer)

            expect(function() -- line: 56
                -- upvalues: v6 (copy), v1 (copy)
                v1.mountVirtualTree(v6, nil, "Provide Tree")
            end).to.throw()
        end)
        it("should return the default value if there is no Provider", function() -- line: 61
            -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
            local v7 = createSpy()
            local v8 = createElement(createContext("Test").Consumer, {
                render = v7.value
            })
            local v9 = v1.mountVirtualTree(v8, nil, "Provide Tree")

            v1.unmountVirtualTree(v9)
            v7:assertCalledWith("Test")
        end)
        it("should pass the value to the render function", function() -- line: 75
            -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
            local v10 = createSpy()
            local Test = createContext("Test")

            local function Listener() -- line: 79
                -- upvalues: v10 (copy), Test (copy), createElement (copy)
                return createElement(Test.Consumer, {
                    render = v10.value
                })
            end

            local v11 = createElement(Test.Provider, {
                value = "NewTest"
            }, {
                Listener = createElement(Listener)
            })
            local v12 = v1.mountVirtualTree(v11, nil, "Provide Tree")

            v1.unmountVirtualTree(v12)
            v10:assertCalledWith("NewTest")
        end)
        it("should update when the value updates", function() -- line: 97
            -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
            local v13 = createSpy()
            local Test = createContext("Test")

            local function Listener() -- line: 101
                -- upvalues: v13 (copy), Test (copy), createElement (copy)
                return createElement(Test.Consumer, {
                    render = v13.value
                })
            end

            local v14 = createElement(Test.Provider, {
                value = "NewTest"
            }, {
                Listener = createElement(Listener)
            })
            local v15 = v1.mountVirtualTree(v14, nil, "Provide Tree")

            expect(v13.callCount).to.equal(1)
            v13:assertCalledWith("NewTest")
            v1.updateVirtualTree(v15, createElement(Test.Provider, {
                value = "ThirdTest"
            }, {
                Listener = createElement(Listener)
            }))
            expect(v13.callCount).to.equal(2)
            v13:assertCalledWith("ThirdTest")
            v1.unmountVirtualTree(v15)
        end)
        it("should update when the value updates through an update blocking component", function() -- line: 138
            -- upvalues: Component (copy), Children (copy), createContext (copy), createElement (copy), createFragment (copy), createSpy (copy), v1 (copy)
            local v16 = createSpy()
            local Test = createContext("Test")
            local UpdateBlocker = Component:extend("UpdateBlocker")

            function UpdateBlocker.render(p1) -- line: 144
                -- upvalues: Children (copy), createFragment (copy)
                return createFragment(p1.props[Children])
            end

            function UpdateBlocker.shouldUpdate(_) -- line: 148
                return false
            end

            local function Listener() -- line: 152
                -- upvalues: v16 (copy), Test (copy), createElement (copy)
                return createElement(Test.Consumer, {
                    render = v16.value
                })
            end

            local v17 = createElement(Test.Provider, {
                value = "NewTest"
            }, {
                Blocker = createElement(UpdateBlocker, nil, {
                    Listener = createElement(Listener)
                })
            })
            local v18 = v1.mountVirtualTree(v17, nil, "Provide Tree")

            expect(v16.callCount).to.equal(1)
            v16:assertCalledWith("NewTest")
            v1.updateVirtualTree(v18, createElement(Test.Provider, {
                value = "ThirdTest"
            }, {
                Blocker = createElement(UpdateBlocker, nil, {
                    Listener = createElement(Listener)
                })
            }))
            expect(v16.callCount).to.equal(2)
            v16:assertCalledWith("ThirdTest")
            v1.unmountVirtualTree(v18)
        end)
        it("should behave correctly when the default value is nil", function() -- line: 188
            -- upvalues: createContext (copy), createElement (copy), createSpy (copy), v1 (copy)
            local v19 = createContext(nil)
            local v20 = createSpy()

            local function Listener() -- line: 192
                -- upvalues: v19 (copy), v20 (copy), createElement (copy)
                return createElement(v19.Consumer, {
                    render = v20.value
                })
            end

            local v21 = v1.mountVirtualTree(createElement(Listener), nil, "Provide Tree")

            expect(v20.callCount).to.equal(1)
            v20:assertCalledWith(nil)

            local v22 = v1.updateVirtualTree(v21, createElement(Listener))

            v1.unmountVirtualTree(v22)
            expect(v20.callCount).to.equal(2)
            v20:assertCalledWith(nil)
        end)
    end)
    describe("Update order", function() -- line: 210
        -- upvalues: createContext (copy), createElement (copy), v1 (copy)
        it("should update context at the same time as props", function() -- line: 264
            -- upvalues: createContext (copy), createElement (copy), v1 (copy)
            local v23 = false
            local v24 = false
            local n1 = 0
            local default = createContext("default")

            local function Listener(p3) -- line: 273
                -- upvalues: v23 (ref), v24 (ref), n1 (ref), default (copy), createElement (copy)
                return createElement(default.Consumer, {
                    render = function(p4) -- render | line: 275
                        -- upvalues: p3 (copy), v23 (ref), v24 (ref), n1 (ref)
                        n1 += 1

                        if p4 == "context_1" then
                            expect(p3.someProp).to.equal("prop_1")
                            v23 = true
                        elseif p4 == "context_2" then
                            expect(p3.someProp).to.equal("prop_2")
                            v24 = true
                        else
                            error("Unexpected context value")
                        end
                    end
                })
            end

            local v25 = createElement(default.Provider, {
                value = "context_1"
            }, {
                Child = createElement(Listener, {
                    someProp = "prop_1"
                })
            })
            local v26 = createElement(default.Provider, {
                value = "context_2"
            }, {
                Child = createElement(Listener, {
                    someProp = "prop_2"
                })
            })
            local UpdateObservationIsFun = v1.mountVirtualTree(v25, nil, "UpdateObservationIsFun")

            v1.updateVirtualTree(UpdateObservationIsFun, v26)
            expect(n1).to.equal(2)
            expect(v23).to.equal(true)
            expect(v24).to.equal(true)
        end)
    end)
    it("does not throw if willUnmount is called twice on a context consumer", function() -- line: 317
        -- upvalues: ReplicatedStorage (copy), Component (copy), createContext (copy), createElement (copy), v2 (copy)
        local v27 = createContext({})
        local LowestComponent = Component:extend("LowestComponent")

        function LowestComponent.init(_) -- line: 321
        end

        function LowestComponent.render(_) -- line: 323
            -- upvalues: createElement (copy)
            return createElement("Frame")
        end

        function LowestComponent.didMount(p7) -- line: 327
            p7.props.onDidMountCallback()
        end

        local FirstComponent = Component:extend("FirstComponent")

        function FirstComponent.init(_) -- line: 332
        end

        function FirstComponent.render(_) -- line: 334
            -- upvalues: v27 (copy), createElement (copy)
            return createElement(v27.Consumer, {
                render = function() -- render | line: 336
                    -- upvalues: createElement (copy)
                    return createElement("TextLabel")
                end
            })
        end

        local ChildComponent = Component:extend("ChildComponent")

        function ChildComponent.init(p10) -- line: 344
            p10:setState({
                firstTime = true
            })
        end

        local v28

        function ChildComponent.render(p11) -- line: 350
            -- upvalues: LowestComponent (copy), FirstComponent (copy), createElement (copy)
            if p11.state.firstTime then
                return createElement(FirstComponent)
            end

            return createElement(LowestComponent, {
                onDidMountCallback = p11.props.onDidMountCallback
            })
        end

        function ChildComponent.didMount(p12) -- line: 360
            -- upvalues: v28 (ref)
            v28 = function() -- line: 361
                -- upvalues: p12 (copy)
                p12:setState({
                    firstTime = false
                })
            end
        end

        local ParentComponent = Component:extend("ParentComponent")
        local n2 = 0

        function ParentComponent.init(p13) -- line: 370
            -- upvalues: n2 (ref)
            p13:setState({
                count = 1
            })

            p13.onDidMountCallback = function() -- line: 373
                -- upvalues: p13 (copy), n2 (ref)
                n2 += 1

                if p13.state.count < 5 then
                    p13:setState({
                        count = p13.state.count + 1
                    })
                end
            end
        end

        function ParentComponent.render(p14) -- line: 381
            -- upvalues: v27 (copy), ChildComponent (copy), createElement (copy)
            return createElement("Frame", {}, {
                Provider = createElement(v27.Provider, {
                    value = {}
                }, {
                    ChildComponent = createElement(ChildComponent, {
                        count = p14.state.count,
                        onDidMountCallback = p14.onDidMountCallback
                    })
                })
            })
        end

        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Parent = ReplicatedStorage
        v2.mountVirtualNode(createElement(ParentComponent), ScreenGui, "Some Key")
        expect(function() -- line: 400
            -- upvalues: v28 (ref)
            v28()
        end).never.to.throw()
    end)
end
