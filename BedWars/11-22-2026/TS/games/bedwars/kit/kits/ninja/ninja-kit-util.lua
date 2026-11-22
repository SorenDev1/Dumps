-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "NinjaKitUtil"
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

function self.isItemTypeChakram(_, p3) -- line: 18
    -- upvalues: ItemType (copy)
    if p3 == ItemType.NINJA_CHAKRAM_1 or p3 == ItemType.NINJA_CHAKRAM_2 or p3 == ItemType.NINJA_CHAKRAM_3 then
        return true
    end

    return p3 == ItemType.NINJA_CHAKRAM_4
end

function self.isProjectileTypeChakram(_, p5) -- line: 21
    if p5 == "ninja_chakram_1" or p5 == "ninja_chakram_2" or p5 == "ninja_chakram_3" then
        return true
    end

    return p5 == "ninja_chakram_4"
end

return {
    NinjaKitUtil = self
}
