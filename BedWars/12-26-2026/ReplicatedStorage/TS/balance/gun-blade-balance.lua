-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ItemType.WOOD_GUN_BLADE,
    ItemType.STONE_GUN_BLADE,
    ItemType.IRON_GUN_BLADE,
    ItemType.DIAMOND_GUN_BLADE,
    ItemType.EMERALD_GUN_BLADE
}
local t2
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "GunBladeUtil"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.isGunBlade(_, p3) -- line: 22
    -- upvalues: t1 (copy)
    return table.find(t1, p3) ~= nil
end

function self.getRecoil(_, p5, p6, p7, p8) -- line: 26
    -- upvalues: t2 (ref)
    local v3 = p8 ~= nil and p8
    local v4 = if p7 then t2.RECOIL_KNOCKBACK_AIR else t2.RECOIL_KNOCKBACK
    local v5 = Vector3.new(p5.X, 0, p5.Z)
    local v6 = Vector3.new(p6.X, 0, p6.Z)
    local v7 = if v5.Magnitude > 0.01 then v5.Unit * -1 elseif v6.Magnitude > 0.01 then v6.Unit * -1 else Vector3.new(0, 0, 0)
    local v9 = math.max(0, -p5.Unit.Y)

    return {
        direction = v7,
        knockback = {
            horizontal = v4.horizontal * math.min(1, v5.Magnitude + 0.25) * (if p7 or not v3 then 1 else t2.GROUNDED_HIT_RECOIL_MULTIPLIER),
            vertical = v4.vertical + v9 * t2.RECOIL_DOWNWARD_AIM_LIFT
        }
    }
end

function self.createClone(_, p10) -- line: 49
    -- upvalues: ReplicatedStorage (copy), ItemType (copy)
    if p10 == ItemType.WOOD_GUN_BLADE then
        return ReplicatedStorage.Assets.Effects.WoodCutlass:Clone()
    end

    if p10 == ItemType.STONE_GUN_BLADE then
        return ReplicatedStorage.Assets.Effects.StoneCutlass:Clone()
    end

    if p10 == ItemType.IRON_GUN_BLADE then
        return ReplicatedStorage.Assets.Effects.IronCutlass:Clone()
    end

    if p10 == ItemType.DIAMOND_GUN_BLADE then
        return ReplicatedStorage.Assets.Effects.DiamondCutlass:Clone()
    end

    if p10 == ItemType.EMERALD_GUN_BLADE then
        return ReplicatedStorage.Assets.Effects.EmeraldCutlass:Clone()
    end
end

t2 = {}
t2.MARK_DURATION = 8
t2.MARK_SPEED_MULTIPLIER = 1.5
t2.BLEED_ARMOR_MULTIPLIER = 0.7
t2.GUN_RANGE = 8 * BLOCK_SIZE
t2.GUN_COOLDOWN = 8
t2.GUN_DAMAGE_MULTIPLIER = 1.2
t2.RECOIL_KNOCKBACK = {
    horizontal = 1.5,
    vertical = 0.8
}
t2.GROUNDED_HIT_RECOIL_MULTIPLIER = 0.5
t2.RECOIL_KNOCKBACK_AIR = {
    horizontal = 2.2,
    vertical = 0.8
}
t2.RECOIL_DOWNWARD_AIM_LIFT = 1.5

return {
    GunBladeUtil = self,
    GunBladeBalance = t2
}
