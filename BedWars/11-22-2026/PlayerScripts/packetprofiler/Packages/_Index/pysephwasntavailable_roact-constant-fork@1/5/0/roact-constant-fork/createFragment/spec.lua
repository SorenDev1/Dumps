-- https://lua.expert

return function() -- line: 1
    local ElementKind = require(script.Parent.ElementKind)
    local Type = require(script.Parent.Type)
    local createFragment = require(script.Parent.createFragment)

    it("should create new primitive elements", function() -- line: 7
        -- upvalues: ElementKind (copy), Type (copy), createFragment (copy)
        local v1 = createFragment({})

        expect(v1).to.be.ok()
        expect(Type.of(v1)).to.equal(Type.Element)
        expect(ElementKind.of(v1)).to.equal(ElementKind.Fragment)
    end)
    it("should accept children", function() -- line: 15
        -- upvalues: createFragment (copy)
        local v2 = createFragment({})
        local v3 = createFragment({
            key = v2
        })

        expect(v3.elements.key).to.equal(v2)
    end)
end
