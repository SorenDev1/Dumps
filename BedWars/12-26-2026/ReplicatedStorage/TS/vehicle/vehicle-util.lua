-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "VehicleUtil"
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

function self.isInVehicle(_, p3, p4) -- line: 16
    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("Seat") and descendant.Occupant and descendant.Occupant:IsDescendantOf(p3) then
            return true
        end
    end

    return false
end

function self.getOccupants(_, p6) -- line: 26
    local t4 = {}

    for _, descendant in p6:GetDescendants() do
        if descendant:IsA("Seat") and descendant.Occupant then
            table.insert(t4, descendant.Occupant)
        end
    end

    return t4
end

function self.getSeats(_, p8) -- line: 38
    local t5 = {}

    for _, descendant in p8:GetDescendants() do
        if descendant:IsA("Seat") then
            table.insert(t5, descendant)
        end
    end

    return t5
end

function self.isDriver(_, p10, p11) -- line: 48
    return not not (p10.Character and p11.Driver.Occupant ~= nil and p11.Driver.Occupant:IsDescendantOf(p10.Character))
end

return {
    VehicleUtil = self
}
