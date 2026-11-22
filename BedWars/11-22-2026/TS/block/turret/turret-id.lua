-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.VULCAN_TURRET = "engineer-turret"
t1["engineer-turret"] = "VULCAN_TURRET"
self.VOID_TURRET = "void-turret"
t1["void-turret"] = "VOID_TURRET"
self.AUTO_TURRET = "auto-turret"
t1["auto-turret"] = "AUTO_TURRET"

return {
    TurretId = self
}
