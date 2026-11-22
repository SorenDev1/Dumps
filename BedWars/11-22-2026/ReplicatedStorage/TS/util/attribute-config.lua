-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes")
local GetAttribute, GetAttributeChangedSignal = v1.GetAttribute, v1.GetAttributeChangedSignal
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "AttributeConfig"
    end
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 18
    p1.instance = p2
    p1.Values = {}

    for _, v4 in p3 do
        p1:handleAttribute(v4)
    end
end

function self.handleAttribute(p4, p5) -- line: 25
    -- upvalues: GetAttribute (copy), GetAttributeChangedSignal (copy)
    local v5 = GetAttribute(p4.instance, p5)

    p4.Values[p5.Name] = v5
    GetAttributeChangedSignal(p4.instance, p5, function(p6) -- line: 28
        -- upvalues: p4 (copy), p5 (copy)
        p4.Values[p5.Name] = p6
    end)
end

return self
