-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SERVER = "server"
t1.server = "SERVER"
self.FRIENDS = "friends"
t1.friends = "FRIENDS"

return {
    SuggestedPlayerListTabs = self
}
