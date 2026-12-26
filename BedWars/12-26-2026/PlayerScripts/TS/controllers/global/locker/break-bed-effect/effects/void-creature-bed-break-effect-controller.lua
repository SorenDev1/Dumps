-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local Tween = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").Tween
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "VoidCreatureBedBreakEffect"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.VOID_CREATURES)
    p1.Name = "VoidCreatureBedBreakEffect"
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 44
    p3.maid:GiveTask(task.spawn(function() -- line: 45
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        return p3:createEffect(p5, p6, p7)
    end))
end

function self.createEffect(p8, p9, p10, p11) -- line: 49
    -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), Tween (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v4 = Maid.new()

    p8.maid:GiveTask(v4)

    local v5 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p10)

    v4:GiveTask(v5)
    v5:PivotTo(p9)
    v5.Parent = Workspace

    local v6 = v5:WaitForChild("Root", 1)

    if not (if v6 == nil then v6 else v6:IsA("BasePart")) then
        default.Warn("[VoidCreatureBedBreakEffect] Missing Root block on " .. v5:GetFullName())
        v5:Destroy()
        v4:DoCleaning()

        return nil
    end

    local v8 = p11 + Vector3.new(math.random(15, 20), 2, math.random(15, 20))
    local v9 = math.random(0, 100)
    local Unit = (p11 - v8).Unit

    if v9 < 70 then
        local clone = ReplicatedStorage.Assets.Effects.VoidPortal:Clone()

        v4:GiveTask(clone)
        clone:PivotTo(CFrame.new(v8))
        clone.Parent = Workspace
        task.wait(0.5)

        local clone2 = ReplicatedStorage.Assets.Misc.VoidCrab:Clone()

        v4:GiveTask(clone2)
        clone2:PivotTo(CFrame.new(v8, p11))
        clone2.Parent = Workspace

        local v10 = AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.VOID_CRAB_WALKING))

        if v10 then
            v4:GiveTask(v10)
        end

        local function v11(p12) -- line: 88
            -- upvalues: clone2 (copy)
            clone2:PivotTo(p12)
        end

        local _CFrame = clone2.PrimaryPart.CFrame
        local v12 = Unit * 10
        local v13 = Tween(1, InQuad, v11, _CFrame, CFrame.new(p11 - v12, p11))

        v4:GiveTask(function() -- line: 95
            -- upvalues: v13 (copy)
            return v13:Cancel()
        end)
        task.wait(1)
        clone:Destroy()

        if v10 ~= nil then
            v10:Stop()
        end

        local v14 = clone2:WaitForChild("TargetBeam", 3)
        local v15 = clone2:WaitForChild("BlastBeam", 3)
        local v16 = not (if v14 == nil then v14 else v14:IsA("Beam"))

        if not v16 then
            v16 = not (if v15 == nil then v15 else v15:IsA("Beam"))
        end

        if v16 then
            default.Warn("[VoidCreatureBedBreakEffect] Missing beam attachments on " .. clone2:GetFullName())
            clone2:Destroy()
            v4:DoCleaning()

            return nil
        end

        local v17 = AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.VOID_CRAB_BEAM_ATTACK))

        if v17 then
            v4:GiveTask(v17)
        end

        v4:GiveTask(AudioManager:playAudio(GameSound.VOID_CRAB_BEAM_ATTACK, {
            rollOffMaxDistance = 100,
            position = p11,
            category = AudioCategory.COSMETICS
        }))

        local v18 = make("Attachment", {
            Parent = v6
        })

        v14.Attachment1 = v18
        v15.Attachment1 = v18
        v14.Enabled = true

        if v17 then
            v4:GiveTask(v17:GetMarkerReachedSignal("blast"):Connect(function() -- line: 140
                -- upvalues: p8 (copy), v4 (copy), v5 (copy), v6 (copy), v14 (copy), v15 (copy), Linear (copy), Tween (copy)
                v14.Enabled = false
                v15.Enabled = true

                local v19 = Tween(0.1, Linear, function(p13) -- line: 143
                    -- upvalues: v15 (copy)
                    v15.Width0 = 0.1 + p13 * 0.4
                    v15.Width1 = 0.2 + p13 * 0.6
                end)

                v4:GiveTask(function() -- line: 147
                    -- upvalues: v19 (copy)
                    return v19:Cancel()
                end)
                v4:GiveTask(task.delay(0.3, function() -- line: 150
                    -- upvalues: p8 (copy), v4 (copy), v5 (copy), v6 (copy), v15 (copy), Linear (copy), Tween (copy)
                    if not v15.Parent then
                        return nil
                    end

                    p8:createBedDebris(v6, true, {
                        Color3.fromRGB(255, 0, 0),
                        Color3.fromRGB(204, 0, 255)
                    })
                    v5:Destroy()

                    local v20 = Tween(0.05, Linear, function(p14) -- line: 156
                        -- upvalues: v15 (copy)
                        v15.Width0 = 0.5 * (1 - p14)
                        v15.Width1 = 0.8 * (1 - p14)
                    end)

                    v4:GiveTask(function() -- line: 160
                        -- upvalues: v20 (copy)
                        return v20:Cancel()
                    end)
                    v4:GiveTask(task.delay(1, function() -- line: 163
                        -- upvalues: v4 (copy)
                        return task.defer(function() -- line: 164
                            -- upvalues: v4 (copy)
                            return v4:DoCleaning()
                        end)
                    end))
                end))
            end))
        end

        v4:GiveTask(task.delay(6, function() -- line: 171
            -- upvalues: v4 (copy)
            return task.defer(function() -- line: 172
                -- upvalues: v4 (copy)
                return v4:DoCleaning()
            end)
        end))
    else
        local clone = ReplicatedStorage.Assets.Effects.VoidPortal:Clone()

        v4:GiveTask(clone)
        clone:PivotTo(CFrame.new(v8))
        clone.Parent = Workspace
        task.wait(0.5)

        local clone2 = ReplicatedStorage.Assets.Misc.VoidHound:Clone()

        v4:GiveTask(clone2)
        clone2:PivotTo(CFrame.new(v8, p11))
        clone2.Parent = Workspace

        local v21 = AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_WALK))

        if v21 then
            v4:GiveTask(v21)
        end

        local function v22(p15) -- line: 190
            -- upvalues: clone2 (copy)
            clone2:PivotTo(p15)
        end

        local _CFrame = clone2.PrimaryPart.CFrame
        local v23 = Unit * 7
        local v24 = Tween(1, InQuad, v22, _CFrame, CFrame.new(p11 - v23, p11))

        v4:GiveTask(function() -- line: 197
            -- upvalues: v24 (copy)
            return v24:Cancel()
        end)
        task.wait(1)
        clone:Destroy()

        if v21 ~= nil then
            v21:Stop()
        end

        local v25 = AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_ATTACK_4))

        if v25 then
            v4:GiveTask(v25)
        end

        v4:GiveTask(AudioManager:playAudio(GameSound.VOID_HOUND_TAIL_ATTACK, {
            rollOffMaxDistance = 100,
            position = p11,
            category = AudioCategory.COSMETICS
        }))
        v4:GiveTask(task.delay(2, function() -- line: 215
            -- upvalues: p8 (copy), v5 (copy), v6 (copy)
            p8:createBedDebris(v6)
            v5:Destroy()
        end))
        v4:GiveTask(task.delay(3, function() -- line: 219
            -- upvalues: v4 (copy)
            return task.defer(function() -- line: 220
                -- upvalues: v4 (copy)
                return v4:DoCleaning()
            end)
        end))
    end
end

KnitClient.CreateController(self.new())

return nil
