-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CombatChickenTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "taliyah", "combat-chicken-tier").CombatChickenTier
local t1 = {
    [CombatChickenTier.LEATHER] = {
        chickenDamage = 8,
        twinsChance = 0.02
    },
    [CombatChickenTier.IRON] = {
        chickenDamage = 9,
        twinsChance = 0.05
    },
    [CombatChickenTier.DIAMOND] = {
        chickenDamage = 11,
        twinsChance = 0.2
    },
    [CombatChickenTier.EMERALD] = {
        chickenDamage = 13,
        twinsChance = 0.35
    },
    [CombatChickenTier.VOID] = {
        chickenDamage = 16,
        twinsChance = 0.5
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "TaliyahUtil"
    end
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 44
end

function self.getPrice(_) -- line: 46
    -- upvalues: Workspace (copy), ItemType (copy)
    local ChickenPrice = Workspace:GetAttribute("ChickenPrice")

    if ChickenPrice == nil then
        ChickenPrice = 30
    end

    local t5 = {
        price = ChickenPrice
    }

    t5.currency = Workspace:GetAttribute("ChickenCurrency") or ItemType.IRON

    return t5
end

function self.updatePrice(p3) -- line: 57
    -- upvalues: Workspace (copy), ItemType (copy)
    local v3 = math.random(-p3.basePriceIndex / 2, p3.maxIndex)
    local v4 = p3.basePriceIndex + v3
    local IRON = ItemType.IRON
    local v5 = math.random()

    if v4 >= 100 and v5 > 0.1 then
        IRON = ItemType.EMERALD
        v4 = math.floor(v4 / 100)
    end

    p3.currentPrice = v4
    Workspace:SetAttribute("ChickenCurrency", IRON)
    Workspace:SetAttribute("ChickenPrice", v4)

    return v4
end

function self.updateIndex(p4) -- line: 72
    p4.basePriceIndex += 10
    p4.maxIndex += 40
    p4.maxIndex = math.min(p4.maxIndex, 1200)
end

function self.getChickenDamage(_, p6) -- line: 77
    -- upvalues: t1 (copy)
    return t1[p6].chickenDamage
end

function self.getChickenHp(p7) -- line: 80
    return p7.CHICKEN_BASE_HP
end

function self.getMaxChickenCount(p8) -- line: 83
    -- upvalues: ConfigType (copy), getConfig (copy)
    if getConfig(ConfigType.DisablePlacementLimits) then
        return 99999
    end

    return p8.DEFAULT_MAX_CHICKEN
end

function self.getChickenLifeTime(p9) -- line: 86
    return p9.CHICKEN_BASE_LIFETIME
end

function self.getTwinChance(_, p11) -- line: 89
    -- upvalues: t1 (copy)
    return t1[p11].twinsChance
end

self.currentPrice = 1
self.basePriceIndex = 14
self.maxIndex = 25
self.CHICKEN_BASE_LIFETIME = 75
self.CHICKEN_BASE_HP = 70
self.CHICKEN_MIN_DAMAGE = t1[CombatChickenTier.LEATHER].chickenDamage
self.CHICKEN_MAX_DAMAGE = t1[CombatChickenTier.VOID].chickenDamage
self.DEFAULT_MAX_CHICKEN = 4
self.EGG_HARVEST_TIME = if RunService:IsStudio() then 10 else math.random() * 10 + 50

return {
    CHICKEN_RANK = t1,
    TaliyahUtil = self
}
