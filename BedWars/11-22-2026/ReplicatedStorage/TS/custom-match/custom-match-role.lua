-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HOST = "host"
t1.host = "HOST"
self.COHOST = "cohost"
t1.cohost = "COHOST"
self.PLAYER = "player"
t1.player = "PLAYER"

return {
    CustomMatchRoleAttribute = "CustomMatchRole",
    CustomMatchRole = self
}
