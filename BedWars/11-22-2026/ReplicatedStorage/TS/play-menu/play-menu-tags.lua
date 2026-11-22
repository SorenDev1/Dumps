-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RECOMMENDED = "RECOMMENDED"
t1.RECOMMENDED = "RECOMMENDED"
self.NEW = "NEW"
t1.NEW = "NEW"
self.FUN = "FUN"
t1.FUN = "FUN"
self.FAST = "FAST"
t1.FAST = "FAST"
self.EVENT = "EVENT"
t1.EVENT = "EVENT"

return {
    PlayMenuCardTag = self
}
