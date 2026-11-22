-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    EXPIRE_TIME_SECONDS = RunService:IsStudio() and 300 or 300,
    SATELLITE_DISABLED_DURATION = 30,
    MAX_DISRUPTION_PERCENT = 0.4,
    SHOP_TAX_ACTIVE_DURATION_SECONDS = 60,
    SHOP_TAX_CHARGE_SECONDS_PER_KILL = 15,
    SATELLITE_UPGRADES = {
        ItemType.ZENITH_SATELLITE_UPGRADE_2,
        ItemType.ZENITH_SATELLITE_UPGRADE_3
    }
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.TIER_1 = 1
t2[1] = "TIER_1"
self.TIER_2 = 2
t2[2] = "TIER_2"
self.TIER_3 = 3
t2[3] = "TIER_3"
t1.SatelliteStrengthTier = self

local t5 = {
    [self.TIER_1] = {
        disruptionPercent = 0.2,
        shopTaxMaxDurationSeconds = 60
    },
    [self.TIER_2] = {
        disruptionPercent = 0.25,
        shopTaxMaxDurationSeconds = 90,
        itemType = ItemType.ZENITH_SATELLITE_UPGRADE_2
    },
    [self.TIER_3] = {
        disruptionPercent = 0.3,
        shopTaxMaxDurationSeconds = 120,
        itemType = ItemType.ZENITH_SATELLITE_UPGRADE_3
    }
}

t1.SatelliteScaling = t5

function t1.getSatelliteTierFromItem(p1) -- line: 52
    -- upvalues: v1 (copy), self (copy), t5 (copy)
    local v3

    for v4, v5 in (v1.keys(t5)) do
        local _ = v4 - 1

        if t5[v5].itemType == p1 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    if v3 == nil then
        v3 = self.TIER_1
    end

    return v3
end

return {
    DisruptorBalance = t1
}
