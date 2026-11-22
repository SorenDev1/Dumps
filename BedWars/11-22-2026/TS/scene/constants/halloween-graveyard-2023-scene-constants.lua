-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RED = "red"
t1.red = "RED"
self.ORANGE = "orange"
t1.orange = "ORANGE"
self.YELLOW = "yellow"
t1.yellow = "YELLOW"
self.GREEN = "green"
t1.green = "GREEN"
self.BLUE = "blue"
t1.blue = "BLUE"
self.INDIGO = "indigo"
t1.indigo = "INDIGO"
self.VIOLET = "violet"
t1.violet = "VIOLET"
self.WHITE = "white"
t1.white = "WHITE"

return {
    CandleColors = self,
    CandleOctavePair = {
        [self.RED] = 0.6,
        [self.ORANGE] = 0.7,
        [self.YELLOW] = 0.8,
        [self.GREEN] = 0.9,
        [self.BLUE] = 1,
        [self.INDIGO] = 1.2,
        [self.VIOLET] = 1.3,
        [self.WHITE] = 1.4
    },
    CandleColorsPair = {
        [self.RED] = Color3.fromRGB(255, 0, 0),
        [self.ORANGE] = Color3.fromRGB(255, 115, 20),
        [self.YELLOW] = Color3.fromRGB(255, 250, 0),
        [self.GREEN] = Color3.fromRGB(0, 255, 0),
        [self.BLUE] = Color3.fromRGB(0, 0, 255),
        [self.INDIGO] = Color3.fromRGB(100, 100, 255),
        [self.VIOLET] = Color3.fromRGB(200, 0, 200),
        [self.WHITE] = Color3.fromRGB(255, 255, 255)
    }
}
