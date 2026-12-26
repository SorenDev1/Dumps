-- https://lua.expert

return function() -- line: 1
    local Type = require(script.Parent.Parent.Type)
    local Event = require(script.Parent.Event)

    it("should yield event objects when indexed", function() -- line: 6
        -- upvalues: Type (copy), Event (copy)
        expect(Type.of(Event.MouseButton1Click)).to.equal(Type.HostEvent)
        expect(Type.of(Event.Touched)).to.equal(Type.HostEvent)
    end)
    it("should yield the same object when indexed again", function() -- line: 11
        -- upvalues: Event (copy)
        local MouseButton1Click, MouseButton1Click2, Touched = Event.MouseButton1Click, Event.MouseButton1Click, Event.Touched

        expect(MouseButton1Click).to.equal(MouseButton1Click2)
        expect(MouseButton1Click).never.to.equal(Touched)
    end)
end
