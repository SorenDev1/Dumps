-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = 0
t1[0] = "DEFAULT"
self.SHOW_ARMS = 1
t1[1] = "SHOW_ARMS"

return {
    ViewmodelMode = self
}
