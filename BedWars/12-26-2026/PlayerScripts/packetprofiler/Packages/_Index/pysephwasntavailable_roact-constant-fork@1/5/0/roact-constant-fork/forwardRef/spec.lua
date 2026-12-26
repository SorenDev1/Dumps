-- https://lua.expert

return function() -- line: 4
    local assign = require(script.Parent.assign)
    local createElement = require(script.Parent.createElement)
    local createRef = require(script.Parent.createRef)
    local forwardRef = require(script.Parent.forwardRef)
    local createReconciler = require(script.Parent.createReconciler)
    local Component = require(script.Parent.Component)
    local GlobalConfig = require(script.Parent.GlobalConfig)
    local Ref = require(script.Parent.PropMarkers.Ref)
    local v1 = createReconciler(require(script.Parent.RobloxRenderer))

    it("should update refs when switching between children", function() -- line: 18
        -- upvalues: assign (copy), createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local function FunctionComponent(p1) -- line: 19
            -- upvalues: createElement (copy), Ref (copy)
            local forwardedRef = p1.forwardedRef
            local forwardedRef2

            if not p1.setRefOnDiv then
                forwardedRef, forwardedRef2 = nil, forwardedRef
            end

            return createElement("Frame", nil, {
                First = createElement("Frame", {
                    [Ref] = forwardedRef
                }, {
                    Child = createElement("TextLabel", {
                        Text = "First"
                    })
                }),
                Second = createElement("ScrollingFrame", {
                    [Ref] = forwardedRef2
                }, {
                    Child = createElement("TextLabel", {
                        Text = "Second"
                    })
                })
            })
        end

        local v2 = forwardRef(function(p2, p3) -- line: 48
            -- upvalues: FunctionComponent (copy), assign (copy), createElement (copy)
            return createElement(FunctionComponent, assign({}, p2, {
                forwardedRef = p3
            }))
        end)
        local v3 = createRef()
        local v4 = createElement(v2, {
            [Ref] = v3,
            setRefOnDiv = true
        })
        local v5 = v1.mountVirtualTree(v4, nil, "switch refs")

        expect(v3.current.ClassName).to.equal("Frame")
        v1.unmountVirtualTree(v5)

        local v6 = createElement(v2, {
            [Ref] = v3,
            setRefOnDiv = false
        })
        local v7 = v1.mountVirtualTree(v6, nil, "switch refs")

        expect(v3.current.ClassName).to.equal("ScrollingFrame")
        v1.unmountVirtualTree(v7)
    end)
    it("should support rendering nil", function() -- line: 71
        -- upvalues: createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local v8 = forwardRef(function(_, _) -- line: 72
            return nil
        end)
        local v9 = createRef()
        local v10 = createElement(v8, {
            [Ref] = v9
        })
        local v11 = v1.mountVirtualTree(v10, nil, "nil ref")

        expect(v9.current).to.equal(nil)
        v1.unmountVirtualTree(v11)
    end)
    it("should support rendering nil for multiple children", function() -- line: 84
        -- upvalues: createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local v12 = forwardRef(function(_, _) -- line: 85
            return nil
        end)
        local v13 = createRef()
        local v14 = createElement("Frame", nil, {
            NoRef1 = createElement("Frame"),
            WithRef = createElement(v12, {
                [Ref] = v13
            }),
            NoRef2 = createElement("Frame")
        })
        local v15 = v1.mountVirtualTree(v14, nil, "multiple children nil ref")

        expect(v13.current).to.equal(nil)
        v1.unmountVirtualTree(v15)
    end)
    itSKIP("should support defaultProps", function() -- line: 103
        -- upvalues: assign (copy), createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local function FunctionComponent(p8) -- line: 104
            -- upvalues: createElement (copy), Ref (copy)
            local forwardedRef, optional, required = p8.forwardedRef, p8.optional, p8.required

            return createElement("Frame", {
                [Ref] = forwardedRef
            }, {
                OptionalChild = optional,
                RequiredChild = required
            })
        end

        local v16 = forwardRef(function(p9, p10) -- line: 116
            -- upvalues: FunctionComponent (copy), assign (copy), createElement (copy)
            return createElement(FunctionComponent, assign({}, p9, {
                forwardedRef = p10
            }))
        end)

        v16.defaultProps = {
            optional = createElement("TextLabel")
        }

        local v17 = createRef()
        local v18 = createElement(v16, {
            [Ref] = v17,
            optional = createElement("Frame"),
            required = createElement("ScrollingFrame")
        })
        local v19 = v1.mountVirtualTree(v18, nil, "with optional")

        expect(v17.current:FindFirstChild("OptionalChild").ClassName).to.equal("Frame")
        expect(v17.current:FindFirstChild("RequiredChild").ClassName).to.equal("ScrollingFrame")
        v1.unmountVirtualTree(v19)

        local v20 = createElement(v16, {
            [Ref] = v17,
            required = createElement("ScrollingFrame")
        })
        local v21 = v1.mountVirtualTree(v20, nil, "with default")

        expect(v17.current:FindFirstChild("OptionalChild").ClassName).to.equal("TextLabel")
        expect(v17.current:FindFirstChild("RequiredChild").ClassName).to.equal("ScrollingFrame")
        v1.unmountVirtualTree(v21)
    end)
    it("should error if not provided a callback when type checking is enabled", function() -- line: 153
        -- upvalues: forwardRef (copy), GlobalConfig (copy)
        GlobalConfig.scoped({
            typeChecks = true
        }, function() -- line: 156
            -- upvalues: forwardRef (copy)
            expect(function() -- line: 157
                -- upvalues: forwardRef (copy)
                forwardRef(nil)
            end).to.throw()
        end)
        GlobalConfig.scoped({
            typeChecks = true
        }, function() -- line: 164
            -- upvalues: forwardRef (copy)
            expect(function() -- line: 165
                -- upvalues: forwardRef (copy)
                forwardRef("foo")
            end).to.throw()
        end)
    end)
    it("should work without a ref to be forwarded", function() -- line: 171
        -- upvalues: assign (copy), createElement (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local function Child() -- line: 172
            return nil
        end

        local function Wrapper(p11) -- line: 176
            -- upvalues: Child (copy), assign (copy), createElement (copy), Ref (copy)
            return createElement(Child, assign({}, p11, {
                [Ref] = p11.forwardedRef
            }))
        end

        local v23 = createElement(forwardRef(function(p12, p13) -- line: 180
            -- upvalues: Wrapper (copy), assign (copy), createElement (copy)
            return createElement(Wrapper, assign({}, p12, {
                forwardedRef = p13
            }))
        end), {
            value = 123
        })
        local v24 = v1.mountVirtualTree(v23, nil, "nil ref")

        v1.unmountVirtualTree(v24)
    end)
    it("should forward a ref for a single child", function() -- line: 189
        -- upvalues: assign (copy), createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local value

        local function Child(p14) -- line: 191
            -- upvalues: value (ref), createElement (copy), Ref (copy)
            value = p14.value

            return createElement("Frame", {
                [Ref] = p14[Ref]
            })
        end

        local function Wrapper(p15) -- line: 198
            -- upvalues: Child (copy), assign (copy), createElement (copy), Ref (copy)
            return createElement(Child, assign({}, p15, {
                [Ref] = p15.forwardedRef
            }))
        end

        local v25 = forwardRef(function(p16, p17) -- line: 202
            -- upvalues: Wrapper (copy), assign (copy), createElement (copy)
            return createElement(Wrapper, assign({}, p16, {
                forwardedRef = p17
            }))
        end)
        local v26 = createRef()
        local v27 = createElement(v25, {
            [Ref] = v26,
            value = 123
        })
        local v28 = v1.mountVirtualTree(v27, nil, "single child ref")

        expect(value).to.equal(123)
        expect(v26.current.ClassName).to.equal("Frame")
        v1.unmountVirtualTree(v28)
    end)
    it("should forward a ref for multiple children", function() -- line: 215
        -- upvalues: assign (copy), createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local function Child(p18) -- line: 216
            -- upvalues: createElement (copy), Ref (copy)
            return createElement("Frame", {
                [Ref] = p18[Ref]
            })
        end

        local function Wrapper(p19) -- line: 222
            -- upvalues: Child (copy), assign (copy), createElement (copy), Ref (copy)
            return createElement(Child, assign({}, p19, {
                [Ref] = p19.forwardedRef
            }))
        end

        local v29 = forwardRef(function(p20, p21) -- line: 226
            -- upvalues: Wrapper (copy), assign (copy), createElement (copy)
            return createElement(Wrapper, assign({}, p20, {
                forwardedRef = p21
            }))
        end)
        local v30 = createRef()
        local v31 = createElement("Frame", nil, {
            NoRef1 = createElement("Frame"),
            WithRef = createElement(v29, {
                [Ref] = v30
            }),
            NoRef2 = createElement("Frame")
        })
        local v32 = v1.mountVirtualTree(v31, nil, "multi child ref")

        expect(v30.current.ClassName).to.equal("Frame")
        v1.unmountVirtualTree(v32)
    end)
    it("should maintain child instance and ref through updates", function() -- line: 242
        -- upvalues: assign (copy), createElement (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local value

        local function Child(p22) -- line: 244
            -- upvalues: value (ref), createElement (copy), Ref (copy)
            value = p22.value

            return createElement("Frame", {
                [Ref] = p22[Ref]
            })
        end

        local function Wrapper(p23) -- line: 251
            -- upvalues: Child (copy), assign (copy), createElement (copy), Ref (copy)
            return createElement(Child, assign({}, p23, {
                [Ref] = p23.forwardedRef
            }))
        end

        local v33 = forwardRef(function(p24, p25) -- line: 255
            -- upvalues: Wrapper (copy), assign (copy), createElement (copy)
            return createElement(Wrapper, assign({}, p24, {
                forwardedRef = p25
            }))
        end)
        local n1 = 0
        local v34

        local function v35(p26) -- line: 262
            -- upvalues: n1 (ref), v34 (ref)
            n1 += 1
            v34 = p26
        end

        local v36 = createElement(v33, {
            [Ref] = v35,
            value = 123
        })
        local v37 = v1.mountVirtualTree(v36, nil, "maintains instance")

        expect(value).to.equal(123)
        expect(v34.ClassName).to.equal("Frame")
        expect(n1).to.equal(1)

        local v38 = createElement(v33, {
            [Ref] = v35,
            value = 456
        })
        local v39 = v1.updateVirtualTree(v37, v38)

        expect(value).to.equal(456)
        expect(n1).to.equal(1)
        v1.unmountVirtualTree(v39)
    end)
    it("should not re-run the render callback on a deep setState", function() -- line: 282
        -- upvalues: assign (copy), createElement (copy), forwardRef (copy), Component (copy), Ref (copy), v1 (copy)
        local v40
        local t1 = {}
        local Inner = Component:extend("Inner")

        function Inner.render(p27) -- line: 287
            -- upvalues: v40 (ref), t1 (ref), createElement (copy), Ref (copy)
            table.insert(t1, "Inner")
            v40 = p27

            return createElement("Frame", {
                [Ref] = p27.props.forwardedRef
            })
        end

        local function Middle(p28) -- line: 293
            -- upvalues: t1 (ref), Inner (copy), createElement (copy)
            table.insert(t1, "Middle")

            return createElement(Inner, p28)
        end

        local v41 = forwardRef(function(p29, p30) -- line: 298
            -- upvalues: t1 (ref), Middle (copy), assign (copy), createElement (copy)
            table.insert(t1, "Forward")

            return createElement(Middle, assign({}, p29, {
                forwardedRef = p30
            }))
        end)

        local function App() -- line: 303
            -- upvalues: t1 (ref), v41 (copy), createElement (copy)
            table.insert(t1, "App")

            return createElement(v41)
        end

        local v42 = v1.mountVirtualTree(createElement(App), nil, "deep setState")

        expect(#t1).to.equal(4)
        expect(t1[1]).to.equal("App")
        expect(t1[2]).to.equal("Forward")
        expect(t1[3]).to.equal("Middle")
        expect(t1[4]).to.equal("Inner")
        t1 = {}

        local t6 = {}

        v40:setState(t6)
        expect(#t1).to.equal(1)
        expect(t1[1]).to.equal("Inner")
        v1.unmountVirtualTree(v42)
    end)
    it("should not include the ref in the forwarded props", function() -- line: 322
        -- upvalues: assign (copy), createElement (copy), createRef (copy), forwardRef (copy), Ref (copy), v1 (copy)
        local v43

        local function CaptureProps(p31) -- line: 324
            -- upvalues: v43 (ref), createElement (copy), Ref (copy)
            v43 = p31

            return createElement("Frame", {
                [Ref] = p31.forwardedRef
            })
        end

        local v44 = forwardRef(function(p32, p33) -- line: 329
            -- upvalues: CaptureProps (copy), assign (copy), createElement (copy)
            return createElement(CaptureProps, assign({}, p32, {
                forwardedRef = p33
            }))
        end)
        local v45 = createRef()
        local v46 = createElement(v44, {
            [Ref] = v45
        })
        local v47 = v1.mountVirtualTree(v46, nil, "no ref in props")

        expect(v43).to.be.ok()
        expect(v43.forwardedRef).to.equal(v45)
        expect(v43[Ref]).to.equal(nil)
        v1.unmountVirtualTree(v47)
    end)
end
