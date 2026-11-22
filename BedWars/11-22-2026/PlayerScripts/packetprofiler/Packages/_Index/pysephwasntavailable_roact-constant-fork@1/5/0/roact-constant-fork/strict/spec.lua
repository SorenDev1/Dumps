-- https://lua.expert

return function() -- line: 1
    local strict = require(script.Parent.strict)

    it("should error when getting a nonexistent key", function() -- line: 4
        -- upvalues: strict (copy)
        local v1 = strict({
            a = 1,
            b = 2
        })

        expect(function() -- line: 10
            -- upvalues: v1 (copy)
            return v1.c
        end).to.throw()
    end)
    it("should error when setting a nonexistent key", function() -- line: 15
        -- upvalues: strict (copy)
        local v2 = strict({
            a = 1,
            b = 2
        })

        expect(function() -- line: 21
            -- upvalues: v2 (copy)
            v2.c = 3
        end).to.throw()
    end)
end
