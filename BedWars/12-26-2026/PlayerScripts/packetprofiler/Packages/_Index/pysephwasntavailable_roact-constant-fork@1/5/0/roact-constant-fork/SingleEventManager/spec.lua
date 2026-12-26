-- https://lua.expert

return function() -- line: 1
    local assertDeepEqual = require(script.Parent.assertDeepEqual)
    local createSpy = require(script.Parent.createSpy)
    local Logging = require(script.Parent.Logging)
    local SingleEventManager = require(script.Parent.SingleEventManager)

    describe("new", function() -- line: 8
        -- upvalues: SingleEventManager (copy)
        it("should create a SingleEventManager", function() -- line: 9
            -- upvalues: SingleEventManager (copy)
            local v1 = SingleEventManager.new()

            expect(v1).to.be.ok()
        end)
    end)
    describe("connectEvent", function() -- line: 16
        -- upvalues: assertDeepEqual (copy), createSpy (copy), Logging (copy), SingleEventManager (copy)
        it("should connect to events", function() -- line: 17
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v2 = SingleEventManager.new(BindableEvent)
            local v3 = createSpy()

            v2:connectEvent("Event", v3.value)
            v2:resume()
            BindableEvent:Fire("foo")
            expect(v3.callCount).to.equal(1)
            v3:assertCalledWith(BindableEvent, "foo")
            BindableEvent:Fire("bar")
            expect(v3.callCount).to.equal(2)
            v3:assertCalledWith(BindableEvent, "bar")
            v2:connectEvent("Event", nil)
            BindableEvent:Fire("baz")
            expect(v3.callCount).to.equal(2)
        end)
        it("should drop events until resumed initially", function() -- line: 39
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v4 = SingleEventManager.new(BindableEvent)
            local v5 = createSpy()

            v4:connectEvent("Event", v5.value)
            BindableEvent:Fire("foo")
            expect(v5.callCount).to.equal(0)
            v4:resume()
            BindableEvent:Fire("bar")
            expect(v5.callCount).to.equal(1)
            v5:assertCalledWith(BindableEvent, "bar")
        end)
        it("should invoke suspended events when resumed", function() -- line: 56
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v6 = SingleEventManager.new(BindableEvent)
            local v7 = createSpy()

            v6:connectEvent("Event", v7.value)
            v6:resume()
            BindableEvent:Fire("foo")
            expect(v7.callCount).to.equal(1)
            v7:assertCalledWith(BindableEvent, "foo")
            v6:suspend()
            BindableEvent:Fire("bar")
            expect(v7.callCount).to.equal(1)
            v6:resume()
            expect(v7.callCount).to.equal(2)
            v7:assertCalledWith(BindableEvent, "bar")
        end)
        it("should invoke events triggered during resumption in the correct order", function() -- line: 78
            -- upvalues: assertDeepEqual (copy), createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v8 = SingleEventManager.new(BindableEvent)
            local t1 = {}
            local v9 = createSpy(function(_, p2) -- line: 83
                -- upvalues: BindableEvent (copy), t1 (copy)
                table.insert(t1, p2)

                if p2 == 2 then
                    BindableEvent:Fire(3)
                elseif p2 == 3 then
                    BindableEvent:Fire(4)
                end
            end)

            v8:connectEvent("Event", v9.value)
            v8:suspend()
            BindableEvent:Fire(1)
            BindableEvent:Fire(2)
            v8:resume()
            expect(v9.callCount).to.equal(4)
            assertDeepEqual(t1, { 1, 2, 3, 4 })
        end)
        it("should not invoke events fired during suspension but disconnected before resumption", function() -- line: 104
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v10 = SingleEventManager.new(BindableEvent)
            local v11 = createSpy()

            v10:connectEvent("Event", v11.value)
            v10:suspend()
            BindableEvent:Fire(1)
            v10:connectEvent("Event", nil)
            v10:resume()
            expect(v11.callCount).to.equal(0)
        end)
        it("should not yield events through the SingleEventManager when resuming", function() -- line: 120
            -- upvalues: SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v12 = SingleEventManager.new(BindableEvent)

            v12:connectEvent("Event", function() -- line: 124
                coroutine.yield()
            end)
            v12:resume()

            local v13 = coroutine.create(function() -- line: 130
                -- upvalues: BindableEvent (copy)
                BindableEvent:Fire(5)
            end)

            assert(coroutine.resume(v13))
            expect(coroutine.status(v13)).to.equal("dead")
            v12:suspend()
            BindableEvent:Fire(5)

            local v14 = coroutine.create(function() -- line: 140
                -- upvalues: v12 (copy)
                v12:resume()
            end)

            assert(coroutine.resume(v14))
            expect(coroutine.status(v14)).to.equal("dead")
        end)
        it("should not throw errors through SingleEventManager when resuming", function() -- line: 148
            -- upvalues: Logging (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v15 = SingleEventManager.new(BindableEvent)

            v15:connectEvent("Event", function() -- line: 154
                error("Error from SingleEventManager test")
            end)
            v15:resume()
            v15:suspend()
            BindableEvent:Fire(5)

            local v16 = Logging.capture(function() -- line: 167
                -- upvalues: v15 (copy)
                v15:resume()
            end)

            expect(#v16.errors).to.equal(0)
            expect(#v16.warnings).to.equal(1)
            expect(#v16.infos).to.equal(0)
            expect(v16.warnings[1]:find("Error from SingleEventManager test")).to.be.ok()
        end)
        it("should not overflow with events if manager:resume() is invoked when resuming a suspended event", function() -- line: 178
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local BindableEvent = Instance.new("BindableEvent")
            local v17 = SingleEventManager.new(BindableEvent)
            local v18 = createSpy(function(_, p4) -- line: 186
                -- upvalues: BindableEvent (copy), v17 (copy)
                if p4 ~= 1 then
                    return
                end

                v17:suspend()
                BindableEvent:Fire(2)
                v17:resume()
            end)

            v17:connectEvent("Event", v18.value)
            v17:suspend()
            BindableEvent:Fire(1)
            v17:resume()
            expect(v18.callCount).to.equal(2)
        end)
    end)
    describe("connectPropertyChange", function() -- line: 204
        -- upvalues: createSpy (copy), SingleEventManager (copy)
        it("should connect to property changes", function() -- line: 208
            -- upvalues: createSpy (copy), SingleEventManager (copy)
            local Folder = Instance.new("Folder")
            local v19 = SingleEventManager.new(Folder)
            local v20 = createSpy()

            v19:connectPropertyChange("Name", v20.value)
            v19:resume()
            Folder.Name = "foo"
            expect(v20.callCount).to.equal(1)
            v20:assertCalledWith(Folder)
            Folder.Name = "bar"
            expect(v20.callCount).to.equal(2)
            v20:assertCalledWith(Folder)
            v19:connectPropertyChange("Name")
            Folder.Name = "baz"
            expect(v20.callCount).to.equal(2)
        end)
        it("should throw an error if the property is invalid", function() -- line: 230
            -- upvalues: SingleEventManager (copy)
            local Folder = Instance.new("Folder")
            local v21 = SingleEventManager.new(Folder)

            expect(function() -- line: 234
                -- upvalues: v21 (copy)
                v21:connectPropertyChange("foo", function() -- line: 235
                end)
            end).to.throw()
        end)
    end)
end
