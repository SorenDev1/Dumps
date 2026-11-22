-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Queue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").Queue
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local useEffect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src", "Runtime").useEffect

return {
    useEvent = function(p1, p2) -- useEvent | line: 7
        -- upvalues: Queue (copy), src (copy), useEffect (copy)
        src.useKey(p1)

        local v1, v2 = src.useState(nil)

        useEffect(function() -- line: 10
            -- upvalues: v1 (copy)
            return function() -- line: 11
                -- upvalues: v1 (copy)
                local v3 = v1

                if v1 ~= nil then
                    v3 = v1.connection
                end

                if not v3 then
                    return
                end

                local connection = v1.connection

                if connection ~= nil then
                    connection = connection.Destroy
                end

                if connection ~= nil then
                    v1.connection:Destroy()
                else
                    local connection = v1.connection

                    if connection ~= nil then
                        connection = connection.destroy
                    end

                    if connection ~= nil then
                        v1.connection:destroy()
                    else
                        local connection = v1.connection

                        if connection ~= nil then
                            connection = connection.Disconnect
                        end

                        if connection ~= nil then
                            v1.connection:Disconnect()
                        else
                            local connection = v1.connection

                            if connection ~= nil then
                                connection = connection.disconnect
                            end

                            if connection ~= nil then
                                v1.connection:disconnect()
                            end
                        end
                    end
                end
            end
        end)

        if v1 == nil then
            local v4 = Queue.new()

            local function v5(...) -- line: 54
                -- upvalues: v4 (copy)
                v4:Push({ ... })
            end

            local v6

            if p2.Connect ~= nil then
                v6 = p2:Connect(v5)
            elseif p2.connect ~= nil then
                v6 = p2:connect(v5)
            elseif p2.on ~= nil then
                v6 = p2:on(v5)
            else
                error("Could not connect")
            end

            v2({
                queue = v4,
                connection = v6
            })
        end

        return function() -- line: 73
            -- upvalues: v1 (copy)
            local v7 = v1

            if v1 ~= nil then
                v7 = v1.queue
            end

            if v7 then
                return (v1.queue:Pop())
            end
        end
    end
}
