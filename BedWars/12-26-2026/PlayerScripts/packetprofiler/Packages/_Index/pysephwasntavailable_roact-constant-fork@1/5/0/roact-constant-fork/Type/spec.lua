-- https://lua.expert

return function() -- line: 1
    local Type = require(script.Parent.Type)

    describe("of", function() -- line: 4
        -- upvalues: Type (copy)
        it("should return nil if the value is not a table", function() -- line: 5
            -- upvalues: Type (copy)
            expect(Type.of(1)).to.equal(nil)
            expect(Type.of(true)).to.equal(nil)
            expect(Type.of("test")).to.equal(nil)
            expect(Type.of(print)).to.equal(nil)
        end)
        it("should return nil if the table has no type", function() -- line: 12
            -- upvalues: Type (copy)
            expect(Type.of({})).to.equal(nil)
        end)
        it("should return the assigned type", function() -- line: 16
            -- upvalues: Type (copy)
            local t1 = {
                [Type] = Type.Element
            }

            expect(Type.of(t1)).to.equal(Type.Element)
        end)
    end)
end
