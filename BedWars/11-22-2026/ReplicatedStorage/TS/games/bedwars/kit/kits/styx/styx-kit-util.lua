-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "StyxEnterGhostStateEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 14
    p1.player = p2
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "StyxKitUtil"
    end
})

self2.__index = self2

function self2.new(...) -- line: 26
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 30
end

return {
    StyxEnterGhostStateEvent = self,
    StyxKitUtil = self2
}
