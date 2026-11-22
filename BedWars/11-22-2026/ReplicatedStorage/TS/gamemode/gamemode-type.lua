-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PVP = "pvp"
t1.pvp = "PVP"
self.CREATIVE = "creative"
t1.creative = "CREATIVE"

return {
    GamemodeType = self
}
