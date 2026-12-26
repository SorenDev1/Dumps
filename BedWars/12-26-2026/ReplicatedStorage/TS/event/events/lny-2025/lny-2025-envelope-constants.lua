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

return {
    Lny2025Constants = t1
}
