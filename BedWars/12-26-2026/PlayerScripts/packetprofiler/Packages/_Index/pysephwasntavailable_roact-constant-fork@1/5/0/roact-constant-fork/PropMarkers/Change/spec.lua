-- https://lua.expert

return function() -- line: 1
    local Type = require(script.Parent.Parent.Type)
    local Change = require(script.Parent.Change)

    it("should yield change listener objects when indexed", function() -- line: 6
        -- upvalues: Type (copy), Change (copy)
        expect(Type.of(Change.Text)).to.equal(Type.HostChangeEvent)
        expect(Type.of(Change.Selected)).to.equal(Type.HostChangeEvent)
    end)
    it("should yield the same object when indexed again", function() -- line: 11
        -- upvalues: Change (copy)
        local Text, Text2, Selected = Change.Text, Change.Text, Change.Selected

        expect(Text).to.equal(Text2)
        expect(Text).never.to.equal(Selected)
    end)
end
