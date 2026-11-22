-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.standby = "STANDBY"
t1.STANDBY = "standby"
self.validate = "VALIDATE"
t1.VALIDATE = "validate"
self.crafting = "CRAFTING"
t1.CRAFTING = "crafting"
self.finished = "FINISHED"
t1.FINISHED = "finished"

return {
    CraftingStatus = self
}
