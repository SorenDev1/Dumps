-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MENU = 20
t1[20] = "MENU"
self.EVENT = 15
t1[15] = "EVENT"
self.CUSTOM = 11
t1[11] = "CUSTOM"
self.DEFAULT = 10
t1[10] = "DEFAULT"

return {
    BackgroundMusicPriority = self
}
