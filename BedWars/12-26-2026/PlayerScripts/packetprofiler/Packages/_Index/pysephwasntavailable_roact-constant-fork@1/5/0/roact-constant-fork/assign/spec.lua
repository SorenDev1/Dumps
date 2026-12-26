-- https://lua.expert

return function() -- line: 1
    local None = require(script.Parent.None)
    local assign = require(script.Parent.assign)

    it("should accept zero additional tables", function() -- line: 6
        -- upvalues: assign (copy)
        local t1 = {}
        local v1 = assign(t1)

        expect(t1).to.equal(v1)
    end)
    it("should merge multiple tables onto the given target table", function() -- line: 13
        -- upvalues: assign (copy)
        local t2 = {
            a = 5,
            b = 6
        }
        local t3 = {
            b = 7,
            c = 8
        }
        local t4 = {
            b = 8
        }

        assign(t2, t3, t4)
        expect(t2.a).to.equal(5)
        expect(t2.b).to.equal(t4.b)
        expect(t2.c).to.equal(t3.c)
    end)
    it("should remove keys if specified as None", function() -- line: 35
        -- upvalues: None (copy), assign (copy)
        local t5 = {
            foo = 2,
            bar = 3
        }

        assign(t5, {
            foo = None
        })
        expect(t5.foo).to.equal(nil)
        expect(t5.bar).to.equal(3)
    end)
    it("should re-add keys if specified after None", function() -- line: 51
        -- upvalues: None (copy), assign (copy)
        local t6 = {
            foo = 2
        }
        local t7 = {
            foo = None
        }
        local t8 = {
            foo = 3
        }

        assign(t6, t7, t8)
        expect(t6.foo).to.equal(t8.foo)
    end)
end
