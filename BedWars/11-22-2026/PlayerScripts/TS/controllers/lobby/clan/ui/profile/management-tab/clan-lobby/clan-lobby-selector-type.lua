-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PODIUM_BANNER = 0
t1[0] = "PODIUM_BANNER"
self.CLAN_TAG_COLOR = 1
t1[1] = "CLAN_TAG_COLOR"

return {
    ClanLobbySelectorType = self
}
