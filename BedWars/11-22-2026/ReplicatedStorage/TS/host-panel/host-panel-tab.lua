-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GENERAL = 1
t1[1] = "GENERAL"
self.PLAYERS = 2
t1[2] = "PLAYERS"
self.ITEMS = 3
t1[3] = "ITEMS"
self.KITS = 4
t1[4] = "KITS"
self.GENERATORS = 5
t1[5] = "GENERATORS"
self.MAP = 6
t1[6] = "MAP"
self.SCRIPTS = 7
t1[7] = "SCRIPTS"
self.AUDIT_LOG = 8
t1[8] = "AUDIT_LOG"

return {
    HostPanelTab = self
}
