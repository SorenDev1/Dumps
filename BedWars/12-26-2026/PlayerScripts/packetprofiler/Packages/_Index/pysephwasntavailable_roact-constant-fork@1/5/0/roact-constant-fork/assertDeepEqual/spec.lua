-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.assertDeepEqual)

    it("should fail with a message when args are not equal", function() -- line: 4
        -- upvalues: assertDeepEqual (copy)
        local ok, result = pcall(assertDeepEqual, 1, 2)

        expect(ok).to.equal(false)
        expect(result:find("first ~= second")).to.be.ok()

        local t1 = {
            foo = 1
        }
        local t2 = {
            foo = 2
        }
        local ok2, result2 = pcall(assertDeepEqual, t1, t2)

        expect(ok2).to.equal(false)
        expect(result2:find("first%[foo%] ~= second%[foo%]")).to.be.ok()
    end)
    it("should compare non-table values using standard '==' equality", function() -- line: 20
        -- upvalues: assertDeepEqual (copy)
        assertDeepEqual(1, 1)
        assertDeepEqual("hello", "hello")
        assertDeepEqual(nil, nil)

        local function v1() -- line: 25
        end

        assertDeepEqual(v1, v1)
        assertDeepEqual({
            foo = v1
        }, {
            foo = v1
        })
    end)
    it("should fail when types differ", function() -- line: 40
        -- upvalues: assertDeepEqual (copy)
        local ok, result = pcall(assertDeepEqual, 1, "1")

        expect(ok).to.equal(false)
        expect(result:find("first is of type number, but second is of type string")).to.be.ok()
    end)
    it("should compare (and report about) nested tables", function() -- line: 47
        -- upvalues: assertDeepEqual (copy)
        local t3 = {
            foo = "bar",
            nested = {
                foo = 1,
                bar = 2
            }
        }

        assertDeepEqual(t3, {
            foo = "bar",
            nested = {
                foo = 1,
                bar = 2
            }
        })

        local t4 = {
            foo = "bar",
            nested = {
                foo = 1,
                bar = 3
            }
        }
        local ok, result = pcall(assertDeepEqual, t3, t4)

        expect(ok).to.equal(false)
        expect(result:find("first%[nested%]%[bar%] ~= second%[nested%]%[bar%]")).to.be.ok()
    end)
    it("should be commutative", function() -- line: 79
        -- upvalues: assertDeepEqual (copy)
        local t5 = {
            foo = "bar",
            hello = "world"
        }
        local t6 = {
            foo = "bar",
            hello = "world"
        }

        assertDeepEqual(t5, t6)
        assertDeepEqual(t6, t5)

        local t7 = {
            foo = "bar"
        }

        expect(function() -- line: 96
            -- upvalues: t5 (copy), t7 (copy), assertDeepEqual (copy)
            assertDeepEqual(t5, t7)
        end).to.throw()
        expect(function() -- line: 99
            -- upvalues: t5 (copy), t7 (copy), assertDeepEqual (copy)
            assertDeepEqual(t7, t5)
        end).to.throw()
    end)
end
