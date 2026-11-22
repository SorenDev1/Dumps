-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Division_III = 3
t1[3] = "Division_III"
self.Division_II = 2
t1[2] = "Division_II"
self.Division_I = 1
t1[1] = "Division_I"

return {
    ClanWarDivision = self
}
