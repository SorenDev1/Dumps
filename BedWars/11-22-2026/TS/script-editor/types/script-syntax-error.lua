-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SCRIPT_TOO_LONG = 0
t1[0] = "SCRIPT_TOO_LONG"
self.INVALID_LUA_SYNTAX = 1
t1[1] = "INVALID_LUA_SYNTAX"

return {
    ScriptSyntaxError = self
}
