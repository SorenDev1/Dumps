-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "BerserkerUtil"
    end
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 18
end

function self.getBerserkerLevel(_, p3) -- line: 20
    -- upvalues: EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v3 = EntityUtil:getEntity(p3)

    if v3 and StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.ENCHANT_BERSERKER) then
        return 1
    end

    return 0
end

function self.getLifeStealAmount(p4, p5) -- line: 31
    if p4:getBerserkerLevel(p5) <= 0 then
        return 0
    end

    return p4.LIFE_STEAL_PER_MISSING_HP
end

function self.getExtraDamageAmount(p6, p7) -- line: 38
    if p6:getBerserkerLevel(p7) <= 0 then
        return 0
    end

    return p6.EXTRA_DAMAGE_PER_MISSING_HP
end

self.LIFE_STEAL_PER_MISSING_HP = 0.0015
self.LIFE_STEAL_THRESHOLD = 0.25
self.EXTRA_DAMAGE_PER_MISSING_HP = 0.0035
self.EXTRA_DAMAGE_THRESHOLD = 0.7

return {
    BerserkerUtil = self
}
