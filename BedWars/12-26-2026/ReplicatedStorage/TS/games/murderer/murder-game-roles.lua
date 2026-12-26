-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.CIVILIAN = "civilian"
t1.civilian = "CIVILIAN"
self.SHERIFF = "sheriff"
t1.sheriff = "SHERIFF"
self.MURDERER = "murderer"
t1.murderer = "MURDERER"

return {
    MurderGameRole = self
}
