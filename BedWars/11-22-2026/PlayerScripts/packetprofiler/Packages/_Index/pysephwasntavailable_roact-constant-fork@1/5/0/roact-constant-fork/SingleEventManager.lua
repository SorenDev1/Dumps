-- https://lua.expert

local Logging = require(script.Parent.Logging)
local _ = {
    Disabled = "Disabled",
    Suspended = "Suspended",
    Enabled = "Enabled"
}
local t1 = {}

t1.__index = t1

function t1.new(p1) -- line: 23
    -- upvalues: t1 (copy)
    return (setmetatable({
        _status = "Disabled",
        _isResuming = false,
        _suspendedEventQueue = {},
        _connections = {},
        _listeners = {},
        _instance = p1
    }, t1))
end

function t1.connectEvent(p2, p3, p4) -- line: 51
    p2:_connect(p3, p2._instance[p3], p4)
end

function t1.connectPropertyChange(p5, p6, p7) -- line: 55
    local function v1() -- line: 56
        -- upvalues: p5 (copy), p6 (copy)
        return p5._instance:GetPropertyChangedSignal(p6)
    end

    local ok, result = pcall(v1)

    if not ok then
        error(("Cannot get changed signal on property %q: %s"):format(tostring(p6), result), 0)
    end

    p5:_connect("Change." .. p6, result, p7)
end

function t1._connect(p8, p9, p10, p11) -- line: 67
    if p11 ~= nil then
        if p8._connections[p9] == nil then
            p8._connections[p9] = p10:Connect(function(...) -- line: 78
                -- upvalues: p8 (copy), p9 (copy)
                if p8._status == "Enabled" then
                    p8._listeners[p9](p8._instance, ...)
                elseif p8._status == "Suspended" then
                    local v2 = select("#", ...)

                    table.insert(p8._suspendedEventQueue, {
                        p9,
                        v2,
                        ...
                    })
                end
            end)
        end

        p8._listeners[p9] = p11
    else
        if p8._connections[p9] ~= nil then
            p8._connections[p9]:Disconnect()
            p8._connections[p9] = nil
        end

        p8._listeners[p9] = nil
    end
end

function t1.suspend(p12) -- line: 95
    p12._status = "Suspended"
end

function t1.resume(p13) -- line: 99
    -- upvalues: Logging (copy)
    if p13._isResuming then
        return
    end

    p13._isResuming = true

    local n1 = 1

    while n1 <= #p13._suspendedEventQueue do
        local v3 = p13._suspendedEventQueue[n1]
        local v4 = p13._listeners[v3[1]]
        local v5 = v3[2]

        if v4 ~= nil then
            local v6 = coroutine.create(v4)
            local v8, v9 = coroutine.resume(v6, p13._instance, unpack(v3, 3, 2 + v5))

            if not v8 then
                Logging.warn("%s", v9)
            end
        end

        n1 += 1
    end

    p13._isResuming = false
    p13._status = "Enabled"
    p13._suspendedEventQueue = {}
end

return t1
