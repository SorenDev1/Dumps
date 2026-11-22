-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "ShotByCupidKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 33
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 37
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), ModelUtil (copy), WeldUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local track = clone.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.CUPID_BOT_SHOOT_R15_IDLE_START))
    local track2 = clone.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.CUPID_BOT_SHOOT_R15_IDLE_LOOP))

    track2.Looped = true
    v3:GiveTask(track)
    v3:GiveTask(track2)
    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Effects.CupidBow:Clone()
    local _CFrame = CFrame
    local Position = p6.Position
    local v4 = CFrame.Angles(0, -2.356194490192345, 0)
    local LookVector = p6.LookVector
    local v5 = _CFrame.lookAt(Position + v4 * LookVector * Vector3.new(8, 0, 8) + Vector3.new(0, 5, 0), p6.Position) * CFrame.Angles(1.5707963267948966, 0, 4.71238898038469)

    clone2:PivotTo(v5)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local clone3 = ReplicatedStorage.Assets.Effects.CupidArrow:Clone()

    clone3:PivotTo(v5)

    local PrimaryPart = clone3.PrimaryPart

    PrimaryPart.Anchored = true
    clone3.Parent = Workspace
    v3:GiveTask(clone3)
    AudioManager:playAudio(GameSound.BOW_DRAW, {
        position = v5.Position,
        category = AudioCategory.COSMETICS
    })

    local v6 = GameAnimationUtil:playAnimation(clone2.AnimationController.Animator, AnimationType.CUPID_BOW_SHOOT, {
        looped = false,
        speed = 2
    })

    if v6 then
        v3:GiveTask(v6:GetMarkerReachedSignal("release"):Connect(function() -- line: 79
            -- upvalues: p6 (copy), v3 (copy), clone (copy), track (copy), track2 (copy), clone2 (copy), v5 (copy), clone3 (copy), PrimaryPart (copy), RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), ModelUtil (copy), WeldUtil (copy)
            AudioManager:playAudio(GameSound.BOW_FIRE, {
                position = v5.Position
            })

            local v7 = GameAnimationUtil:playAnimation(clone.Humanoid.Animator, AnimationType.CUPID_BOT_SHOOT_R15_RECOIL)

            v3:GiveTask(task.spawn(function() -- line: 84
                -- upvalues: v7 (copy), p6 (copy), v3 (copy), clone (copy), track (copy), track2 (copy), clone2 (copy), v5 (copy), clone3 (copy), PrimaryPart (copy), RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), ModelUtil (copy), WeldUtil (copy)
                local v8 = CFrame.new(p6.Position) * v5.Rotation
                local v9 = default(0.2, Linear, function(p7) -- line: 89
                    -- upvalues: v8 (copy), v5 (copy), clone3 (copy)
                    clone3:PivotTo(v5:Lerp(v8, p7))
                end)

                v3:GiveTask(task.spawn(function() -- line: 92
                    -- upvalues: v8 (copy), v9 (copy), v7 (copy), v3 (copy), clone (copy), track (copy), track2 (copy), clone2 (copy), clone3 (copy), PrimaryPart (copy), RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), ModelUtil (copy), WeldUtil (copy)
                    v9:Wait()
                    AudioManager:playAudio(GameSound.ARROW_HIT, {
                        position = v8.Position,
                        category = AudioCategory.COSMETICS
                    })

                    local clone4 = ReplicatedStorage.Assets.Effects.HeartParticle:Clone()

                    GameQueryUtil:setQueryIgnored(clone4, true)
                    clone4.CFrame = v8
                    clone4.Parent = Workspace
                    v3:GiveTask(clone4)
                    WeldUtil:weldAccessory(clone, (ReplicatedStorage.Assets.Misc.HeartEyes:Clone()))

                    local v10 = RuntimeLib.Promise.defer(function() -- line: 105
                        -- upvalues: clone4 (copy)
                        local n1 = 0
                        local v11 = false

                        while true do
                            if v11 then
                                n1 += 1
                            else
                                v11 = true
                            end

                            if n1 < 5 then
                                clone4.Attachment.Heart:Emit(10)
                                clone4.Attachment.Glow:Emit(10)
                                continue
                            end

                            break
                        end
                    end)

                    v3:GiveTask(function() -- line: 123
                        -- upvalues: v10 (copy)
                        return v10:cancel()
                    end)

                    local v12 = clone:FindFirstChild("Waist", true)

                    if if v12 == nil then v12 else v12.Part1 then
                        WeldUtil:weldPartsWithJoint(PrimaryPart, v12.Part1, "Motor6D")
                        PrimaryPart.Anchored = false
                    end

                    if v7 then
                        v3:GiveTask(v7.Stopped:Once(function() -- line: 136
                            -- upvalues: v3 (copy), clone (copy), track (copy), track2 (copy), clone2 (copy), clone3 (copy), ModelUtil (copy)
                            track:Play(0)
                            v3:GiveTask(track.Stopped:Once(function() -- line: 138
                                -- upvalues: track2 (copy)
                                track2:Play(0)
                            end))
                            v3:GiveTask(task.delay(2, function() -- line: 141
                                -- upvalues: clone (copy), clone2 (copy), clone3 (copy), ModelUtil (copy)
                                ModelUtil.tweenModelTransparency(clone, 1, 1)
                                ModelUtil.tweenModelTransparency(clone3, 1, 1)
                                ModelUtil.tweenModelTransparency(clone2, 1, 1)
                            end))
                        end))
                    end
                end))
                v9:Play()
                v3:GiveTask(function() -- line: 150
                    -- upvalues: v9 (copy)
                    return v9:Cancel()
                end)
            end))
        end))
    end

    task.delay(7, function() -- line: 156
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
