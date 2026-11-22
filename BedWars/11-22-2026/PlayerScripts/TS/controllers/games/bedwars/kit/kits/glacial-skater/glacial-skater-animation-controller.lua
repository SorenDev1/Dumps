-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCharacter = out.RandomUtil, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local SkatingSpeedAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").SkatingSpeedAttr
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GlacialSkaterBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "glacial-skater-balance").GlacialSkaterBalance
local SkatingAttributeValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "skating-attribute-values").SkatingAttributeValues
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "GlacialSkaterAnimationController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.GLACIAL_SKATER)
    p1.Name = "GlacialSkaterAnimationController"
    p1.playerJumpAnimationTrack = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 45
end

function self.onKitLocalDeactivated(_) -- line: 47
end

function self.onKitReplicationActivated(p6, p7) -- line: 49
    -- upvalues: default (copy), RandomUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient2 (copy), Workspace (copy), SkatingSpeedAttr (copy), BedwarsKit (copy), GlacialSkaterBalance (copy), SkatingAttributeValues (copy), GameSound (copy), GetAttribute (copy)
    p7:GiveTask(WatchCharacter(function(p8, p9, p10) -- line: 50
        -- upvalues: p6 (copy), p7 (copy), default (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Workspace (copy), SkatingSpeedAttr (copy), BedwarsKit (copy), GlacialSkaterBalance (copy), SkatingAttributeValues (copy), GameSound (copy), GetAttribute (copy)
        if not KnitClient2.Controllers.KitController:isUsingKit(p8, BedwarsKit.GLACIAL_SKATER) then
            return nil
        end

        local v3 = p9:WaitForChild("Humanoid", 5)

        if v3 then
            local v4 = p6:setUpAnimationTrack(p8)

            if if v4 == nil then v4 else v4.jumpTrack then
                p10:GiveTask(v4.jumpTrack)
            end

            if if v4 == nil then v4 else v4.fastSkate then
                p10:GiveTask(v4.fastSkate)
            end

            if if v4 == nil then v4 else v4.mediumSkate then
                p10:GiveTask(v4.mediumSkate)
            end

            if if v4 == nil then v4 else v4.slowSkate then
                p10:GiveTask(v4.slowSkate)
            end

            if not v4 then
                return nil
            end

            for v5, v6 in {
                    v4.slowSkate,
                    v4.mediumSkate,
                    v4.fastSkate
                } do
                local _ = v5 - 1

                p10:GiveTask(v6:GetMarkerReachedSignal("step"):Connect(function() -- line: 98
                    -- upvalues: p9 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.ICE_SKATING_FOOTSTEP_1, GameSound.ICE_SKATING_FOOTSTEP_2, GameSound.ICE_SKATING_FOOTSTEP_3, GameSound.ICE_SKATING_FOOTSTEP_4, GameSound.ICE_SKATING_FOOTSTEP_5, GameSound.ICE_SKATING_FOOTSTEP_6), {
                        volumeMultiplier = 0.2,
                        position = p9:GetPivot().Position
                    })
                end))
            end

            local slowSkate

            p10:GiveTask(v3.Running:Connect(function(p11) -- line: 109
                -- upvalues: p9 (copy), v4 (copy), slowSkate (ref), SkatingSpeedAttr (copy), GlacialSkaterBalance (copy), SkatingAttributeValues (copy), GetAttribute (copy)
                if p11 < GlacialSkaterBalance.MOVEMENT_SPEED_MIN then
                    local slowSkate2 = slowSkate

                    if slowSkate2 ~= nil then
                        slowSkate2:Stop()
                    end

                    slowSkate = nil

                    return nil
                end

                local v7 = GetAttribute(p9, SkatingSpeedAttr) or SkatingAttributeValues.SkatingSpeed.SLOW
                local slowSkate2 = v4.slowSkate

                if v7 == SkatingAttributeValues.SkatingSpeed.SLOW then
                    slowSkate2 = v4.slowSkate
                elseif v7 == SkatingAttributeValues.SkatingSpeed.MEDIUM then
                    slowSkate2 = v4.mediumSkate
                elseif v7 == SkatingAttributeValues.SkatingSpeed.FAST then
                    slowSkate2 = v4.fastSkate
                end

                if slowSkate == slowSkate2 then
                    return
                end

                local slowSkate3 = slowSkate

                if slowSkate3 ~= nil then
                    slowSkate3:Stop()
                end

                slowSkate = slowSkate2
                slowSkate:Play()
            end))
            p10:GiveTask(v3.StateChanged:Connect(function(p12, p13) -- line: 143
                -- upvalues: v4 (copy), slowSkate (ref)
                if p12 == Enum.HumanoidStateType.Running then
                    local slowSkate2 = slowSkate

                    if slowSkate2 ~= nil then
                        slowSkate2:Stop()
                    end

                    slowSkate = nil
                elseif p13 == Enum.HumanoidStateType.Landed and v4.jumpTrack.IsPlaying or p13 == Enum.HumanoidStateType.Running then
                    v4.StopJump()
                end
            end))
            p7:GiveTask(p10)

            return
        end

        if p8.Character == p9 and p9:IsDescendantOf(Workspace) then
            default.Warn("Timed out waiting for " .. p9:GetFullName() .. ".Humanoid")
        end

        return nil
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 157
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 159
end

function self.onAbilityUsed(_, _, _) -- line: 161
end

function self.playJumpAnimation(p21, p22) -- line: 163
    p21:spinJumpInvisibility(p22)

    local v8 = p21.playerJumpAnimationTrack[p22]

    if v8 ~= nil then
        v8:Play(nil, nil, 3)
    end
end

function self.setUpAnimationTrack(p23, p24) -- line: 172
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local Character = p24.Character

    if not Character then
        return nil
    end

    Character.Humanoid:WaitForChild("Animator", 5)

    local Animator = Character.Humanoid.Animator

    if not Animator then
        return nil
    end

    local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKATING_SLOW))

    track.Looped = true
    track.Priority = Enum.AnimationPriority.Movement

    local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKATING_MEDIUIM))

    track2.Looped = true
    track2.Priority = Enum.AnimationPriority.Movement

    local track3 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKATING_FAST))

    track3.Looped = true
    track3.Priority = Enum.AnimationPriority.Movement

    local track4 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKATING_SPIN_JUMP))

    track4.Priority = Enum.AnimationPriority.Movement
    track4.Looped = false
    p23.playerJumpAnimationTrack[Character] = track4

    return {
        slowSkate = track,
        mediumSkate = track2,
        fastSkate = track3,
        jumpTrack = track4,
        StopSkate = function() -- StopSkate | line: 202
            -- upvalues: track (copy), track2 (copy), track3 (copy)
            track:Stop()
            track2:Stop()
            track3:Stop()
        end,
        StopJump = function() -- StopJump | line: 207
            -- upvalues: track4 (copy)
            track4:Stop()
        end
    }
end

function self.spinJumpInvisibility(_, p26) -- line: 212
    -- upvalues: RuntimeLib (copy), KnitClient (copy), EntityUtil (copy), GlacialSkaterBalance (copy)
    local v9 = EntityUtil:getEntity(p26)

    if v9 ~= nil then
        v9 = v9:getInstance()
    end

    if not v9 then
        return nil
    end

    local t5 = {
        transparency = 0.7
    }

    KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(v9):addModifier(t5)
    RuntimeLib.Promise.delay(GlacialSkaterBalance.DODGE_BUFFER_TIME):andThen(function() -- line: 225
        -- upvalues: v9 (ref), t5 (copy), KnitClient (copy)
        KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(v9):removeModifier(t5)
    end)
end

KnitClient.CreateController(self.new())

return nil
