-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, RunService = services.ContentProvider, services.RunService
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "GameAnimationUtil"
    end
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 21
end

function self.getAssetId(_, p3) -- line: 23
    -- upvalues: ProdAnimations (copy)
    return ProdAnimations[p3]
end

function self.getAnimation(_, p5) -- line: 30
    -- upvalues: make (copy), self (copy)
    return make("Animation", {
        AnimationId = self:getAssetId(p5)
    })
end

function self.getAnimationFromCharacter(_, p7, p8) -- line: 35
    local v3 = p7:FindFirstChild("Animate", true)

    if v3 ~= nil then
        v3 = v3:FindFirstChild(p8)
    end

    local n1 = 0
    local child

    if v3 ~= nil then
        for v4, child2 in (v3:GetChildren()) do
            local _ = v4 - 1
            local Weight = child2:FindFirstChild("Weight")

            if Weight ~= nil then
                Weight = Weight.Value
            end

            if Weight == nil then
                Weight = 1
            end

            if n1 < Weight then
                n1 = Weight
                child = child2
            end
        end
    end

    return child
end

function self.playAnimation(_, p10, p11, p12) -- line: 68
    -- upvalues: AnimationUtil (copy), self (copy)
    local v5 = AnimationUtil:playAnimation(p10, self:getAssetId(p11), p12)

    if v5 then
        self:stopIfLoadFails(v5)
    end

    return v5
end

function self.stopIfLoadFails(_, p14) -- line: 75
    -- upvalues: ContentProvider (copy), RunService (copy)
    local Animation = p14.Animation

    if Animation ~= nil then
        Animation = Animation.AnimationId
    end

    if Animation == nil or p14.Length > 0 or RunService:IsServer() then
        return nil
    end

    task.spawn(function() -- line: 84
        -- upvalues: p14 (copy), Animation (ref), ContentProvider (copy)
        local n2 = 0
        local v6 = false

        while true do
            if v6 then
                n2 += 1
            else
                v6 = true
            end

            if n2 < 10 then
                task.wait(1)

                if p14.IsPlaying then
                    if p14.Length > 0 then
                        break
                    end

                    if ContentProvider:GetAssetFetchStatus(Animation) == Enum.AssetFetchStatus.Failure then
                        p14:Stop(0)

                        return nil
                    end

                    continue
                end

                break
            end

            return
        end

        return nil
    end)
end

return {
    getAnimation = function(p15) -- getAnimation | line: 110
        -- upvalues: make (copy), self (copy)
        return make("Animation", {
            AnimationId = self:getAssetId(p15)
        })
    end,
    getAnimationFromAssetId = function(p16) -- getAnimationFromAssetId | line: 115
        -- upvalues: make (copy)
        return make("Animation", {
            AnimationId = p16
        })
    end,
    GameAnimationUtil = self
}
