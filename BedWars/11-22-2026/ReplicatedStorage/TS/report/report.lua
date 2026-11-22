-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PENDING = "PENDING"
t1.PENDING = "PENDING"
self.BANNED = "BANNED"
t1.BANNED = "BANNED"
self.AQUITTED = "AQUITTED"
t1.AQUITTED = "AQUITTED"

return {
    ReportTicketResult = self
}
