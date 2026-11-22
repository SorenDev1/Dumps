-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ProjectileCooldownModifierCheckEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 14
    p1.cooldown = p2
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "ProjectileMaxChargeTimeModifierCheckEvent"
    end
})

self2.__index = self2

function self2.new(...) -- line: 26
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p3, p4) -- line: 30
    p3.maxChargeTime = p4
end

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "CropGrowthTimeModifierCheckEvent"
    end
})

self3.__index = self3

function self3.new(...) -- line: 42
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p5, p6) -- line: 46
    p5.growthTime = p6
end

local self4 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "ResourceBuildingModifierCheckEvent"
    end
})

self4.__index = self4

function self4.new(...) -- line: 58
    -- upvalues: self4 (copy)
    local self = setmetatable({}, self4)

    return self:constructor(...) or self
end

function self4.constructor(p7, p8) -- line: 62
    p7.amount = p8
end

local self5 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 69
        return "ItemCooldownModifierCheckEvent"
    end
})

self5.__index = self5

function self5.new(...) -- line: 74
    -- upvalues: self5 (copy)
    local self = setmetatable({}, self5)

    return self:constructor(...) or self
end

function self5.constructor(p9, p10) -- line: 78
    p9.cooldown = p10
end

local self6 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 85
        return "ResourceSpawnDelayModifierCheckEvent"
    end
})

self6.__index = self6

function self6.new(...) -- line: 90
    -- upvalues: self6 (copy)
    local self = setmetatable({}, self6)

    return self:constructor(...) or self
end

function self6.constructor(p11, p12) -- line: 94
    p11.spawnDelay = p12
end

local self7 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 101
        return "RepeatingGiveItemModifierCheckEvent"
    end
})

self7.__index = self7

function self7.new(...) -- line: 106
    -- upvalues: self7 (copy)
    local self = setmetatable({}, self7)

    return self:constructor(...) or self
end

function self7.constructor(p13, p14) -- line: 110
    p13.interval = p14
end

local self8 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 117
        return "AbilityCooldownModifierCheckEvent"
    end
})

self8.__index = self8

function self8.new(...) -- line: 122
    -- upvalues: self8 (copy)
    local self = setmetatable({}, self8)

    return self:constructor(...) or self
end

function self8.constructor(p15, p16) -- line: 126
    p15.cooldown = p16
end

local self9 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 133
        return "BuffDurationModifierCheckEvent"
    end
})

self9.__index = self9

function self9.new(...) -- line: 138
    -- upvalues: self9 (copy)
    local self = setmetatable({}, self9)

    return self:constructor(...) or self
end

function self9.constructor(p17, p18) -- line: 142
    p17.duration = p18
end

local self10 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 149
        return "DebuffDurationModifierCheckEvent"
    end
})

self10.__index = self10

function self10.new(...) -- line: 154
    -- upvalues: self10 (copy)
    local self = setmetatable({}, self10)

    return self:constructor(...) or self
end

function self10.constructor(p19, p20) -- line: 158
    p19.duration = p20
end

local self11 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 165
        return "CastTimeModifierCheckEvent"
    end
})

self11.__index = self11

function self11.new(...) -- line: 170
    -- upvalues: self11 (copy)
    local self = setmetatable({}, self11)

    return self:constructor(...) or self
end

function self11.constructor(p21, p22) -- line: 174
    p21.castTime = p22
end

local self12 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 181
        return "AbilityTickDelayModifierCheckEvent"
    end
})

self12.__index = self12

function self12.new(...) -- line: 186
    -- upvalues: self12 (copy)
    local self = setmetatable({}, self12)

    return self:constructor(...) or self
end

function self12.constructor(p23, p24) -- line: 190
    p23.tickDelay = p24
end

local self13 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 197
        return "ConsumableConsumeTimeModifierCheckEvent"
    end
})

self13.__index = self13

function self13.new(...) -- line: 202
    -- upvalues: self13 (copy)
    local self = setmetatable({}, self13)

    return self:constructor(...) or self
end

function self13.constructor(p25, p26) -- line: 206
    p25.consumeTime = p26
end

local self14 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 213
        return "SwordChargeTimeModifierCheckEvent"
    end
})

self14.__index = self14

function self14.new(...) -- line: 218
    -- upvalues: self14 (copy)
    local self = setmetatable({}, self14)

    return self:constructor(...) or self
end

function self14.constructor(p27, p28, p29) -- line: 222
    p27.maxChargeTime = p28
    p27.minChargeTime = p29
end

return {
    ProjectileCooldownModifierCheckEvent = self,
    ProjectileMaxChargeTimeModifierCheckEvent = self2,
    CropGrowthTimeModifierCheckEvent = self3,
    ResourceBuildingModifierCheckEvent = self4,
    ItemCooldownModifierCheckEvent = self5,
    ResourceSpawnDelayModifierCheckEvent = self6,
    RepeatingGiveItemModifierCheckEvent = self7,
    AbilityCooldownModifierCheckEvent = self8,
    BuffDurationModifierCheckEvent = self9,
    DebuffDurationModifierCheckEvent = self10,
    CastTimeModifierCheckEvent = self11,
    AbilityTickDelayModifierCheckEvent = self12,
    ConsumableConsumeTimeModifierCheckEvent = self13,
    SwordChargeTimeModifierCheckEvent = self14
}
