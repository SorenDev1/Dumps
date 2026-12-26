-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SPEED_BOOST = 0
t1[0] = "SPEED_BOOST"
self.FORCE_FIELD = 1
t1[1] = "FORCE_FIELD"

return {
    HotPotatoGameItemType = self
}
