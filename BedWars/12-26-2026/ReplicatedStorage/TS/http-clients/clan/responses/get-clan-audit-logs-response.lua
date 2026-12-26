-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 6
        return "GetClanAuditLogsResponse"
    end
})

self.__index = self

function self.new(...) -- line: 11
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 15
    p1.auditLogs = p2
    p1.cursor = p3
end

return {
    GetClanAuditLogsResponse = self
}
