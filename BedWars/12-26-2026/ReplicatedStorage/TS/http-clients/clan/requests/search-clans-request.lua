-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Name = "name"
t1.name = "Name"
self.Tag = "tag"
t1.tag = "Tag"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SearchClansRequest"
    end
})

self2.__index = self2

function self2.new(...) -- line: 21
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, p2, p3, p4, p5, p6) -- line: 25
    p1.keyword = p2
    p1.searchField = p3
    p1.page = p4
    p1.minMembers = p5
    p1.maxMembers = p6
end

return {
    SearchClansField = self,
    SearchClansRequest = self2
}
