-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.createElement)
    local oneChild = require(script.Parent.oneChild)

    it("should get zero children from a table", function() -- line: 6
        -- upvalues: oneChild (copy)
        local t1 = {}

        expect(oneChild(t1)).to.equal(nil)
    end)
    it("should get exactly one child", function() -- line: 12
        -- upvalues: createElement (copy), oneChild (copy)
        local Frame = createElement("Frame")
        local t2 = {
            foo = Frame
        }

        expect(oneChild(t2)).to.equal(Frame)
    end)
    it("should error with more than one child", function() -- line: 21
        -- upvalues: createElement (copy), oneChild (copy)
        local t3 = {
            a = createElement("Frame"),
            b = createElement("Frame")
        }

        expect(function() -- line: 27
            -- upvalues: t3 (copy), oneChild (copy)
            oneChild(t3)
        end).to.throw()
    end)
    it("should handle being passed nil", function() -- line: 32
        -- upvalues: oneChild (copy)
        expect(oneChild(nil)).to.equal(nil)
    end)
end
