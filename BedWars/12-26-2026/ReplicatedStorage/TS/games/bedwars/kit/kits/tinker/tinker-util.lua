-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "TinkerBalance"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

function self.getMaxShield(p2, p3) -- line: 19
    local TinkerMachineLevel = p3:GetAttribute("TinkerMachineLevel")

    if TinkerMachineLevel == nil then
        TinkerMachineLevel = 1
    end

    local v3 = math.clamp(TinkerMachineLevel, 1, 5)

    return p2.EXTRA_SHIELD_FROM_LEVEL[v3 - 1 + 1] + p2.BASE_SHIELD
end

function self.getTinkerModel(p4, p5, p6) -- line: 28
    -- upvalues: BedwarsKitSkinMeta (copy)
    if not p6 then
        return p4.tiers[p5 + 1]
    end

    local v4 = BedwarsKitSkinMeta[p6]
    local tinker = v4.tinker

    if tinker ~= nil then
        tinker = tinker.models
    end

    if tinker and p5 < #v4.tinker.models then
        return v4.tinker.models[p5 + 1]
    end

    return p4.tiers[p5 + 1]
end

self.BASE_SHIELD = 100
self.EXTRA_SHIELD_FROM_LEVEL = {
    10, 80, 170, 310, 500
}
self.DAMAGE_FOR_LEVEL = {
    22, 33, 44, 54, 61
}
self.BASE_EXPLOSION_DAMAGE = 50
self.MECH_PROJECTILE_REDUCTION = {
    1, 0.85, 0.75, 0.7, 0.6
}
self.tiers = {
    MountType.TINKER,
    MountType.IRON_TINKER,
    MountType.DIAMOND_TINKER,
    MountType.EMERALD_TINKER,
    MountType.VOID_TINKER
}
self.TIME_TO_SELF_DESTRUCT = 2
self.SUMMON_DURATION = 2
self.SUMMON_COOLDOWN = 10
self.SELF_REPAIR_INSTANT_SHIELD = 0.05

return {
    TinkerBalance = self
}
