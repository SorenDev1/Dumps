-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "VoidDragonAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidDragonAnimationController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: WatchCharacter (copy), KnitClient2 (copy), KnitController (copy), BedwarsKit (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4) -- line: 31
        -- upvalues: p2 (copy), KnitClient2 (copy), BedwarsKit (copy)
        if not KnitClient2.Controllers.KitController:isUsingKit(p3, BedwarsKit.VOID_DRAGON) then
            return nil
        end

        local v3 = p4:WaitForChild("Humanoid", 5)

        if not v3 then
            return nil
        end

        local v4 = p2:setUpAnimationTrack(p3)

        if v4 == nil then
            return nil
        end

        local flyingTrack, v5

        v3.Running:Connect(function() -- line: 46
            -- upvalues: v4 (copy), flyingTrack (ref), v5 (ref)
            if flyingTrack then
                flyingTrack:Stop()
            end

            if v5 then
                v5:Stop()
            end

            local runningTrack = v4.runningTrack

            if runningTrack ~= nil then
                runningTrack:Play()
            end

            v5 = v4.runningTrack
        end)
        v3.FreeFalling:Connect(function() -- line: 59
            -- upvalues: p3 (copy), v4 (copy), flyingTrack (ref), v5 (ref)
            local VoidDragon = p3:GetAttribute("VoidDragon")
            local v6 = true

            if VoidDragon == 0 then
            elseif VoidDragon ~= VoidDragon or VoidDragon == "" then
            elseif VoidDragon then
                local flyingTrack2 = flyingTrack

                if flyingTrack2 ~= nil then
                    flyingTrack2:Stop()
                end

                v6 = false
            end

            if v6 then
                return
            end

            local v7 = v5

            if v7 ~= nil then
                v7:Stop()
            end

            local flyingTrack2 = v4.flyingTrack

            if flyingTrack2 ~= nil then
                flyingTrack2:Play()
            end

            local wingsFlyingTrack = v4.wingsFlyingTrack

            if wingsFlyingTrack ~= nil then
                wingsFlyingTrack:Play()
            end

            flyingTrack = v4.flyingTrack
            v5 = v4.wingsFlyingTrack
        end)
        v3.StateChanged:Connect(function(p5, p6) -- line: 82
            -- upvalues: flyingTrack (ref), v5 (ref)
            if p6 ~= Enum.HumanoidStateType.Landed or p5 ~= Enum.HumanoidStateType.Freefall then
                return
            end

            local flyingTrack2 = flyingTrack

            if flyingTrack2 ~= nil then
                flyingTrack2:Stop()
            end

            local v8 = v5

            if v8 ~= nil then
                v8:Stop()
            end
        end)
    end)
end

function self.setUpAnimationTrack(_, p8) -- line: 96
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local Character = p8.Character

    if not Character then
        return nil
    end

    local Animator = Character.Humanoid.Animator

    if not Animator then
        return nil
    end

    local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_DRAGON_FLYING))
    local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_DRAGON_GLIDE))

    track:AdjustSpeed(0.1)
    track2.Priority = Enum.AnimationPriority.Movement
    track.Priority = Enum.AnimationPriority.Movement

    local track3 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_DRAGON_IDLE))

    track3.Priority = Enum.AnimationPriority.Idle

    local track4 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.VOID_DRAGON_RUNNING))

    track4.Priority = Enum.AnimationPriority.Movement

    return {
        flyingTrack = track,
        wingsFlyingTrack = track2,
        idleTrack = track3,
        runningTrack = track4
    }
end

KnitClient.CreateController(self.new())

return nil
