-- https://lua.expert

return function() -- line: 1
    local Type = require(script.Parent.Parent.Type)
    local Component = require(script.Parent.Parent.Component)

    it("should be extendable", function() -- line: 6
        -- upvalues: Type (copy), Component (copy)
        local v1 = Component:extend("The Senate")

        expect(v1).to.be.ok()
        expect(Type.of(v1)).to.equal(Type.StatefulComponentClass)
    end)
    it("should prevent extending a user component", function() -- line: 13
        -- upvalues: Component (copy)
        local Sheev = Component:extend("Sheev")

        expect(function() -- line: 16
            -- upvalues: Sheev (copy)
            Sheev:extend("Frank")
        end).to.throw()
    end)
    it("should use a given name", function() -- line: 21
        -- upvalues: Component (copy)
        local v2 = tostring((Component:extend("FooBar")))

        expect(v2).to.be.a("string")
        expect(v2:find("FooBar")).to.be.ok()
    end)
end
