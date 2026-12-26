-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PUBLIC = "public"
t1.public = "PUBLIC"
self.PRIVATE = "private"
t1.private = "PRIVATE"

return {
    LiveServerVisibilityMode = self
}
