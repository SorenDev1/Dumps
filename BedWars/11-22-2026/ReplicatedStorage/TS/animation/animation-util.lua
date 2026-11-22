-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "GameAnimationUtil"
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

function self.getAssetId(_, p3) -- line: 20
    -- upvalues: ProdAnimations (copy)
    return ProdAnimations[p3]
end

function self.getAnimation(_, p5) -- line: 27
    -- upvalues: make (copy), self (copy)
    return make("Animation", {
        AnimationId = self:getAssetId(p5)
    })
end

function self.getAnimationFromCharacter(_, p7, p8) -- line: 32
    local v3 = p7:FindFirstChild("Animate", true)

    if v3 ~= nil then
        v3 = v3:FindFirstChild(p8)
    end

    local n1 = 0
    local child

    if v3 ~= nil then
        for v4, child2 in (v3:GetChildren()) do
            local _ = v4 - 1
            local Value = child2:FindFirstChild("Weight").Value

            if n1 < Value then
                n1 = Value
                child = child2
            end
        end
    end

    return child
end

function self.playAnimation(_, p10, p11, p12) -- line: 57
    -- upvalues: AnimationUtil (copy), self (copy)
    return AnimationUtil:playAnimation(p10, self:getAssetId(p11), p12)
end

return {
    getAnimation = function(p13) -- getAnimation | line: 61
        -- upvalues: make (copy), self (copy)
        return make("Animation", {
            AnimationId = self:getAssetId(p13)
        })
    end,
    getAnimationFromAssetId = function(p14) -- getAnimationFromAssetId | line: 66
        -- upvalues: make (copy)
        return make("Animation", {
            AnimationId = p14
        })
    end,
    GameAnimationUtil = self
}
