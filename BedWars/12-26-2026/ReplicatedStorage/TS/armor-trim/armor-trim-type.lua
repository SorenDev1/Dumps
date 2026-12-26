-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TRIM_1 = "trim_1"
t1.trim_1 = "TRIM_1"
self.TRIM_2 = "trim_2"
t1.trim_2 = "TRIM_2"
self.TRIM_3 = "trim_3"
t1.trim_3 = "TRIM_3"
self.TRIM_4 = "trim_4"
t1.trim_4 = "TRIM_4"
self.TRIM_5 = "trim_5"
t1.trim_5 = "TRIM_5"
self.TRIM_6 = "trim_6"
t1.trim_6 = "TRIM_6"
self.TRIM_7 = "trim_7"
t1.trim_7 = "TRIM_7"
self.TRIM_8 = "trim_8"
t1.trim_8 = "TRIM_8"
self.TRIM_9 = "trim_9"
t1.trim_9 = "TRIM_9"
self.TRIM_10 = "trim_10"
t1.trim_10 = "TRIM_10"
self.TRIM_11 = "trim_11"
t1.trim_11 = "TRIM_11"
self.TRIM_12 = "trim_12"
t1.trim_12 = "TRIM_12"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.ALL_RANDOM = 0
t4[0] = "ALL_RANDOM"
self2.BEGINNER = 1
t4[1] = "BEGINNER"
self2.ELEMENTAL = 2
t4[2] = "ELEMENTAL"
self2.SPIRIT_VS_VOID = 3
t4[3] = "SPIRIT_VS_VOID"
self2.HALLOWEEN = 4
t4[4] = "HALLOWEEN"

return {
    ArmorTrimType = self,
    ArmorTrimPackType = self2
}
