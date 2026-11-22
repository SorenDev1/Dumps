-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LOCKED = "locked"
t1.locked = "LOCKED"
self.DOWNGRADE = "downgrade"
t1.downgrade = "DOWNGRADE"

return {
    ShopItemLockCause = self
}
