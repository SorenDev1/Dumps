-- https://lua.expert

return function() -- line: 1
    local createElement = require(script.Parent.createElement)
    local createReconciler = require(script.Parent.createReconciler)
    local Logging = require(script.Parent.Logging)
    local NoopRenderer = require(script.Parent.NoopRenderer)
    local createReconcilerCompat = require(script.Parent.createReconcilerCompat)
    local v1 = createReconciler(NoopRenderer)
    local v2 = createReconcilerCompat(v1)

    it("reify should only warn once per call site", function() -- line: 12
        -- upvalues: createElement (copy), Logging (copy), v1 (copy), v2 (copy)
        local v3 = Logging.capture(function() -- line: 13
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            local v4 = v2.reify(createElement("StringValue"))

            v1.unmountVirtualTree(v4)

            local v5 = v2.reify(createElement("StringValue"))

            v1.unmountVirtualTree(v5)
        end)

        expect(#v3.warnings).to.equal(1)
        expect(v3.warnings[1]:find("reify")).to.be.ok()

        local v6 = Logging.capture(function() -- line: 25
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            local v7 = v2.reify(createElement("StringValue"))

            v1.unmountVirtualTree(v7)
        end)

        expect(#v6.warnings).to.equal(1)
        expect(v6.warnings[1]:find("reify")).to.be.ok()
    end)
    it("teardown should only warn once per call site", function() -- line: 35
        -- upvalues: createElement (copy), Logging (copy), v1 (copy), v2 (copy)
        local v8 = Logging.capture(function() -- line: 36
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            local v9 = v1.mountVirtualTree(createElement("StringValue"))

            v2.teardown(v9)

            local v10 = v1.mountVirtualTree(createElement("StringValue"))

            v2.teardown(v10)
        end)

        expect(#v8.warnings).to.equal(1)
        expect(v8.warnings[1]:find("teardown")).to.be.ok()

        local v11 = Logging.capture(function() -- line: 48
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            local v12 = v1.mountVirtualTree(createElement("StringValue"))

            v2.teardown(v12)
        end)

        expect(#v11.warnings).to.equal(1)
        expect(v11.warnings[1]:find("teardown")).to.be.ok()
    end)
    it("update should only warn once per call site", function() -- line: 58
        -- upvalues: createElement (copy), Logging (copy), v1 (copy), v2 (copy)
        local v13 = Logging.capture(function() -- line: 59
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            for _ = 1, 2 do
                local v14 = v1.mountVirtualTree(createElement("StringValue"))

                v2.reconcile(v14, createElement("StringValue"))
                v1.unmountVirtualTree(v14)
            end
        end)

        expect(#v13.warnings).to.equal(1)
        expect(v13.warnings[1]:find("reconcile")).to.be.ok()

        local v15 = Logging.capture(function() -- line: 72
            -- upvalues: createElement (copy), v1 (copy), v2 (copy)
            local v16 = v1.mountVirtualTree(createElement("StringValue"))

            v2.reconcile(v16, createElement("StringValue"))
            v1.unmountVirtualTree(v16)
        end)

        expect(#v15.warnings).to.equal(1)
        expect(v15.warnings[1]:find("reconcile")).to.be.ok()
    end)
end
