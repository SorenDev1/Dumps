-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Mount = "Mount"
t1.Mount = "Mount"
self.Unmount = "Unmount"
t1.Unmount = "Unmount"

return {
    DodoAction = self
}
