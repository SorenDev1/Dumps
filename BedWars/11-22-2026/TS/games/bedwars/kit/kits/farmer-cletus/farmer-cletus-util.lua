-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "FarmerCletusUtil"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 14
end

function self.getMelonSeedPrice(p2, p3) -- line: 16
    local Attribute = p3:GetAttribute(p2.MelonSeedsPurchasedAttribute)

    if Attribute == nil then
        Attribute = 0
    end

    return math.floor(Attribute / 6) + p2.baseMelonSeedPrice
end

self.baseMelonSeedPrice = 2
self.MelonSeedsPurchasedAttribute = "MelonSeedsPurchased"

return {
    FarmerCletusUtil = self
}
