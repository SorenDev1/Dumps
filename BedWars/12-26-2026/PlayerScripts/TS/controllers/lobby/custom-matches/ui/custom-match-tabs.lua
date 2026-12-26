-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HOME = "home"
t1.home = "HOME"
self.MAP_BROWSER = "map_browser"
t1.map_browser = "MAP_BROWSER"
self.GAME_BROWSER = "game_browser"
t1.game_browser = "GAME_BROWSER"

return {
    CustomMatchAppTab = self
}
