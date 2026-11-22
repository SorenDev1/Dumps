-- https://lua.expert

local function createSignal() -- line: 15
    local t1 = {}
    local t2 = {}
    local v1 = false

    return {
        subscribe = function(_, p2) -- subscribe | line: 20
            -- upvalues: t1 (copy), t2 (copy), v1 (ref)
            assert(typeof(p2) == "function", "Can only subscribe to signals with a function.")

            local t3 = {
                disconnected = false,
                callback = p2
            }

            if v1 and not t1[p2] then
                t2[p2] = t3
            end

            t1[p2] = t3

            local function disconnect() -- line: 36
                -- upvalues: p2 (copy), t3 (copy), t1 (copy), t2 (copy)
                assert(not t3.disconnected, "Listeners can only be disconnected once.")
                t3.disconnected = true
                t1[p2] = nil
                t2[p2] = nil
            end

            return disconnect
        end,
        fire = function(_, ...) -- fire | line: 47
            -- upvalues: t1 (copy), t2 (copy), v1 (ref)
            v1 = true

            for v4, v5 in pairs(t1) do
                if not v5.disconnected and not t2[v4] then
                    v4(...)
                end
            end

            v1 = false

            for v6, _ in pairs(t2) do
                t2[v6] = nil
            end
        end
    }
end

return createSignal
