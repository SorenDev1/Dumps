-- https://lua.expert

return function() -- line: 1
    local createSignal = require(script.Parent.createSignal)
    local createSpy = require(script.Parent.createSpy)

    it("should fire subscribers and disconnect them", function() -- line: 6
        -- upvalues: createSignal (copy), createSpy (copy)
        local v1 = createSignal()
        local v2 = createSpy()
        local v3 = v1:subscribe(v2.value)

        expect(v2.callCount).to.equal(0)

        local t1 = {}

        v1:fire(1, t1, "hello")
        expect(v2.callCount).to.equal(1)
        v2:assertCalledWith(1, t1, "hello")
        v3()
        v1:fire()
        expect(v2.callCount).to.equal(1)
    end)
    it("should handle multiple subscribers", function() -- line: 29
        -- upvalues: createSignal (copy), createSpy (copy)
        local v4 = createSignal()
        local v5 = createSpy()
        local v6 = createSpy()
        local v7 = v4:subscribe(v5.value)
        local v8 = v4:subscribe(v6.value)

        expect(v5.callCount).to.equal(0)
        expect(v6.callCount).to.equal(0)

        local t2 = {}

        v4:fire(t2, 67)
        expect(v5.callCount).to.equal(1)
        v5:assertCalledWith(t2, 67)
        expect(v6.callCount).to.equal(1)
        v6:assertCalledWith(t2, 67)
        v7()
        v4:fire(67, t2)
        expect(v5.callCount).to.equal(1)
        expect(v6.callCount).to.equal(2)
        v6:assertCalledWith(67, t2)
        v8()
    end)
    it("should stop firing a connection if disconnected mid-fire", function() -- line: 63
        -- upvalues: createSignal (copy), createSpy (copy)
        local v9 = createSignal()
        local v10, v11
        local v12 = createSpy(function() -- line: 73
            -- upvalues: v11 (ref)
            v11()
        end)
        local v13 = createSpy(function() -- line: 77
            -- upvalues: v10 (ref)
            v10()
        end)

        v10 = v9:subscribe(v12.value)
        v11 = v9:subscribe(v13.value)
        v9:fire()
        expect(v12.callCount + v13.callCount).to.equal(1)
    end)
    it("should allow adding listener in the middle of firing", function() -- line: 90
        -- upvalues: createSignal (copy), createSpy (copy)
        local v14 = createSignal()
        local v15
        local v16 = createSpy()
        local v17 = v14:subscribe(function(_, _) -- line: 95
            -- upvalues: v14 (copy), v15 (ref), v16 (copy)
            v15 = v14:subscribe(v16.value)
        end)

        expect(v16.callCount).to.equal(0)

        local t3 = {}

        v14:fire(t3, 67)
        expect(v16.callCount).to.equal(0)
        v14:fire(67, t3)
        expect(v16.callCount).to.equal(1)
        v16:assertCalledWith(67, t3)
        v15()
        v17()
        v14:fire(t3)
        expect(v16.callCount).to.equal(1)
    end)
    it("should have one connection instance when add the same listener multiple times", function() -- line: 122
        -- upvalues: createSignal (copy), createSpy (copy)
        local v18 = createSignal()
        local v19 = createSpy()
        local v20 = v18:subscribe(v19.value)

        expect(v19.callCount).to.equal(0)

        local t4 = {}

        v18:fire(t4, 67)
        expect(v19.callCount).to.equal(1)
        v19:assertCalledWith(t4, 67)

        local v21 = v18:subscribe(v19.value)

        v18:fire(67, t4)
        expect(v19.callCount).to.equal(2)
        v19:assertCalledWith(67, t4)
        v21()
        v18:fire(t4)
        expect(v19.callCount).to.equal(2)
        v20()
        v18:fire(t4)
        expect(v19.callCount).to.equal(2)
    end)
end
