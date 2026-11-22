-- https://lua.expert

return function() -- line: 1
    local Symbol = require(script.Parent.Symbol)

    describe("named", function() -- line: 4
        -- upvalues: Symbol (copy)
        it("should give an opaque object", function() -- line: 5
            -- upvalues: Symbol (copy)
            local foo = Symbol.named("foo")

            expect(foo).to.be.a("userdata")
        end)
        it("should coerce to the given name", function() -- line: 11
            -- upvalues: Symbol (copy)
            local foo2 = tostring((Symbol.named("foo"))):find("foo")

            expect(foo2).to.be.ok()
        end)
        it("should be unique when constructed", function() -- line: 18
            -- upvalues: Symbol (copy)
            local abc = Symbol.named("abc")
            local abc2 = Symbol.named("abc")

            expect(abc).never.to.equal(abc2)
        end)
    end)
end
