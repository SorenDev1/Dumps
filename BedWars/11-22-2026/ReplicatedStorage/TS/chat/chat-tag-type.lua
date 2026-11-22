-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CLAN = 0
t1[0] = "CLAN"
self.RANK = 1
t1[1] = "RANK"

return {
    ChatTagType = self
}
