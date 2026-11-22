-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, InOutSine = v1.InOutExpo, v1.InOutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "AuroraBlastKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 37
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 41
    -- upvalues: AnimationUtil (copy), AudioManager (copy), InOutExpo (copy), InOutSine (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    v4:GiveTask(clone)
    KillEffect.hideCharacter(p3, p5)

    local Humanoid = clone:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    local v5 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(AnimationType.RAVEN_ATTACK_KILL_EFFECT), {
        looped = false
    })

    v4:GiveTask(function() -- line: 58
        -- upvalues: v5 (copy)
        local v6 = v5

        if v5 ~= nil then
            v6 = v5:Destroy()
        end

        return v6
    end)

    local clone2 = ReplicatedStorage.Assets.Effects.AuroraBlast:Clone()

    clone2:PivotTo(p6)
    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local aurora, blast = clone2.aurora, clone2.blast
    local start, v7, starthead, endhead = aurora.start, aurora["end"], aurora.starthead, aurora.endhead
    local blast2 = blast.blast
    local Position = p6.Position
    local v8 = Position + Vector3.new(-6, 0, 6)
    local v9 = Position + Vector3.new(6, 0, -6)
    local v10 = Position + Vector3.new(6, 0, 6)
    local v11 = Position + Vector3.new(-6, 0, -6)

    start.WorldPosition = Position
    v7.WorldPosition = Position
    starthead.WorldPosition = Position
    endhead.WorldPosition = Position
    blast2.WorldPosition = Position

    local v12 = default(2.5, InOutExpo, function(p7) -- line: 91
        -- upvalues: start (copy), v7 (copy), starthead (copy), endhead (copy), Position (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy)
        start.WorldPosition = Position:Lerp(v8, p7)
        v7.WorldPosition = Position:Lerp(v9, p7)
        starthead.WorldPosition = Position:Lerp(v10, p7)
        endhead.WorldPosition = Position:Lerp(v11, p7)
    end, 0, 1)

    v12:Play()
    v4:GiveTask(function() -- line: 99
        -- upvalues: v12 (copy)
        if v12.Running then
            v12:Cancel()
        end
    end)

    local v13 = AudioManager:playAudio(GameSound.WIND_TUNNEL_FLYING, {
        volumeMultiplier = 0.5,
        looped = true,
        position = clone:GetPivot().Position
    })

    AudioManager:tweenAudioVolume(v13, 0.5, 0.5)
    v4:GiveTask(function() -- line: 110
        -- upvalues: v13 (copy), AudioManager (copy)
        AudioManager:tweenAudioVolume(v13, 0, 0.5)
        task.delay(0.5, function() -- line: 112
            -- upvalues: v13 (copy)
            v13:Destroy()
        end)
    end)
    v4:GiveTask(task.delay(2.6, function() -- line: 116
        -- upvalues: v4 (copy), clone (copy), aurora (copy), blast (copy), start (copy), v7 (copy), starthead (copy), endhead (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy), AudioManager (copy), InOutSine (copy), TweenService (copy), default (copy), GameSound (copy), EffectUtil (copy)
        AudioManager:playAudio(GameSound.COMET_VOLLEY_HERO_ORE, {
            position = clone:GetPivot().Position
        })
        EffectUtil:playInstanceEffects({
            blast
        }, {
            particleMultiplier = 3
        })

        local v14 = v8 + Vector3.new(-2, 0, 2)
        local v15 = v9 + Vector3.new(2, 0, -2)
        local v16 = v10 + Vector3.new(2, 0, 2)
        local v17 = v11 + Vector3.new(-2, 0, -2)
        local v18 = default(0.5, InOutSine, function(p8) -- line: 132
            -- upvalues: v14 (copy), v15 (copy), v16 (copy), v17 (copy), start (copy), v7 (copy), starthead (copy), endhead (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy)
            start.WorldPosition = v8:Lerp(v14, p8)
            v7.WorldPosition = v9:Lerp(v15, p8)
            starthead.WorldPosition = v10:Lerp(v16, p8)
            endhead.WorldPosition = v11:Lerp(v17, p8)
        end, 0, 1)

        v18:Play()
        v4:GiveTask(function() -- line: 139
            -- upvalues: v18 (copy)
            if v18.Running then
                v18:Cancel()
            end
        end)
        EffectUtil:tweenEffectTransparency({
            aurora
        }, 1, 0.5)
        clone:BreakJoints()

        local Descendants = clone:GetDescendants()

        local function v19(p9) -- line: 147
            if not p9:IsA("BasePart") then
                return
            end

            p9.CanCollide = false
            p9.AssemblyLinearVelocity = Vector3.new(math.random(), 0.5 + math.random() * 0.1, math.random()).Unit * Vector3.new(math.random(50, 100), math.random(100, 200), math.random(50, 100))
        end

        for v24, v25 in Descendants do
            v19(v25, v24 - 1, Descendants)
        end

        v4:GiveTask(task.delay(0.5, function() -- line: 158
            -- upvalues: clone (copy), TweenService (copy)
            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Material = Enum.Material.Neon
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                        Transparency = 1
                    }):Play()
                elseif descendant:IsA("Decal") then
                    TweenService:Create(descendant, TweenInfo.new(0.5), {
                        Transparency = 1
                    }):Play()
                end
            end
        end))
    end))
    v4:GiveTask(task.delay(5.1, function() -- line: 173
        -- upvalues: v4 (copy)
        v4:DoCleaning()
    end))

    return v4
end

return self
