-- https://lua.expert

local DeviceUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "BedwarsUI"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 16
end

function self.getActionBarPosition(_) -- line: 18
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
        return UDim2.fromScale(0.5, 0.74)
    end

    return UDim2.fromScale(0.48, 0.85)
end

function self.getTopBarPosition(_) -- line: 24
    return UDim2.fromScale(0.5, 0.02)
end

function self.getActionMobileButtonPosition(_) -- line: 27
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
        return UDim2.fromScale(0.83, 0.235)
    end

    return UDim2.fromScale(0.82, 0.43)
end

function self.getSwordButtonPosition(_) -- line: 34
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
        return UDim2.fromScale(0.84, 0.67)
    end

    return UDim2.fromScale(0.81, 0.68)
end

function self.getInteractButtonPosition(_) -- line: 41
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
    end

    return UDim2.fromScale(0.95, 0.49)
end

function self.getBuildButtonPosition(_) -- line: 47
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
        return UDim2.fromScale(0.95, 0.64)
    end

    return UDim2.fromScale(0.95, 0.6)
end

function self.getSprintButtonPosition(_) -- line: 53
    -- upvalues: DeviceUtil (copy)
    if DeviceUtil.isSmallScreen() then
        return UDim2.fromScale(0.95, 0.34)
    end

    return UDim2.fromScale(0.95, 0.4)
end

return {
    BedwarsUI = self
}
