-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.VOID_WORLD = "Void_World"
t1.Void_World = "VOID_WORLD"

return {
    WorldId = self
}
