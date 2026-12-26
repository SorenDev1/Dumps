-- https://lua.expert

local BalanceFile = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "IgnisUtil"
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

function self.isPlayerWithinBridgeRange(p2, p3, p4, p5) -- line: 18
    local v3 = if p5 == nil then Vector3.new(15, 6, 15) else p5

    for _, v4 in p4 do
        if p2:isPositionInBridgeSegment(p3, v4, v3) then
            return true
        end
    end

    return false
end

function self.getContainingBridgeSegments(p6, p7, p8, p9) -- line: 29
    local v5 = p9

    if p9 == nil then
        v5 = Vector3.new(15, 6, 15)
    end

    local t4 = {}
    local n1 = 0

    for v6, v7 in p8 do
        local _ = v6 - 1

        if p6:isPositionInBridgeSegment(p7, v7, v5) == true then
            n1 += 1
            t4[n1] = v7
        end
    end

    return t4
end

function self.isPositionInBridgeSegment(_, p11, p12, p13) -- line: 49
    local v8 = (p12.cframe - p12.cframe.Position):Inverse() * (p11 - p12.cframe.Position) + p12.cframe.Position
    local v9 = p12.size + p13
    local v10 = p12.cframe.Position - v9 / 2
    local v11 = p12.cframe.Position + (v9 / 2 + Vector3.new(0, 16, 0))

    return not (v8.X < v10.X) and not (v8.Y < v10.Y) and not (v8.Z < v10.Z) and not (v8.X > v11.X) and not (v8.Y > v11.Y) and not (v8.Z > v11.Z)
end

function self.getBridgeLength(_, p15, p16) -- line: 77
    local n2 = 0

    for _, v12 in p16 do
        local Magnitude = (v12.cframe.Position - p15).Magnitude

        if n2 < Magnitude then
            n2 = Magnitude
        end
    end

    return n2
end

self.MAX_BRIDGE_LIFETIME = BalanceFile.SPIRIT_BRIDGE_DURATION - BalanceFile.SPIRIT_ARMOR_DELAY

return {
    IgnisUtil = self
}
