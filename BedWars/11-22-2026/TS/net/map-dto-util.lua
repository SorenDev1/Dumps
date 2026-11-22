-- https://lua.expert

local MapUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "MapDtoUtil"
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

function self.toMapDto(_, p3) -- line: 18
    -- upvalues: MapUtil (copy)
    return MapUtil.entries(p3)
end

function self.toMap(_, p5) -- line: 21
    local t4 = {}

    for _, v3 in p5 do
        t4[v3[1]] = v3[2]
    end

    return t4
end

return {
    MapDtoUtil = self
}
