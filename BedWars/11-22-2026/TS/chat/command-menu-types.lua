-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PLAYER = "player"
t1.player = "PLAYER"
self.STRING = "string"
t1.string = "STRING"
self.NUMBER = "number"
t1.number = "NUMBER"

return {
    commandMenuEntryComesBefore = function(p1, p2) -- commandMenuEntryComesBefore | line: 15
        local v2 = string.sub(p1.primaryAlias, 1, 1) == "/"

        if v2 == (string.sub(p2.primaryAlias, 1, 1) == "/") then
            return string.lower(p1.primaryAlias) < string.lower(p2.primaryAlias)
        end

        return not v2
    end,
    CommandMenuArgumentType = self
}
