-- https://lua.expert

local ProximityTree1D = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "proximity-tree", "proximity-tree-1d").ProximityTree1D
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "ProximitySearcher2D"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 16
    -- upvalues: ProximityTree1D (copy)
    local v3 = if p3 == nil then 30 else p3

    assert(next(p2) ~= nil)

    local t4 = {}
    local t5 = {}

    local function v5(p4, p5) -- line: 25
        -- upvalues: t4 (copy), t5 (copy)
        table.insert(t4, {
            item = p5,
            dimension = p4.X
        })
        table.insert(t5, {
            item = p5,
            dimension = p4.Z
        })
    end

    for v6, v7 in p2 do
        v5(v7, v6, p2)
    end

    p1.xRoot = ProximityTree1D:from1DPositions(v3, t4)
    p1.zRoot = ProximityTree1D:from1DPositions(v3, t5)
end

function self.getNearbyItems(p6, p7) -- line: 43
    local v8 = p6.xRoot:searchTree(p7.X)
    local v9 = p6.zRoot:searchTree(p7.Z)
    local t8 = {}
    local n1 = 0

    for v10, v11 in v8 do
        local _ = v10 - 1

        if table.find(v9, v11) ~= nil == true then
            n1 += 1
            t8[n1] = v11
        end
    end

    return t8
end

return {
    ProximitySearcher2D = self
}
