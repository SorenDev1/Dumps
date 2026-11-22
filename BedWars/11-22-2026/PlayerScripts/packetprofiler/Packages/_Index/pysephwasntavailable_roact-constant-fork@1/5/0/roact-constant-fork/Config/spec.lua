-- https://lua.expert

return function() -- line: 1
    local Config = require(script.Parent.Config)

    it("should accept valid configuration", function() -- line: 4
        -- upvalues: Config (copy)
        local v1 = Config.new()
        local v2 = v1.get()

        expect(v2.elementTracing).to.equal(false)
        v1.set({
            elementTracing = true
        })
        expect(v2.elementTracing).to.equal(true)
    end)
    it("should reject invalid configuration keys", function() -- line: 17
        -- upvalues: Config (copy)
        local v3 = Config.new()

        local function v4() -- line: 22
            -- upvalues: v3 (copy)
            v3.set({
                garblegoop = true
            })
        end

        local ok, result = pcall(v4)

        expect(ok).to.equal(false)
        expect(result:find("garblegoop")).to.be.ok()
    end)
    it("should reject invalid configuration values", function() -- line: 34
        -- upvalues: Config (copy)
        local v5 = Config.new()

        local function v6() -- line: 40
            -- upvalues: v5 (copy)
            v5.set({
                elementTracing = "Hello there!"
            })
        end

        local ok, result = pcall(v6)

        expect(ok).to.equal(false)
        expect(result:find("elementTracing")).to.be.ok()
        expect(result:find("Hello there!")).to.be.ok()
    end)
end
