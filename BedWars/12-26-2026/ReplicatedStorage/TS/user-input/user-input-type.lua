-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MOBILE = "MOBILE"
t1.MOBILE = "MOBILE"
self.PC = "PC"
t1.PC = "PC"
self.GAMEPAD = "GAMEPAD"
t1.GAMEPAD = "GAMEPAD"

return {
    UserInputType = self
}
