-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HALLOWEEN_LTM = "halloween_2022_ltm"
t1.halloween_2022_ltm = "HALLOWEEN_LTM"

return {
    KeyType = self
}
