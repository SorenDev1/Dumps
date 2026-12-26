-- https://lua.expert

return function() -- line: 1
    local ElementUtils = require(script.Parent.ElementUtils)
    local createElement = require(script.Parent.createElement)
    local createFragment = require(script.Parent.createFragment)
    local Type = require(script.Parent.Type)

    describe("iterateElements", function() -- line: 7
        -- upvalues: ElementUtils (copy), createElement (copy), Type (copy)
        it("should iterate once for a single child", function() -- line: 8
            -- upvalues: ElementUtils (copy), createElement (copy)
            local TextLabel = createElement("TextLabel")
            local v1 = ElementUtils.iterateElements(TextLabel)
            local v2, v3 = v1()

            expect(v2).to.equal(ElementUtils.UseParentKey)
            expect(v3).to.equal(TextLabel)

            local v4 = v1()

            expect(v4).to.equal(nil)
        end)
        it("should iterate over tables", function() -- line: 20
            -- upvalues: ElementUtils (copy), createElement (copy), Type (copy)
            local t1 = {
                a = createElement("TextLabel"),
                b = createElement("TextLabel")
            }
            local t2 = {}
            local n1 = 0

            for v5, v6 in ElementUtils.iterateElements(t1) do
                expect((typeof(v5))).to.equal("string")
                expect(Type.of(v6)).to.equal(Type.Element)
                t2[v6] = v5
                n1 += 1
            end

            expect(n1).to.equal(2)
            expect(t2[t1.a]).to.equal("a")
            expect(t2[t1.b]).to.equal("b")
        end)
        it("should return a zero-element iterator for booleans", function() -- line: 41
            -- upvalues: ElementUtils (copy)
            local v7 = ElementUtils.iterateElements(false)

            expect(v7()).to.equal(nil)
        end)
        it("should return a zero-element iterator for nil", function() -- line: 46
            -- upvalues: ElementUtils (copy)
            local v8 = ElementUtils.iterateElements(nil)

            expect(v8()).to.equal(nil)
        end)
        it("should throw if given an illegal value", function() -- line: 51
            -- upvalues: ElementUtils (copy)
            expect(function() -- line: 52
                -- upvalues: ElementUtils (copy)
                ElementUtils.iterateElements(1)
            end).to.throw()
        end)
    end)
    describe("getElementByKey", function() -- line: 58
        -- upvalues: ElementUtils (copy), createElement (copy), createFragment (copy)
        it("should return nil for booleans", function() -- line: 59
            -- upvalues: ElementUtils (copy)
            expect(ElementUtils.getElementByKey(true, "test")).to.equal(nil)
        end)
        it("should return nil for nil", function() -- line: 63
            -- upvalues: ElementUtils (copy)
            expect(ElementUtils.getElementByKey(nil, "test")).to.equal(nil)
        end)
        describe("single elements", function() -- line: 67
            -- upvalues: ElementUtils (copy), createElement (copy)
            local TextLabel = createElement("TextLabel")

            it("should return the element if the key is UseParentKey", function() -- line: 70
                -- upvalues: TextLabel (copy), ElementUtils (copy)
                expect(ElementUtils.getElementByKey(TextLabel, ElementUtils.UseParentKey)).to.equal(TextLabel)
            end)
            it("should return nil if the key is not UseParentKey", function() -- line: 74
                -- upvalues: TextLabel (copy), ElementUtils (copy)
                expect(ElementUtils.getElementByKey(TextLabel, "test")).to.equal(nil)
            end)
        end)
        it("should return the corresponding element from a table", function() -- line: 79
            -- upvalues: ElementUtils (copy), createElement (copy)
            local t3 = {
                a = createElement("TextLabel"),
                b = createElement("TextLabel")
            }

            expect(ElementUtils.getElementByKey(t3, "a")).to.equal(t3.a)
            expect(ElementUtils.getElementByKey(t3, "b")).to.equal(t3.b)
        end)
        it("should return nil if the key does not exist", function() -- line: 89
            -- upvalues: ElementUtils (copy), createFragment (copy)
            local v9 = createFragment({})

            expect(ElementUtils.getElementByKey(v9, "a")).to.equal(nil)
        end)
    end)
end
