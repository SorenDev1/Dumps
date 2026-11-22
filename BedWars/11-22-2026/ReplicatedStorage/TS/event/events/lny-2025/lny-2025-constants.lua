-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.Tier1 = "tier1"
t2.tier1 = "Tier1"
self.Tier2 = "tier2"
t2.tier2 = "Tier2"
self.Tier3 = "tier3"
t2.tier3 = "Tier3"
t1.EnvelopeType = self
t1.EnvelopeMeta = {
    [self.Tier1] = {
        name = "Red Envelope",
        icon = images.events.lny_2025.red_envelope_image_2,
        themeColor = Color3.fromRGB(255, 59, 59)
    },
    [self.Tier2] = {
        name = "Red & Gold Envelope",
        icon = images.events.lny_2025.red_gold_envelope_image,
        themeColor = Color3.fromRGB(255, 148, 51)
    },
    [self.Tier3] = {
        name = "Golden Envelope",
        icon = images.events.lny_2025.golden_envelope_image,
        themeColor = Color3.fromRGB(255, 214, 23)
    }
}
t1.DailyEnvelopeCollectionLimits = {
    [self.Tier1] = 10,
    [self.Tier2] = 3,
    [self.Tier3] = 1
}
t1.MatchEnvelopeSpawnLimits = {
    [self.Tier1] = 3,
    [self.Tier2] = 1,
    [self.Tier3] = 1
}
t1.EnvelopeLoopDelay = {
    [self.Tier1] = 120,
    [self.Tier2] = 120,
    [self.Tier3] = 120
}
t1.EnvelopeSpawnChance = {
    [self.Tier1] = 1,
    [self.Tier2] = 0.3,
    [self.Tier3] = 0.05
}

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.Center = 0
t5[0] = "Center"
self2.DiamondGen = 1
t5[1] = "DiamondGen"
self2.Bed = 2
t5[2] = "Bed"
t1.EnvelopeSpawnLocations = self2

local t8 = {}
local self3 = setmetatable({}, {
    __index = t8
})

self3.Statue1 = "1"
t8["1"] = "Statue1"
self3.Statue2 = "2"
t8["2"] = "Statue2"
self3.Statue3 = "3"
t8["3"] = "Statue3"
self3.Statue4 = "4"
t8["4"] = "Statue4"
self3.Statue5 = "5"
t8["5"] = "Statue5"
self3.Statue6 = "6"
t8["6"] = "Statue6"
self3.Statue7 = "7"
t8["7"] = "Statue7"
self3.Statue8 = "8"
t8["8"] = "Statue8"
self3.Statue9 = "9"
t8["9"] = "Statue9"
self3.Statue10 = "10"
t8["10"] = "Statue10"
self3.Statue11 = "11"
t8["11"] = "Statue11"
self3.Statue12 = "12"
t8["12"] = "Statue12"
self3.Statue13 = "13"
t8["13"] = "Statue13"
self3.Statue14 = "14"
t8["14"] = "Statue14"
self3.Statue15 = "15"
t8["15"] = "Statue15"
self3.Statue16 = "16"
t8["16"] = "Statue16"
self3.Statue17 = "17"
t8["17"] = "Statue17"
self3.Statue18 = "18"
t8["18"] = "Statue18"
self3.Statue19 = "19"
t8["19"] = "Statue19"
self3.Statue20 = "20"
t8["20"] = "Statue20"
t1.SnakeStatue = self3

return {
    Lny2025Constants = t1
}
