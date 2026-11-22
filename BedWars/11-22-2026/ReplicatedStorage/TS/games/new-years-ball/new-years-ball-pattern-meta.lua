-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.RAINBOW = 0
t1[0] = "RAINBOW"
self.DUOTONE = 1
t1[1] = "DUOTONE"
self.TRITONE = 2
t1[2] = "TRITONE"
self.STRIPE = 3
t1[3] = "STRIPE"
self.STARS = 4
t1[4] = "STARS"

return {
    NewYearsBallPatterns = self,
    NEW_YEARS_BALL_COLOR_SET = {
        Color3.fromRGB(66, 255, 32),
        Color3.fromRGB(64, 54, 252),
        Color3.fromRGB(92, 249, 248),
        Color3.fromRGB(249, 246, 61),
        Color3.fromRGB(249, 50, 72),
        Color3.fromRGB(184, 46, 247),
        Color3.fromRGB(250, 135, 51),
        Color3.fromRGB(255, 148, 232)
    },
    newYearsPatternMeta = {
        {
            symbol = "R",
            colors = 4,
            groups = nil,
            type = self.RAINBOW
        },
        {
            symbol = "D",
            colors = 2,
            groups = nil,
            type = self.DUOTONE
        },
        {
            symbol = "T",
            colors = 3,
            groups = nil,
            type = self.TRITONE
        },
        {
            symbol = "P",
            colors = 2,
            groups = nil,
            type = self.STRIPE
        },
        {
            symbol = "S",
            colors = 2,
            groups = nil,
            type = self.STARS
        }
    }
}
