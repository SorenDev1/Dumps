-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HOVER = 0
t1[0] = "HOVER"
self.SELECT = 1
t1[1] = "SELECT"

return {
    MatchDraftSelectorOption = self
}
