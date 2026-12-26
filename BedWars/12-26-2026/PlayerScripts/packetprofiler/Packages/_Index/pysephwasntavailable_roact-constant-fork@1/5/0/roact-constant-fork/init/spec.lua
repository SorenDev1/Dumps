-- https://lua.expert

return function() -- line: 1
    local Parent = require(script.Parent)

    it("should load with all public APIs", function() -- line: 4
        -- upvalues: Parent (copy)
        local t1 = {
            createElement = "function",
            createFragment = "function",
            createRef = "function",
            forwardRef = "function",
            createBinding = "function",
            joinBindings = "function",
            mount = "function",
            unmount = "function",
            update = "function",
            oneChild = "function",
            setGlobalConfig = "function",
            createContext = "function",
            reify = "function",
            teardown = "function",
            reconcile = "function",
            Component = true,
            PureComponent = true,
            Portal = true,
            Children = true,
            Event = true,
            Change = true,
            Ref = true,
            None = true,
            UNSTABLE = true
        }

        expect(Parent).to.be.ok()

        for v1, v2 in pairs(t1) do
            if not (if typeof(v2) == "string" then typeof(Parent[v1]) == v2 else Parent[v1] ~= nil) then
                local v5 = if typeof(v2) == "boolean" then "present" else "of type " .. tostring(v2)
                local v8 = ("Expected public API member %q to be %s, but instead it was of type %s"):format(tostring(v1), v5, (typeof(Parent[v1])))

                error(v8)
            end
        end

        for v9 in pairs(Parent) do
            if t1[v9] == nil then
                local v10 = ("Found unknown public API key %q!"):format((tostring(v9)))

                error(v10)
            end
        end
    end)
end
