-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "JuggernautUtil"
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

function self.getSwordAnimationImpactTime(_, p3) -- line: 19
    -- upvalues: self (copy)
    return self.SWORD_ANIMATION_IMPACT_TIMES[p3 % #self.SWORD_ANIMATION_IMPACT_TIMES + 1]
end

function self.updateSwingCount(p4, p5) -- line: 22
    -- upvalues: Workspace (copy)
    local LastSwingTime = p5:getInstance():GetAttribute("LastSwingTime")

    if LastSwingTime == nil then
        LastSwingTime = 0
    end

    if LastSwingTime + p4.BASIC_ATTACK_RESET_TIME < Workspace:GetServerTimeNow() then
        p5:getInstance():SetAttribute("RageBladeCount", 0)
    end

    p5:getInstance():SetAttribute("LastSwingTime", Workspace:GetServerTimeNow())

    local RageBladeCount = p5:getInstance():GetAttribute("RageBladeCount")

    if RageBladeCount == nil then
        RageBladeCount = 0
    end

    return RageBladeCount
end

function self.isSwinging(p6, p7) -- line: 39
    -- upvalues: Workspace (copy)
    local LastSwingTime = p7:getInstance():GetAttribute("LastSwingTime")

    if LastSwingTime == nil then
        LastSwingTime = 0
    end

    return not (Workspace:GetServerTimeNow() > LastSwingTime + p6.BASIC_ATTACK_RESET_TIME)
end

self.Items = {
    {
        amount = 24,
        itemType = ItemType.ARROW
    },
    {
        amount = 1,
        itemType = ItemType.STONE_SWORD
    },
    {
        amount = 3,
        itemType = ItemType.FIREBALL
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_BOOTS
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_HELMET
    },
    {
        amount = 1,
        itemType = ItemType.LEATHER_CHESTPLATE
    },
    {
        amount = 1,
        itemType = ItemType.WOOD_BOW
    }
}
self.JUGG_HP = 400
self.JUGG_HP_IN_LB = 500
self.EXPLOSION_ABILITY_KILL_REQ = 5
self.EXPLOSION_RADIUS = 30
self.EXPLOSION_DAMAGE = 30
self.WIN_KILL_COUNT = 20
self.SPIN_DAMAGE = 15
self.SPIN_RADIUS = 15
self.SPIN_DURATION = 5
self.SPIN_COUNT = 10
self.SPIN_COOLDOWN = 10
self.DASH_LANDING_DAMAGE = 30
self.DASH_COOLDOWN = 5
self.ULT_DURATION_PER_TARGET = 0.2
self.ULT_COOLDOWN = 25
self.JUGGERNAUT_SWORD_COOLDOWN = 0.55
self.BASIC_ATTACK_RESET_TIME = 1
self.SWORD_ANIMATION_IMPACT_TIMES = {
    0.21666666666666667, 0.26666666666666666, 0.4666666666666667
}

return {
    JuggernautUtil = self
}
