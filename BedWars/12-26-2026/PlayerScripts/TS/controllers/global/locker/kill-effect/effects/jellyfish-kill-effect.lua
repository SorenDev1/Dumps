-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, InQuad, OutQuad = v1.InOutQuad, v1.InQuad, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "JellyfishKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 42
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), InOutQuad (copy), InQuad (copy), OutQuad (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v4 = Maid.new()
    local v5 = RuntimeLib.Promise.new(function() -- line: 44
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), v4 (copy), default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), InOutQuad (copy), InQuad (copy), OutQuad (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
        local clone = ReplicatedStorage.Assets.Misc.Jellyfish:Clone()

        if not clone:WaitForChild("RootPart", 3) then
            default.Warn("[JellyfishKillEffect] Missing RootPart on jellyfish model")
            clone:Destroy()

            return nil
        end

        v4:GiveTask(clone)
        p5.Archivable = true

        local clone2 = p5:Clone()

        clone2.HumanoidRootPart.Anchored = true
        clone2.Parent = Workspace
        v4:GiveTask(clone2)

        local _DamageHighlight_ = clone2:FindFirstChild("_DamageHighlight_")

        if _DamageHighlight_ then
            _DamageHighlight_:Destroy()
        end

        KillEffect.hideCharacter(p3, p5)

        local t4 = {
            GameSound.JELLYFISH_DEPLOY_1,
            GameSound.JELLYFISH_DEPLOY_2,
            GameSound.JELLYFISH_DEPLOY_3
        }
        local _ = {
            GameSound.JELLYFISH_ZAP_1,
            GameSound.JELLYFISH_ZAP_2
        }
        local _ = {
            GameSound.JELLYFISH_PULSE_2,
            GameSound.JELLYFISH_PULSE_3,
            GameSound.JELLYFISH_PULSE_4,
            GameSound.JELLYFISH_PULSE_5
        }

        clone:ScaleTo(4)

        local Children = clone:GetChildren()

        local function v6(p7) -- line: 73
            if p7:IsA("MeshPart") then
                p7.LocalTransparencyModifier = 1
            end
        end

        for v7, v8 in Children do
            local _ = v7 - 1

            if v8:IsA("MeshPart") then
                v8.LocalTransparencyModifier = 1
            end
        end

        local Position = p6.Position

        clone:PivotTo(CFrame.new(Position + Vector3.new(0, 15, 0)))
        clone.Parent = Workspace

        local AnimationController = Instance.new("AnimationController")

        AnimationController.Parent = clone

        local Animator = Instance.new("Animator")

        Animator.Parent = AnimationController
        Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_SPAWN))

        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_MOUNT_IDLE))

        Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_ATTACK))
        track:Play()
        task.spawn(function() -- line: 99
            -- upvalues: clone (copy), OutQuad (copy), default2 (copy)
            local Children = clone:GetChildren()

            local function v9(p8) -- line: 101
                -- upvalues: OutQuad (copy), default2 (copy)
                if p8:IsA("MeshPart") then
                    p8.LocalTransparencyModifier = 1
                    default2(1.5, OutQuad, function(p9) -- line: 104
                        -- upvalues: p8 (copy)
                        p8.LocalTransparencyModifier = p9

                        return p8.LocalTransparencyModifier
                    end, 1, 0):Play()
                end
            end

            for v10, v11 in Children do
                v9(v11, v10 - 1, Children)
            end
        end)

        local Position2 = clone:GetPivot().Position

        AudioManager:playAudio(RandomUtil.fromList(unpack(t4)), {
            position = Position2,
            category = AudioCategory.COSMETICS
        })

        local v12 = p6.Position + Vector3.new(0, 0, 0)

        default2(2, InOutQuad, function(p10) -- line: 124
            -- upvalues: clone (copy), Position2 (copy), v12 (copy)
            local v13 = Position2:Lerp(v12, p10)

            clone:PivotTo(CFrame.new(v13))
        end, 0, 1):Play():Wait()
        clone2.Parent = clone

        local v14 = v12 + Vector3.new(0, 200, 0)

        default2(4.5, InQuad, function(p11) -- line: 133
            -- upvalues: clone (copy), v12 (copy), v14 (copy)
            local v15 = v12:Lerp(v14, p11)

            clone:PivotTo(CFrame.new(v15))
        end, 0, 1):Play():Wait()
        v4:Destroy()
    end)

    v4:GiveTask(function() -- line: 140
        -- upvalues: v5 (copy)
        return v5:cancel()
    end)

    return v4
end

return self
