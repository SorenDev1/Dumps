-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = "default"
t1.default = "DEFAULT"
self.CHRISTMAS = "christmas"
t1.christmas = "CHRISTMAS"

return {
    StatefulEntitySkinTheme = self
}
