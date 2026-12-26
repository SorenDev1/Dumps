-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LOG = 0
t1[0] = "LOG"
self.ERROR = 1
t1[1] = "ERROR"
self.INFO = 2
t1[2] = "INFO"
self.WARNING = 3
t1[3] = "WARNING"

return {
    ScriptConsoleLinetype = self
}
