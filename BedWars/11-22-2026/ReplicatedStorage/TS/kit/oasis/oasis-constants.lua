-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    WaterVeilDuration = 5,
    BoostedRegenPercent = 0.24,
    BoostedRegenRate = 0.8,
    ImmediateMissingHealthPercent = 0.15,
    WaterVeilRange = 13 * BLOCK_SIZE,
    WaterVeilMaxPlayers = 3,
    SelfHealReduction = 0.8,
    ProjectileRange = 14 * BLOCK_SIZE,
    ProjectileTravelTime = 0.35,
    ProjectileInterval = 0.1,
    ProjectileCooldown = 0.5,
    HealingColor = Color3.fromRGB(82, 207, 217),
    StackPerProjectile = 0.01,
    BuffDuration = 15,
    MaxBuffStacks = 20,
    DamageBuffColor = Color3.fromRGB(64, 74, 240),
    VesselItems = {
        ItemType.OASIS_VESSEL,
        ItemType.OASIS_VESSEL_2,
        ItemType.OASIS_VESSEL_3
    }
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.HEAL = 0
t2[0] = "HEAL"
self.BUFF = 1
t2[1] = "BUFF"

local t5 = {
    [self.HEAL] = {
        ImageSize = UDim2.fromScale(1, 1),
        TextLabelSize = UDim2.fromScale(0, 1),
        Icon = BedwarsImageId.OASIS_HEAL,
        Color = t1.HealingColor
    },
    [self.BUFF] = {
        ImageSize = UDim2.fromScale(0.5, 1),
        TextLabelSize = UDim2.fromScale(0.5, 1),
        Icon = BedwarsImageId.OASIS_DAMAGE_BUFF,
        Color = t1.DamageBuffColor
    }
}
local t6 = {}
local self2 = setmetatable({}, {
    __index = t6
})

self2.TIER_1 = 1
t6[1] = "TIER_1"
self2.TIER_2 = 2
t6[2] = "TIER_2"
self2.TIER_3 = 3
t6[3] = "TIER_3"

local t9 = {
    [self2.TIER_1] = {
        healValuePerOrb = 1,
        buffValuePerOrb = 1,
        numberOrbs = 3,
        itemType = ItemType.OASIS_VESSEL
    },
    [self2.TIER_2] = {
        healValuePerOrb = 2,
        buffValuePerOrb = 2,
        numberOrbs = 4,
        itemType = ItemType.OASIS_VESSEL_2
    },
    [self2.TIER_3] = {
        healValuePerOrb = 3,
        buffValuePerOrb = 3,
        numberOrbs = 5,
        itemType = ItemType.OASIS_VESSEL_3
    }
}

return {
    getOasisVesselTierFromItem = function(p1) -- getOasisVesselTierFromItem | line: 120
        -- upvalues: v1 (copy), t9 (copy)
        for v4, v5 in (v1.keys(t9)) do
            local _ = v4 - 1

            if t9[v5].itemType == p1 == true then
                return v5
            end
        end

        return nil
    end,
    OasisBalance = t1,
    OasisVesselMode = self,
    OasisTargetIndicator = t5,
    OasisVesselTier = self2,
    OasisVesselScaling = t9
}
