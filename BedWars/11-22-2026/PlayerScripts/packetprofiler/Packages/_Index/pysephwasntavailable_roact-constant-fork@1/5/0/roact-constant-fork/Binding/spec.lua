-- https://lua.expert

return function() -- line: 1
    local createSpy = require(script.Parent.createSpy)
    local Type = require(script.Parent.Type)
    local GlobalConfig = require(script.Parent.GlobalConfig)
    local Binding = require(script.Parent.Binding)

    describe("Binding.create", function() -- line: 8
        -- upvalues: Type (copy), Binding (copy)
        it("should return a Binding object and an update function", function() -- line: 9
            -- upvalues: Type (copy), Binding (copy)
            local v1, v2 = Binding.create(1)

            expect(Type.of(v1)).to.equal(Type.Binding)
            expect((typeof(v2))).to.equal("function")
        end)
        it("should support tostring on bindings", function() -- line: 16
            -- upvalues: Binding (copy)
            local v3, v4 = Binding.create(1)

            expect((tostring(v3))).to.equal("RoactBinding(1)")
            v4("foo")
            expect((tostring(v3))).to.equal("RoactBinding(foo)")
        end)
    end)
    describe("Binding object", function() -- line: 25
        -- upvalues: createSpy (copy), Binding (copy)
        it("should provide a getter and setter", function() -- line: 26
            -- upvalues: Binding (copy)
            local v5, v6 = Binding.create(1)

            expect(v5:getValue()).to.equal(1)
            v6(3)
            expect(v5:getValue()).to.equal(3)
        end)
        it("should let users subscribe and unsubscribe to its updates", function() -- line: 36
            -- upvalues: createSpy (copy), Binding (copy)
            local v7, v8 = Binding.create(1)
            local v9 = createSpy()
            local v10 = Binding.subscribe(v7, v9.value)

            expect(v9.callCount).to.equal(0)
            v8(2)
            expect(v9.callCount).to.equal(1)
            v9:assertCalledWith(2)
            v10()
            v8(3)
            expect(v9.callCount).to.equal(1)
        end)
    end)
    describe("Mapped bindings", function() -- line: 56
        -- upvalues: createSpy (copy), Binding (copy)
        it("should be composable", function() -- line: 57
            -- upvalues: Binding (copy)
            local hi, hi2 = Binding.create("hi")
            local v11 = hi:map(string.len)
            local v12 = v11:map(function(p1) -- line: 61
                return p1 % 2 == 0
            end)

            expect(hi:getValue()).to.equal("hi")
            expect(v11:getValue()).to.equal(2)
            expect(v12:getValue()).to.equal(true)
            hi2("sup")
            expect(hi:getValue()).to.equal("sup")
            expect(v11:getValue()).to.equal(3)
            expect(v12:getValue()).to.equal(false)
        end)
        it("should cascade updates when subscribed", function() -- line: 76
            -- upvalues: createSpy (copy), Binding (copy)
            local hi, hi2 = Binding.create("hi")
            local v13 = createSpy()
            local v14 = Binding.subscribe(hi, v13.value)
            local v15 = hi:map(string.len)
            local v16 = createSpy()
            local v17 = Binding.subscribe(v15, v16.value)
            local v18 = v15:map(function(p2) -- line: 90
                return p2 % 2 == 0
            end)
            local v19 = createSpy()
            local v20 = Binding.subscribe(v18, v19.value)

            expect(v13.callCount).to.equal(0)
            expect(v16.callCount).to.equal(0)
            expect(v19.callCount).to.equal(0)
            hi2("nice")
            expect(v13.callCount).to.equal(1)
            v13:assertCalledWith("nice")
            expect(v16.callCount).to.equal(1)
            v16:assertCalledWith(4)
            expect(v19.callCount).to.equal(1)
            v19:assertCalledWith(true)
            v14()
            v17()
            v20()
            hi2("goodbye")
            expect(v13.callCount).to.equal(1)
            expect(v19.callCount).to.equal(1)
            expect(v16.callCount).to.equal(1)
        end)
        it("should throw when updated directly", function() -- line: 123
            -- upvalues: Binding (copy)
            local v21 = Binding.create(1):map(function(p3) -- line: 125
                return p3
            end)

            expect(function() -- line: 129
                -- upvalues: v21 (copy), Binding (copy)
                Binding.update(v21, 5)
            end).to.throw()
        end)
    end)
    describe("Binding.join", function() -- line: 135
        -- upvalues: createSpy (copy), GlobalConfig (copy), Binding (copy)
        it("should have getValue", function() -- line: 136
            -- upvalues: Binding (copy)
            local v22 = Binding.create(1)
            local v23 = Binding.create(2)
            local v24 = Binding.create(3)
            local v25 = Binding.join({
                v22,
                v23,
                foo = v24
            }):getValue()

            expect(v25).to.be.a("table")
            expect(v25[1]).to.equal(1)
            expect(v25[2]).to.equal(2)
            expect(v25.foo).to.equal(3)
        end)
        it("should update when any one of the subscribed bindings updates", function() -- line: 154
            -- upvalues: createSpy (copy), Binding (copy)
            local v26, v27 = Binding.create(1)
            local v28, v29 = Binding.create(2)
            local v30, v31 = Binding.create(3)
            local v32 = Binding.join({
                v26,
                v28,
                foo = v30
            })
            local v33 = createSpy()

            Binding.subscribe(v32, v33.value)
            expect(v33.callCount).to.equal(0)
            v27(3)
            expect(v33.callCount).to.equal(1)

            local value = v33:captureValues("value")

            expect(value.value).to.be.a("table")
            expect(value.value[1]).to.equal(3)
            expect(value.value[2]).to.equal(2)
            expect(value.value.foo).to.equal(3)
            v29(4)
            expect(v33.callCount).to.equal(2)

            local value2 = v33:captureValues("value")

            expect(value2.value).to.be.a("table")
            expect(value2.value[1]).to.equal(3)
            expect(value2.value[2]).to.equal(4)
            expect(value2.value.foo).to.equal(3)
            v31(8)
            expect(v33.callCount).to.equal(3)

            local value3 = v33:captureValues("value")

            expect(value3.value).to.be.a("table")
            expect(value3.value[1]).to.equal(3)
            expect(value3.value[2]).to.equal(4)
            expect(value3.value.foo).to.equal(8)
        end)
        it("should disconnect from all upstream bindings", function() -- line: 198
            -- upvalues: createSpy (copy), Binding (copy)
            local v34, v35 = Binding.create(1)
            local v36, v37 = Binding.create(2)
            local v38 = Binding.join({ v34, v36 })
            local v39 = createSpy()
            local v40 = Binding.subscribe(v38, v39.value)

            expect(v39.callCount).to.equal(0)
            v35(3)
            expect(v39.callCount).to.equal(1)
            v37(3)
            expect(v39.callCount).to.equal(2)
            v40()
            v35(4)
            expect(v39.callCount).to.equal(2)
            v37(2)
            expect(v39.callCount).to.equal(2)

            local v41 = v38:getValue()

            expect(v41[1]).to.equal(4)
            expect(v41[2]).to.equal(2)
        end)
        it("should be okay with calling disconnect multiple times", function() -- line: 227
            -- upvalues: Binding (copy)
            local v42 = Binding.join({})
            local v43 = Binding.subscribe(v42, function() -- line: 230
            end)

            v43()
            v43()
        end)
        it("should throw if updated directly", function() -- line: 236
            -- upvalues: Binding (copy)
            local v44 = Binding.join({})

            expect(function() -- line: 239
                -- upvalues: v44 (copy), Binding (copy)
                Binding.update(v44, 0)
            end)
        end)
        it("should throw when a non-table value is passed", function() -- line: 244
            -- upvalues: GlobalConfig (copy), Binding (copy)
            GlobalConfig.scoped({
                typeChecks = true
            }, function() -- line: 247
                -- upvalues: Binding (copy)
                expect(function() -- line: 248
                    -- upvalues: Binding (copy)
                    Binding.join("hi")
                end).to.throw()
            end)
        end)
        it("should throw when a non-binding value is passed via table", function() -- line: 254
            -- upvalues: GlobalConfig (copy), Binding (copy)
            GlobalConfig.scoped({
                typeChecks = true
            }, function() -- line: 257
                -- upvalues: Binding (copy)
                expect(function() -- line: 258
                    -- upvalues: Binding (copy)
                    local v45 = Binding.create(123)

                    Binding.join({ v45, "abcde" })
                end).to.throw()
            end)
        end)
    end)
end
