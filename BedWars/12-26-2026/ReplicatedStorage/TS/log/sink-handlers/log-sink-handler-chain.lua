-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "LogSinkHandlerChain"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 20
    p1.sink = p2
    p1.useNamespacePrefix = p3
    p1.handlers = {}
end

function self.Emit(p4, p5) -- line: 25
    local v3 = p4:runHandlers(p5)

    if v3.success then
        local v4

        if p4.useNamespacePrefix then
            v4 = {}

            for v5, v6 in v3.logEvent do
                v4[v5] = v6
            end

            v4.Template = "[{namespace}]: " .. v3.logEvent.Template
        else
            v4 = v3.logEvent
        end

        p4.sink:Emit(v4)
    end
end

function self.withHandler(p6, p7) -- line: 43
    table.insert(p6.handlers, p7)

    return p6
end

function self.runHandlers(p8, p9) -- line: 49
    local v7 = {
        success = true,
        logEvent = p9
    }
    local v8 = v7

    for _, v9 in p8.handlers do
        v8 = v9:handle(v8.logEvent)

        if not v8.success then
            v7 = v8
            break
        end

        v7 = v8
    end

    return v7
end

return {
    LogSinkHandlerChain = self
}
