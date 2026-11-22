-- https://lua.expert

return function() -- line: 1
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local assertDeepEqual = require(script.Parent.assertDeepEqual)
    local Binding = require(script.Parent.Binding)
    local Children = require(script.Parent.PropMarkers.Children)
    local Component = require(script.Parent.Component)
    local createElement = require(script.Parent.createElement)
    local createFragment = require(script.Parent.createFragment)
    local createReconciler = require(script.Parent.createReconciler)
    local createRef = require(script.Parent.createRef)
    local createSpy = require(script.Parent.createSpy)
    local GlobalConfig = require(script.Parent.GlobalConfig)
    local Portal = require(script.Parent.Portal)
    local Ref = require(script.Parent.PropMarkers.Ref)
    local Event = require(script.Parent.PropMarkers.Event)
    local RobloxRenderer = require(script.Parent.RobloxRenderer)
    local v1 = createReconciler(RobloxRenderer)

    describe("mountHostNode", function() -- line: 22
        -- upvalues: Binding (copy), createElement (copy), createRef (copy), createSpy (copy), GlobalConfig (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
        it("should create instances with correct props", function() -- line: 23
            -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v2 = createElement("StringValue", {
                Value = "Hello!"
            })
            local v3 = v1.createVirtualNode(v2, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v3)
            expect(#Folder:GetChildren()).to.equal(1)

            local v4 = Folder:GetChildren()[1]

            expect(v4.ClassName).to.equal("StringValue")
            expect(v4.Value).to.equal("Hello!")
            expect(v4.Name).to.equal("Some Key")
        end)
        it("should create children with correct names and props", function() -- line: 45
            -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v5 = createElement("StringValue", {
                Value = "Hey there!"
            }, {
                ChildA = createElement("IntValue", {
                    Value = 173
                }),
                ChildB = createElement("Folder")
            })
            local v6 = v1.createVirtualNode(v5, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v6)
            expect(#Folder:GetChildren()).to.equal(1)

            local v7 = Folder:GetChildren()[1]

            expect(v7.ClassName).to.equal("StringValue")
            expect(v7.Value).to.equal("Hey there!")
            expect(v7.Name).to.equal("Some Key")
            expect(#v7:GetChildren()).to.equal(2)

            local ChildA, ChildB = v7.ChildA, v7.ChildB

            expect(ChildA).to.be.ok()
            expect(ChildB).to.be.ok()
            expect(ChildA.ClassName).to.equal("IntValue")
            expect(ChildA.Value).to.equal(173)
            expect(ChildB.ClassName).to.equal("Folder")
        end)
        it("should attach Bindings to Roblox properties", function() -- line: 87
            -- upvalues: Binding (copy), createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v8, v9 = Binding.create(10)
            local v10 = createElement("IntValue", {
                Value = v8
            })
            local v11 = v1.createVirtualNode(v10, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v11)
            expect(#Folder:GetChildren()).to.equal(1)

            local v12 = Folder:GetChildren()[1]

            expect(v12.ClassName).to.equal("IntValue")
            expect(v12.Value).to.equal(10)
            v9(20)
            expect(v12.Value).to.equal(20)
            RobloxRenderer.unmountHostNode(v1, v11)
        end)
        it("should connect Binding refs", function() -- line: 114
            -- upvalues: createElement (copy), createRef (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v13 = createRef()
            local v14 = createElement("Frame", {
                [Ref] = v13
            })
            local v15 = v1.createVirtualNode(v14, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v15)
            expect(#Folder:GetChildren()).to.equal(1)

            local v16 = Folder:GetChildren()[1]

            expect(v13.current).to.be.ok()
            expect(v13.current).to.equal(v16)
            RobloxRenderer.unmountHostNode(v1, v15)
        end)
        it("should call function refs", function() -- line: 137
            -- upvalues: createElement (copy), createSpy (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v17 = createSpy()
            local v18 = createElement("Frame", {
                [Ref] = v17.value
            })
            local v19 = v1.createVirtualNode(v18, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v19)
            expect(#Folder:GetChildren()).to.equal(1)

            local v20 = Folder:GetChildren()[1]

            expect(v17.callCount).to.equal(1)
            v17:assertCalledWith(v20)
            RobloxRenderer.unmountHostNode(v1, v19)
        end)
        it("should throw if setting invalid instance properties", function() -- line: 160
            -- upvalues: createElement (copy), GlobalConfig (copy), RobloxRenderer (copy), v1 (copy)
            local t1 = {
                elementTracing = true
            }

            GlobalConfig.scoped(t1, function() -- line: 165
                -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
                local Folder = Instance.new("Folder")
                local v21 = createElement("Frame", {
                    Frob = 6
                })
                local v22 = v1.createVirtualNode(v21, Folder, "Some Key")
                local mountHostNode = RobloxRenderer.mountHostNode
                local ok, result = pcall(mountHostNode, v1, v22)

                assert(not ok, "Expected call to fail")
                expect(result:find("Frob")).to.be.ok()
                expect(result:find("Frame")).to.be.ok()
                expect(result:find("RobloxRenderer%.spec")).to.be.ok()
            end)
        end)
    end)
    describe("updateHostNode", function() -- line: 185
        -- upvalues: Binding (copy), createElement (copy), createRef (copy), createSpy (copy), GlobalConfig (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
        it("should update node props and children", function() -- line: 186
            -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local Value = Instance.new("StringValue").Value
            local v24 = createElement("StringValue", {
                Value = "foo"
            }, {
                ChildA = createElement("IntValue", {
                    Value = 1
                }),
                ChildB = createElement("BoolValue", {
                    Value = true
                }),
                ChildC = createElement("StringValue", {
                    Value = "test"
                }),
                ChildD = createElement("StringValue", {
                    Value = "test"
                })
            })
            local updateHostNodeTest = v1.createVirtualNode(v24, Folder, "updateHostNodeTest")

            RobloxRenderer.mountHostNode(v1, updateHostNodeTest)

            local v25 = createElement("StringValue", {
                Value = "bar"
            }, {
                ChildA = createElement("StringValue", {
                    Value = "test"
                }),
                ChildB = createElement("BoolValue", {
                    Value = false
                }),
                ChildC = createElement("StringValue", {}),
                ChildE = createElement("Folder", {})
            })

            RobloxRenderer.updateHostNode(v1, updateHostNodeTest, v25)

            local updateHostNodeTest2 = Folder.updateHostNodeTest

            expect(updateHostNodeTest2.ClassName).to.equal("StringValue")
            expect(updateHostNodeTest2.Value).to.equal("bar")
            expect(#updateHostNodeTest2:GetChildren()).to.equal(4)

            local ChildA = updateHostNodeTest2.ChildA

            expect(ChildA.ClassName).to.equal("StringValue")
            expect(ChildA.Value).to.equal("test")

            local ChildB = updateHostNodeTest2.ChildB

            expect(ChildB.ClassName).to.equal("BoolValue")
            expect(ChildB.Value).to.equal(false)

            local ChildC = updateHostNodeTest2.ChildC

            expect(ChildC.ClassName).to.equal("StringValue")
            expect(ChildC.Value).to.equal(Value)

            local ChildE = updateHostNodeTest2.ChildE

            expect(ChildE.ClassName).to.equal("Folder")
        end)
        it("should update Bindings", function() -- line: 260
            -- upvalues: Binding (copy), createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v26, v27 = Binding.create(10)
            local v28 = createElement("IntValue", {
                Value = v26
            })
            local v29 = v1.createVirtualNode(v28, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v29)

            local v30 = Folder:GetChildren()[1]

            expect(v30.Value).to.equal(10)

            local v31, v32 = Binding.create(99)
            local v33 = createElement("IntValue", {
                Value = v31
            })

            RobloxRenderer.updateHostNode(v1, v29, v33)
            expect(v30.Value).to.equal(99)
            v27(123)
            expect(v30.Value).to.equal(99)
            v32(123)
            expect(v30.Value).to.equal(123)
            RobloxRenderer.unmountHostNode(v1, v29)
        end)
        it("should update Binding refs", function() -- line: 297
            -- upvalues: createElement (copy), createRef (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v34 = createRef()
            local v35 = createRef()
            local v36 = createElement("Frame", {
                [Ref] = v34
            })
            local v37 = v1.createVirtualNode(v36, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v37)
            expect(#Folder:GetChildren()).to.equal(1)

            local v38 = Folder:GetChildren()[1]

            expect(v34.current).to.equal(v38)
            expect(v35.current).never.to.be.ok()

            local v39 = createElement("Frame", {
                [Ref] = v35
            })

            RobloxRenderer.updateHostNode(v1, v37, v39)
            expect(v34.current).never.to.be.ok()
            expect(v35.current).to.equal(v38)
            RobloxRenderer.unmountHostNode(v1, v37)
        end)
        it("should call old function refs with nil and new function refs with a valid rbx", function() -- line: 331
            -- upvalues: createElement (copy), createSpy (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v40 = createSpy()
            local v41 = createSpy()
            local v42 = createElement("Frame", {
                [Ref] = v40.value
            })
            local v43 = v1.createVirtualNode(v42, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v43)
            expect(#Folder:GetChildren()).to.equal(1)

            local v44 = Folder:GetChildren()[1]

            expect(v40.callCount).to.equal(1)
            v40:assertCalledWith(v44)
            expect(v41.callCount).to.equal(0)

            local v45 = createElement("Frame", {
                [Ref] = v41.value
            })

            RobloxRenderer.updateHostNode(v1, v43, v45)
            expect(v40.callCount).to.equal(2)
            v40:assertCalledWith(nil)
            expect(v41.callCount).to.equal(1)
            v41:assertCalledWith(v44)
            RobloxRenderer.unmountHostNode(v1, v43)
        end)
        it("should not call function refs again if they didn't change", function() -- line: 368
            -- upvalues: createElement (copy), createSpy (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v46 = createSpy()
            local v47 = createElement("Frame", {
                Size = UDim2.new(1, 0, 1, 0),
                [Ref] = v46.value
            })
            local v48 = v1.createVirtualNode(v47, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v48)
            expect(#Folder:GetChildren()).to.equal(1)

            local v49 = Folder:GetChildren()[1]

            expect(v46.callCount).to.equal(1)
            v46:assertCalledWith(v49)

            local v50 = createElement("Frame", {
                Size = UDim2.new(0.5, 0, 0.5, 0),
                [Ref] = v46.value
            })

            RobloxRenderer.updateHostNode(v1, v48, v50)
            expect(v46.callCount).to.equal(1)
        end)
        it("should throw if setting invalid instance properties", function() -- line: 401
            -- upvalues: createElement (copy), GlobalConfig (copy), RobloxRenderer (copy), v1 (copy)
            local t2 = {
                elementTracing = true
            }

            GlobalConfig.scoped(t2, function() -- line: 406
                -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
                local Folder = Instance.new("Folder")
                local Frame = createElement("Frame")
                local v51 = createElement("Frame", {
                    Frob = 6
                })
                local v52 = v1.createVirtualNode(Frame, Folder, "Some Key")

                RobloxRenderer.mountHostNode(v1, v52)

                local updateHostNode = RobloxRenderer.updateHostNode
                local ok, result = pcall(updateHostNode, v1, v52, v51)

                assert(not ok, "Expected call to fail")
                expect(result:find("Frob")).to.be.ok()
                expect(result:find("Frame")).to.be.ok()
                expect(result:find("RobloxRenderer%.spec")).to.be.ok()
            end)
        end)
        it("should delete instances when reconciling to nil children", function() -- line: 427
            -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v54 = createElement("Frame", {
                Size = UDim2.new(1, 0, 1, 0)
            }, {
                child = createElement("Frame")
            })
            local v55 = v1.createVirtualNode(v54, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v55)
            expect(#Folder:GetChildren()).to.equal(1)

            local v56 = Folder:GetChildren()[1]

            expect(#v56:GetChildren()).to.equal(1)

            local v57 = createElement("Frame", {
                Size = UDim2.new(0.5, 0, 0.5, 0)
            })

            RobloxRenderer.updateHostNode(v1, v55, v57)
            expect(#v56:GetChildren()).to.equal(0)
        end)
    end)
    describe("unmountHostNode", function() -- line: 455
        -- upvalues: Binding (copy), createElement (copy), createRef (copy), createSpy (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
        it("should delete instances from the inside-out", function() -- line: 456
            -- upvalues: createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v58 = createElement("Folder", nil, {
                Child = createElement("Folder", nil, {
                    Grandchild = createElement("Folder")
                })
            })
            local Root = v1.mountVirtualNode(v58, Folder, "Root")

            expect(#Folder:GetChildren()).to.equal(1)

            local v59 = Folder:GetChildren()[1]

            expect(#v59:GetChildren()).to.equal(1)

            local v60 = v59:GetChildren()[1]

            expect(#v60:GetChildren()).to.equal(1)

            local v61 = v60:GetChildren()[1]

            RobloxRenderer.unmountHostNode(v1, Root)
            expect(v61.Parent).to.equal(nil)
            expect(v60.Parent).to.equal(nil)
            expect(v59.Parent).to.equal(nil)
        end)
        it("should unsubscribe from any Bindings", function() -- line: 484
            -- upvalues: Binding (copy), createElement (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v62, v63 = Binding.create(10)
            local v64 = createElement("IntValue", {
                Value = v62
            })
            local v65 = v1.createVirtualNode(v64, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v65)

            local v66 = Folder:GetChildren()[1]

            expect(v66.Value).to.equal(10)
            RobloxRenderer.unmountHostNode(v1, v65)
            v63(56)
            expect(v66.Value).to.equal(10)
        end)
        it("should clear Binding refs", function() -- line: 507
            -- upvalues: createElement (copy), createRef (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v67 = createRef()
            local v68 = createElement("Frame", {
                [Ref] = v67
            })
            local v69 = v1.createVirtualNode(v68, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v69)
            expect(v67.current).to.be.ok()
            RobloxRenderer.unmountHostNode(v1, v69)
            expect(v67.current).never.to.be.ok()
        end)
        it("should call function refs with nil", function() -- line: 527
            -- upvalues: createElement (copy), createSpy (copy), Ref (copy), RobloxRenderer (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v70 = createSpy()
            local v71 = createElement("Frame", {
                [Ref] = v70.value
            })
            local v72 = v1.createVirtualNode(v71, Folder, "Some Key")

            RobloxRenderer.mountHostNode(v1, v72)
            expect(v70.callCount).to.equal(1)
            RobloxRenderer.unmountHostNode(v1, v72)
            expect(v70.callCount).to.equal(2)
            v70:assertCalledWith(nil)
        end)
    end)
    describe("Portals", function() -- line: 549
        -- upvalues: createElement (copy), Portal (copy), v1 (copy)
        it("should create and destroy instances as children of `target`", function() -- line: 550
            -- upvalues: createElement (copy), Portal (copy), v1 (copy)
            local Folder = Instance.new("Folder")

            local function FunctionComponent(p1) -- line: 553
                -- upvalues: createElement (copy)
                return createElement("IntValue", {
                    Value = p1.value
                })
            end

            local v73 = createElement(Portal, {
                target = Folder
            }, {
                folderOne = createElement("Folder"),
                folderTwo = createElement("Folder"),
                intValueOne = createElement(FunctionComponent, {
                    value = 42
                })
            })
            local v74 = v1.mountVirtualNode(v73, nil, "Some Key")

            expect(#Folder:GetChildren()).to.equal(3)
            expect(Folder:FindFirstChild("folderOne")).to.be.ok()
            expect(Folder:FindFirstChild("folderTwo")).to.be.ok()
            expect(Folder:FindFirstChild("intValueOne")).to.be.ok()
            expect(Folder:FindFirstChild("intValueOne").Value).to.equal(42)
            v1.unmountVirtualNode(v74)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
        it("should pass prop updates through to children", function() -- line: 584
            -- upvalues: createElement (copy), Portal (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v75 = createElement(Portal, {
                target = Folder
            }, {
                ChildValue = createElement("IntValue", {
                    Value = 1
                })
            })
            local v76 = createElement(Portal, {
                target = Folder
            }, {
                ChildValue = createElement("IntValue", {
                    Value = 2
                })
            })
            local v77 = v1.mountVirtualNode(v75, nil, "A Host Key")

            expect(#Folder:GetChildren()).to.equal(1)

            local ChildValue = Folder.ChildValue

            expect(ChildValue.Value).to.equal(1)

            local v78 = v1.updateVirtualNode(v77, v76)

            expect(#Folder:GetChildren()).to.equal(1)

            local ChildValue2 = Folder.ChildValue

            expect(ChildValue).to.equal(ChildValue2)
            expect(ChildValue2.Value).to.equal(2)
            v1.unmountVirtualNode(v78)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
        it("should throw if `target` is nil", function() -- line: 625
            -- upvalues: createElement (copy), Portal (copy), v1 (copy)
            local v79 = createElement(Portal)

            expect(function() -- line: 631
                -- upvalues: v79 (copy), v1 (copy)
                v1.mountVirtualNode(v79, nil, "Keys for Everyone")
            end).to.throw()
        end)
        it("should throw if `target` is not a Roblox instance", function() -- line: 636
            -- upvalues: createElement (copy), Portal (copy), v1 (copy)
            local v80 = createElement(Portal, {
                target = {}
            })

            expect(function() -- line: 643
                -- upvalues: v80 (copy), v1 (copy)
                v1.mountVirtualNode(v80, nil, "Unleash the keys!")
            end).to.throw()
        end)
        it("should recreate instances if `target` changes in an update", function() -- line: 648
            -- upvalues: createElement (copy), Portal (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local Folder2 = Instance.new("Folder")
            local v81 = createElement(Portal, {
                target = Folder
            }, {
                ChildValue = createElement("IntValue", {
                    Value = 1
                })
            })
            local v82 = createElement(Portal, {
                target = Folder2
            }, {
                ChildValue = createElement("IntValue", {
                    Value = 2
                })
            })
            local v83 = v1.mountVirtualNode(v81, nil, "Some Key")

            expect(#Folder:GetChildren()).to.equal(1)
            expect(#Folder2:GetChildren()).to.equal(0)

            local ChildValue = Folder.ChildValue

            expect(ChildValue.Value).to.equal(1)

            local v84 = v1.updateVirtualNode(v83, v82)

            expect(#Folder:GetChildren()).to.equal(0)
            expect(#Folder2:GetChildren()).to.equal(1)

            local ChildValue2 = Folder2.ChildValue

            expect(ChildValue2.Value).to.equal(2)
            v1.unmountVirtualNode(v84)
            expect(#Folder:GetChildren()).to.equal(0)
            expect(#Folder2:GetChildren()).to.equal(0)
        end)
    end)
    describe("Fragments", function() -- line: 693
        -- upvalues: createElement (copy), createFragment (copy), v1 (copy)
        it("should parent the fragment's elements into the fragment's parent", function() -- line: 694
            -- upvalues: createElement (copy), createFragment (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v85 = createFragment({
                key = createElement("IntValue", {
                    Value = 1
                }),
                key2 = createElement("IntValue", {
                    Value = 2
                })
            })
            local test = v1.mountVirtualNode(v85, Folder, "test")

            expect(Folder:FindFirstChild("key")).to.be.ok()
            expect(Folder.key.ClassName).to.equal("IntValue")
            expect(Folder.key.Value).to.equal(1)
            expect(Folder:FindFirstChild("key2")).to.be.ok()
            expect(Folder.key2.ClassName).to.equal("IntValue")
            expect(Folder.key2.Value).to.equal(2)
            v1.unmountVirtualNode(test)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
        it("should allow sibling fragment to have common keys", function() -- line: 721
            -- upvalues: createElement (copy), createFragment (copy), v1 (copy)
            local Folder = Instance.new("Folder")

            local function parent(_) -- line: 725
                -- upvalues: createElement (copy), createFragment (copy)
                return createElement("IntValue", {}, {
                    fragmentA = createFragment({
                        key = createElement("StringValue", {
                            Value = "A"
                        }),
                        key2 = createElement("StringValue", {
                            Value = "B"
                        })
                    }),
                    fragmentB = createFragment({
                        key = createElement("StringValue", {
                            Value = "C"
                        }),
                        key2 = createElement("StringValue", {
                            Value = "D"
                        })
                    })
                })
            end

            local Test = v1.mountVirtualNode(createElement(parent), Folder, "Test")
            local Children = Folder.Test:GetChildren()

            expect(#Children).to.equal(4)

            local t3 = {}

            for _, v86 in pairs(Children) do
                expect(v86.ClassName).to.equal("StringValue")
                t3[v86.Value] = 1 + (t3[v86.Value] or 0)
            end

            expect(t3.A).to.equal(1)
            expect(t3.B).to.equal(1)
            expect(t3.C).to.equal(1)
            expect(t3.D).to.equal(1)
            v1.unmountVirtualNode(Test)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
        it("should render nested fragments", function() -- line: 769
            -- upvalues: createElement (copy), createFragment (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local v87 = createFragment({
                key = createFragment({
                    TheValue = createElement("IntValue", {
                        Value = 1
                    }),
                    TheOtherValue = createElement("IntValue", {
                        Value = 2
                    })
                })
            })
            local Test = v1.mountVirtualNode(v87, Folder, "Test")

            expect(Folder:FindFirstChild("TheValue")).to.be.ok()
            expect(Folder.TheValue.ClassName).to.equal("IntValue")
            expect(Folder.TheValue.Value).to.equal(1)
            expect(Folder:FindFirstChild("TheOtherValue")).to.be.ok()
            expect(Folder.TheOtherValue.ClassName).to.equal("IntValue")
            expect(Folder.TheOtherValue.Value).to.equal(2)
            v1.unmountVirtualNode(Test)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
        it("should not add any instances if the fragment is empty", function() -- line: 798
            -- upvalues: createFragment (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local test = v1.mountVirtualNode(createFragment({}), Folder, "test")

            expect(#Folder:GetChildren()).to.equal(0)
            v1.unmountVirtualNode(test)
            expect(#Folder:GetChildren()).to.equal(0)
        end)
    end)
    describe("Context", function() -- line: 811
        -- upvalues: assertDeepEqual (copy), Children (copy), Component (copy), createElement (copy), Portal (copy), v1 (copy)
        it("should pass context values through Roblox host nodes", function() -- line: 812
            -- upvalues: assertDeepEqual (copy), Component (copy), createElement (copy), v1 (copy)
            local Consumer = Component:extend("Consumer")
            local t4

            function Consumer.init(p3) -- line: 816
                -- upvalues: t4 (ref)
                t4 = {
                    hello = p3:__getContext("hello")
                }
            end

            function Consumer.render(_) -- line: 822
            end

            local v88 = createElement("Folder", nil, {
                Consumer = createElement(Consumer)
            })
            local t5 = {
                hello = "world"
            }
            local v89 = v1.mountVirtualNode(v88, nil, "Context Test", t5)

            expect(t4).never.to.equal(t5)
            assertDeepEqual(t4, t5)
            v1.unmountVirtualNode(v89)
        end)
        it("should pass context values through portal nodes", function() -- line: 840
            -- upvalues: assertDeepEqual (copy), Children (copy), Component (copy), createElement (copy), Portal (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local Provider = Component:extend("Provider")

            function Provider.init(p5) -- line: 845
                p5:__addContext("foo", "bar")
            end

            function Provider.render(p6) -- line: 849
                -- upvalues: Children (copy), createElement (copy)
                return createElement("Folder", nil, p6.props[Children])
            end

            local Consumer = Component:extend("Consumer")
            local t6

            function Consumer.init(p7) -- line: 856
                -- upvalues: t6 (ref)
                t6 = {
                    foo = p7:__getContext("foo")
                }
            end

            function Consumer.render(_) -- line: 862
                return nil
            end

            local v90 = createElement(Provider, nil, {
                Portal = createElement(Portal, {
                    target = Folder
                }, {
                    Consumer = createElement(Consumer)
                })
            })

            v1.mountVirtualNode(v90, nil, "Some Key")
            assertDeepEqual(t6, {
                foo = "bar"
            })
        end)
    end)
    describe("Legacy context", function() -- line: 883
        -- upvalues: assertDeepEqual (copy), Children (copy), Component (copy), createElement (copy), Portal (copy), v1 (copy)
        it("should pass context values through Roblox host nodes", function() -- line: 884
            -- upvalues: assertDeepEqual (copy), Component (copy), createElement (copy), v1 (copy)
            local Consumer = Component:extend("Consumer")
            local _context

            function Consumer.init(p9) -- line: 888
                -- upvalues: _context (ref)
                _context = p9._context
            end

            function Consumer.render(_) -- line: 892
            end

            local v91 = createElement("Folder", nil, {
                Consumer = createElement(Consumer)
            })
            local t7 = {
                hello = "world"
            }
            local v92 = v1.mountVirtualNode(v91, nil, "Context Test", nil, t7)

            expect(_context).never.to.equal(t7)
            assertDeepEqual(_context, t7)
            v1.unmountVirtualNode(v92)
        end)
        it("should pass context values through portal nodes", function() -- line: 910
            -- upvalues: assertDeepEqual (copy), Children (copy), Component (copy), createElement (copy), Portal (copy), v1 (copy)
            local Folder = Instance.new("Folder")
            local Provider = Component:extend("Provider")

            function Provider.init(p11) -- line: 915
                p11._context.foo = "bar"
            end

            function Provider.render(p12) -- line: 919
                -- upvalues: Children (copy), createElement (copy)
                return createElement("Folder", nil, p12.props[Children])
            end

            local Consumer = Component:extend("Consumer")
            local _context

            function Consumer.init(p13) -- line: 926
                -- upvalues: _context (ref)
                _context = p13._context
            end

            function Consumer.render(_) -- line: 930
                return nil
            end

            local v93 = createElement(Provider, nil, {
                Portal = createElement(Portal, {
                    target = Folder
                }, {
                    Consumer = createElement(Consumer)
                })
            })

            v1.mountVirtualNode(v93, nil, "Some Key")
            assertDeepEqual(_context, {
                foo = "bar"
            })
        end)
    end)
    describe("Integration Tests", function() -- line: 951
        -- upvalues: ReplicatedStorage (copy), Component (copy), createElement (copy), Event (copy), v1 (copy)
        local Folder

        beforeEach(function() -- line: 953
            -- upvalues: Folder (ref), ReplicatedStorage (copy)
            Folder = Instance.new("Folder")
            Folder.Parent = ReplicatedStorage
        end)
        afterEach(function() -- line: 958
            -- upvalues: Folder (ref)
            Folder:Destroy()
            Folder = nil
        end)
        it("should not allow re-entrancy in updateChildren", function() -- line: 963
            -- upvalues: Folder (ref), Component (copy), createElement (copy), Event (copy), v1 (copy)
            local ChildComponent = Component:extend("ChildComponent")

            function ChildComponent.init(p15) -- line: 966
                p15:setState({
                    firstTime = true
                })
            end

            local v94

            function ChildComponent.render(p16) -- line: 974
                -- upvalues: createElement (copy)
                if p16.state.firstTime then
                    return createElement("Frame")
                end

                return createElement("TextLabel")
            end

            function ChildComponent.didMount(p17) -- line: 982
                -- upvalues: v94 (ref)
                v94 = coroutine.create(function() -- line: 983
                    -- upvalues: p17 (copy)
                    p17:setState({
                        firstTime = false
                    })
                end)
            end

            local ParentComponent = Component:extend("ParentComponent")

            function ParentComponent.init(p18) -- line: 992
                p18:setState({
                    count = 1
                })

                p18.childAdded = function() -- line: 997
                    -- upvalues: p18 (copy)
                    p18:setState({
                        count = p18.state.count + 1
                    })
                end
            end

            function ParentComponent.render(p19) -- line: 1004
                -- upvalues: ChildComponent (copy), createElement (copy), Event (copy)
                return createElement("Frame", {
                    [Event.ChildAdded] = p19.childAdded
                }, {
                    ChildComponent = createElement(ChildComponent, {
                        count = p19.state.count
                    })
                })
            end

            local ScreenGui = Instance.new("ScreenGui")

            ScreenGui.Parent = Folder

            local v95 = createElement(ParentComponent)
            local v96 = v1.mountVirtualNode(v95, ScreenGui, "Some Key")

            coroutine.resume(v94)
            expect(#ScreenGui:GetChildren()).to.equal(1)

            local v97 = ScreenGui:GetChildren()[1]

            expect(#v97:GetChildren()).to.equal(1)
            v1.unmountVirtualNode(v96)
        end)
        it("should not allow re-entrancy in updateChildren even with callbacks", function() -- line: 1033
            -- upvalues: Folder (ref), Component (copy), createElement (copy), v1 (copy)
            local LowestComponent = Component:extend("LowestComponent")

            function LowestComponent.render(_) -- line: 1036
                -- upvalues: createElement (copy)
                return createElement("Frame")
            end

            function LowestComponent.didMount(p21) -- line: 1040
                p21.props.onDidMountCallback()
            end

            local ChildComponent = Component:extend("ChildComponent")

            function ChildComponent.init(p22) -- line: 1046
                p22:setState({
                    firstTime = true
                })
            end

            local v98

            function ChildComponent.render(p23) -- line: 1054
                -- upvalues: LowestComponent (copy), createElement (copy)
                if p23.state.firstTime then
                    return createElement("Frame")
                end

                return createElement(LowestComponent, {
                    onDidMountCallback = p23.props.onDidMountCallback
                })
            end

            function ChildComponent.didMount(p24) -- line: 1064
                -- upvalues: v98 (ref)
                v98 = coroutine.create(function() -- line: 1065
                    -- upvalues: p24 (copy)
                    p24:setState({
                        firstTime = false
                    })
                end)
            end

            local ParentComponent = Component:extend("ParentComponent")
            local n1 = 0

            function ParentComponent.init(p25) -- line: 1076
                -- upvalues: n1 (ref)
                p25:setState({
                    count = 1
                })

                p25.onDidMountCallback = function() -- line: 1081
                    -- upvalues: p25 (copy), n1 (ref)
                    n1 += 1

                    if p25.state.count < 5 then
                        p25:setState({
                            count = p25.state.count + 1
                        })
                    end
                end
            end

            function ParentComponent.render(p26) -- line: 1091
                -- upvalues: ChildComponent (copy), createElement (copy)
                return createElement("Frame", {}, {
                    ChildComponent = createElement(ChildComponent, {
                        count = p26.state.count,
                        onDidMountCallback = p26.onDidMountCallback
                    })
                })
            end

            local ScreenGui = Instance.new("ScreenGui")

            ScreenGui.Parent = Folder

            local v99 = createElement(ParentComponent)
            local v100 = v1.mountVirtualNode(v99, ScreenGui, "Some Key")

            coroutine.resume(v98)
            expect(#ScreenGui:GetChildren()).to.equal(1)

            local v101 = ScreenGui:GetChildren()[1]

            expect(#v101:GetChildren()).to.equal(1)
            expect(n1 <= 2).to.equal(true)
            v1.unmountVirtualNode(v100)
        end)
        it("should never call unmount twice in the case of update children re-rentrancy", function() -- line: 1123
            -- upvalues: Folder (ref), Component (copy), createElement (copy), v1 (copy)
            local t8 = {}

            local function addUnmount(p27) -- line: 1126
                -- upvalues: t8 (copy)
                t8[p27] += 1
            end

            local function addInit(p28) -- line: 1130
                -- upvalues: t8 (copy)
                t8[p28] = 0
            end

            local LowestComponent = Component:extend("LowestComponent")

            function LowestComponent.init(p29) -- line: 1135
                -- upvalues: t8 (copy)
                t8[tostring(p29)] = 0
            end

            function LowestComponent.render(_) -- line: 1139
                -- upvalues: createElement (copy)
                return createElement("Frame")
            end

            function LowestComponent.didMount(p31) -- line: 1143
                p31.props.onDidMountCallback()
            end

            function LowestComponent.willUnmount(p32) -- line: 1147
                -- upvalues: t8 (copy)
                t8[tostring(p32)] += 1
            end

            local FirstComponent = Component:extend("FirstComponent")

            function FirstComponent.init(p33) -- line: 1152
                -- upvalues: t8 (copy)
                t8[tostring(p33)] = 0
            end

            function FirstComponent.render(_) -- line: 1156
                -- upvalues: createElement (copy)
                return createElement("TextLabel")
            end

            function FirstComponent.willUnmount(p35) -- line: 1160
                -- upvalues: t8 (copy)
                t8[tostring(p35)] += 1
            end

            local ChildComponent = Component:extend("ChildComponent")

            function ChildComponent.init(p36) -- line: 1166
                -- upvalues: t8 (copy)
                t8[tostring(p36)] = 0
                p36:setState({
                    firstTime = true
                })
            end

            local v107

            function ChildComponent.render(p37) -- line: 1176
                -- upvalues: LowestComponent (copy), FirstComponent (copy), createElement (copy)
                if p37.state.firstTime then
                    return createElement(FirstComponent)
                end

                return createElement(LowestComponent, {
                    onDidMountCallback = p37.props.onDidMountCallback
                })
            end

            function ChildComponent.didMount(p38) -- line: 1186
                -- upvalues: v107 (ref)
                v107 = coroutine.create(function() -- line: 1187
                    -- upvalues: p38 (copy)
                    p38:setState({
                        firstTime = false
                    })
                end)
            end

            function ChildComponent.willUnmount(p39) -- line: 1194
                -- upvalues: t8 (copy)
                t8[tostring(p39)] += 1
            end

            local ParentComponent = Component:extend("ParentComponent")
            local n2 = 0

            function ParentComponent.init(p40) -- line: 1202
                -- upvalues: n2 (ref)
                p40:setState({
                    count = 1
                })

                p40.onDidMountCallback = function() -- line: 1207
                    -- upvalues: p40 (copy), n2 (ref)
                    n2 += 1

                    if p40.state.count < 5 then
                        p40:setState({
                            count = p40.state.count + 1
                        })
                    end
                end
            end

            function ParentComponent.render(p41) -- line: 1217
                -- upvalues: ChildComponent (copy), createElement (copy)
                return createElement("Frame", {}, {
                    ChildComponent = createElement(ChildComponent, {
                        count = p41.state.count,
                        onDidMountCallback = p41.onDidMountCallback
                    })
                })
            end

            local ScreenGui = Instance.new("ScreenGui")

            ScreenGui.Parent = Folder

            local v109 = createElement(ParentComponent)
            local v110 = v1.mountVirtualNode(v109, ScreenGui, "Some Key")

            coroutine.resume(v107)
            expect(#ScreenGui:GetChildren()).to.equal(1)

            local v111 = ScreenGui:GetChildren()[1]

            expect(#v111:GetChildren()).to.equal(1)
            expect(n2 <= 2).to.equal(true)
            v1.unmountVirtualNode(v110)

            for _, v112 in pairs(t8) do
                expect(v112).to.equal(1)
            end
        end)
        it("should never unmount a node unnecesarily in the case of re-rentry", function() -- line: 1253
            -- upvalues: Folder (ref), Component (copy), createElement (copy), v1 (copy)
            local LowestComponent = Component:extend("LowestComponent")

            function LowestComponent.render(_) -- line: 1255
                -- upvalues: createElement (copy)
                return createElement("Frame")
            end

            function LowestComponent.didUpdate(p43, p44, _) -- line: 1259
                if p44.firstTime and not p43.props.firstTime then
                    p43.props.onChangedCallback()
                end
            end

            local ChildComponent = Component:extend("ChildComponent")

            function ChildComponent.init(p46) -- line: 1267
                p46:setState({
                    firstTime = true
                })
            end

            local v113

            function ChildComponent.render(p47) -- line: 1275
                -- upvalues: LowestComponent (copy), createElement (copy)
                return createElement(LowestComponent, {
                    firstTime = p47.state.firstTime,
                    onChangedCallback = p47.props.onChangedCallback
                })
            end

            function ChildComponent.didMount(p48) -- line: 1282
                -- upvalues: v113 (ref)
                v113 = coroutine.create(function() -- line: 1283
                    -- upvalues: p48 (copy)
                    p48:setState({
                        firstTime = false
                    })
                end)
            end

            local ParentComponent = Component:extend("ParentComponent")
            local n3 = 0

            function ParentComponent.init(p49) -- line: 1294
                -- upvalues: n3 (ref)
                p49:setState({
                    count = 1
                })

                p49.onChangedCallback = function() -- line: 1299
                    -- upvalues: p49 (copy), n3 (ref)
                    n3 += 1

                    if p49.state.count < 5 then
                        p49:setState({
                            count = p49.state.count + 1
                        })
                    end
                end
            end

            function ParentComponent.render(p50) -- line: 1309
                -- upvalues: ChildComponent (copy), createElement (copy)
                return createElement("Frame", {}, {
                    ChildComponent = createElement(ChildComponent, {
                        count = p50.state.count,
                        onChangedCallback = p50.onChangedCallback
                    })
                })
            end

            local ScreenGui = Instance.new("ScreenGui")

            ScreenGui.Parent = Folder

            local v114 = createElement(ParentComponent)
            local v115 = v1.mountVirtualNode(v114, ScreenGui, "Some Key")

            coroutine.resume(v113)
            expect(#ScreenGui:GetChildren()).to.equal(1)

            local v116 = ScreenGui:GetChildren()[1]

            expect(#v116:GetChildren()).to.equal(1)
            expect(n3).to.equal(1)
            v1.unmountVirtualNode(v115)
        end)
    end)
end
