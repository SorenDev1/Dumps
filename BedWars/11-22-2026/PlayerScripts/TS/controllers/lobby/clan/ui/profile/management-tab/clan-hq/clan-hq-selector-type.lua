-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BACKGROUND_MUSIC = 0
t1[0] = "BACKGROUND_MUSIC"
self.SKYBOX = 1
t1[1] = "SKYBOX"

return {
    ClanHqSelectorType = self
}
