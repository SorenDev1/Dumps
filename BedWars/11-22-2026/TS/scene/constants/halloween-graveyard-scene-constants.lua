-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FISH = "fish"
t1.fish = "FISH"
self.WITCH = "witch"
t1.witch = "WITCH"
self.SPIDER = "spider"
t1.spider = "SPIDER"
self.BAT = "bat"
t1.bat = "BAT"
self.KNIFE = "knife"
t1.knife = "KNIFE"
self.BONE = "bone"
t1.bone = "BONE"
self.MOON = "moon"
t1.moon = "MOON"
self.HAND = "hand"
t1.hand = "HAND"

return {
    ClueType = self,
    CLUE_TO_TEXTURE = {
        [self.FISH] = images.events.halloween.graveyard.fish,
        [self.WITCH] = images.events.halloween.graveyard.witch,
        [self.SPIDER] = images.events.halloween.graveyard.spider,
        [self.BAT] = images.events.halloween.bat,
        [self.KNIFE] = images.events.halloween.graveyard.knife,
        [self.BONE] = images.events.halloween.graveyard.bone,
        [self.MOON] = images.events.halloween.graveyard.moon,
        [self.HAND] = images.events.halloween.graveyard.hand
    }
}
