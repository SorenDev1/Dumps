-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LEVEL_UP_CRATE = "level_up_crate"
t1.level_up_crate = "LEVEL_UP_CRATE"
self.DIAMOND_LUCKY_CRATE = "diamond_lucky_crate"
t1.diamond_lucky_crate = "DIAMOND_LUCKY_CRATE"
self.AFK_CRATE = "afk_crate"
t1.afk_crate = "AFK_CRATE"
self.MURDER_CRATE = "murder_crate"
t1.murder_crate = "MURDER_CRATE"
self.KITSKIN_CRATE = "kitskin_crate"
t1.kitskin_crate = "KITSKIN_CRATE"

return {
    CrateType = self
}
