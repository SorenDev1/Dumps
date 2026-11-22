-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, GameQueryUtil, AudioManager = out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InCubic, Linear, OutElastic, OutQuad = v1.InCubic, v1.Linear, v1.OutElastic, v1.OutQuad
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local SingleMotor, Spring = src.SingleMotor, src.Spring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "viewport-portal-magic")
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

Random.new()

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "MirrorKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 43
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 47
    -- upvalues: RuntimeLib (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), InCubic (copy), Linear (copy), OutElastic (copy), OutQuad (copy), SingleMotor (copy), Spring (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), v2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), GameWorldUtil (copy), KillEffect (copy)
    local v5 = Maid.new()

    v5:GiveTask(AudioManager:playAudio(GameSound.MIRROR_EFFECT, {
        rollOffMaxDistance = 100,
        position = p6.Position
    }))
    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(clone)

    local v6 = SingleMotor.new(0)
    local v7 = p6 * CFrame.new(0, -20, 10)
    local clone2 = ReplicatedStorage.Assets.Effects.MagicMirror:Clone()

    for _, child in clone2:GetChildren() do
        if child:IsA("BasePart") then
            child.Anchored = true
            child.CanCollide = false
        end
    end

    GameQueryUtil:setQueryIgnored(clone2, true)
    clone2.Parent = Workspace
    v5:GiveTask(clone2)

    local v8 = v2.createFaces(clone2.PrimaryPart, clone, { Enum.NormalId.Front })
    local v9 = v8[Enum.NormalId.Front]

    if v9 ~= nil then
        v9 = v9.slice.worldModel
    end

    local v10 = make("Part", {
        Parent = v9,
        Anchored = true,
        CanCollide = false,
        Color = Color3.fromRGB(255, 255, 255),
        Size = Vector3.new(256, 1, 256),
        CFrame = v7 * CFrame.new(0, 16.5, 0),
        Material = Enum.Material.SmoothPlastic
    })

    GameQueryUtil:setQueryIgnored(v10, true)
    v5:GiveTask(v10)

    local clone3 = ReplicatedStorage.Assets.Effects.FloorShadow:Clone()

    clone3.Anchored = true
    clone3.CanCollide = false
    GameQueryUtil:setQueryIgnored(clone3, true)
    clone3.Size = Vector3.new(8, 1, 5)

    local v11 = v8[Enum.NormalId.Front]

    clone3.Parent = if v11 ~= nil then v11.slice.worldModel else v11
    clone3.CFrame = v7 * CFrame.new(0, 16.55, 1.5)
    v5:GiveTask(clone3)
    v8[Enum.NormalId.Front].slice.viewportFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v8[Enum.NormalId.Front].slice.viewportFrame.BackgroundTransparency = 0
    v8[Enum.NormalId.Front].slice.viewportFrame.LightColor = Color3.fromRGB(255, 255, 255)

    for _, v12 in v8 do
        AnimationUtil:playAnimation(v12.slice.clone.Humanoid.Animator, "rbxassetid://507766388")
    end

    AnimationUtil:playAnimation(clone.Humanoid.Animator, "rbxassetid://507766388")

    local v13 = RuntimeLib.Promise.new(function() -- line: 127
        -- upvalues: p6 (copy), v5 (copy), clone (copy), v6 (copy), v7 (copy), clone2 (copy), v8 (copy), v10 (copy), GameQueryUtil (copy), InCubic (copy), Linear (copy), OutElastic (copy), OutQuad (copy), Spring (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameWorldUtil (copy)
        local v14 = p6 * CFrame.new(0, 0, 10)

        default(0.1, OutElastic, function(p7) -- line: 132
            -- upvalues: v14 (copy), v7 (copy), clone2 (copy)
            clone2:PivotTo(v7:Lerp(v14, p7))
        end, 0, 1):Wait()

        local v15

        default(0.2, OutQuad, function(p8) -- line: 138
            -- upvalues: v14 (copy), v15 (ref), p6 (copy), clone (copy), v6 (copy), v8 (copy), Spring (copy)
            local v16 = p6:Lerp(p6 * CFrame.new(0, 0, 12), p8)
            local v18 = v16.Position - (v14 * CFrame.new(0, 0, -1)).Position

            if v15 then
                local v19 = v16.Position - v15.Position

                v6:setGoal(Spring.new(math.rad(v19.Magnitude * 50), {
                    dampingRatio = 0.75,
                    frequency = 15
                }))
            end

            if v14.LookVector:Dot(v18) < 0 then
                clone:PivotTo(CFrame.new(1e999, 1e999, 1e999))
            elseif clone.PrimaryPart then
                local v21 = v16 * CFrame.Angles(v6:getValue(), 0, 0)

                v15 = v21
                clone:PivotTo(v21)
            end

            for _, v22 in v8 do
                local v23 = v16 * CFrame.Angles(v6:getValue(), 0, 0)

                v15 = v23

                local clone = v22.slice.clone

                if clone ~= nil then
                    clone:PivotTo(v23)
                end
            end
        end, 0, 1):Wait()

        for _, v24 in v8 do
            local v25 = p6 * CFrame.new(0, 0, 12)
            local clone = v24.slice.clone

            if clone ~= nil then
                clone:PivotTo(v25)
            end
        end

        task.wait(0.1)

        local v26 = GameAnimationUtil:playAnimation(v8[Enum.NormalId.Front].slice.clone.Humanoid.Animator, AnimationType.MIRROR_KILL_EFFECT, {
            looped = false
        })

        if v26 == nil then
            return nil
        end

        v26:AdjustSpeed(2)

        local function v27() -- line: 196
            -- upvalues: clone2 (copy)
            for _, child in clone2.Part.Attachment:GetChildren() do
                if child:IsA("ParticleEmitter") then
                    child:Emit((child:GetAttribute("EmitCount")))
                end
            end
        end

        task.delay(0.175, function() -- line: 204
            -- upvalues: v27 (copy)
            return v27()
        end)
        task.delay(0.6083, function() -- line: 207
            -- upvalues: v27 (copy)
            return v27()
        end)
        task.delay(0.975, function() -- line: 210
            -- upvalues: v27 (copy)
            return v27()
        end)

        local v28 = default(v26.Length / 2 - 0.8, Linear, function(p9) -- line: 213
            -- upvalues: v8 (copy), v10 (copy)
            v8[Enum.NormalId.Front].slice.viewportFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(171, 33, 33), p9)
            v8[Enum.NormalId.Front].slice.viewportFrame.LightColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(255, 0, 0), p9)
            v10.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(153, 56, 79), p9)
        end, 0, 1)

        v5:GiveTask(function() -- line: 220
            -- upvalues: v28 (copy)
            v28:Cancel()
        end)

        local n1 = 0
        local connection = RunService.Heartbeat:Connect(function(p10) -- line: 224
            -- upvalues: v26 (copy), n1 (ref), p6 (copy), clone2 (copy), InCubic (copy)
            n1 += p10

            local v29 = v26.TimePosition / (if v26.Length == 0 then 1 else v26.Length)
            local v32 = math.rad(math.sin(n1 * 30) * InCubic(v29, 0.5, 5, 1))
            local v33 = CFrame.new(math.noise(n1 * 20) * InCubic(v29, 0.1, 2, 1), 0, 10)
            local v34 = CFrame.Angles(0, 0, v32)

            clone2:PivotTo(p6 * v33 * v34)
        end)
        local _task = task
        local v35 = if v26 == nil then v26 else v26.Length

        _task.wait(v35 / 2 - 0.2)
        connection:Disconnect()
        clone2:Destroy()

        local clone3 = ReplicatedStorage.Assets.Effects.MagicMirrorExplosion:Clone()

        clone3.Anchored = true
        clone3.CanCollide = false
        clone3.CFrame = p6 * CFrame.new(0, 0, 10)
        GameQueryUtil:setQueryIgnored(clone3, true)
        clone3.Parent = Workspace

        for _, descendant in clone3:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit((descendant:GetAttribute("EmitCount")))
            end
        end

        v5:GiveTask(clone3)
        task.delay(3, function() -- line: 257
            -- upvalues: clone3 (copy)
            local v36 = clone3

            if clone3 ~= nil then
                v36 = clone3:Destroy()
            end

            return v36
        end)

        local clone4 = ReplicatedStorage.Assets.Effects.FracturedMirror:Clone()

        GameQueryUtil:setQueryIgnored(clone4, true)
        clone4:PivotTo(p6 * CFrame.new(0, 0, 10))
        clone4.Parent = Workspace
        v5:GiveTask(clone4)

        for _, descendant in clone4:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false
                descendant.CanCollide = false

                local v37 = GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 0.8726646259971648)

                descendant:ApplyImpulse(v37 * (descendant.AssemblyMass * 50))
                descendant:ApplyAngularImpulse(v37 * (descendant.AssemblyMass * 10))
            end
        end
    end)

    v5:GiveTask(function() -- line: 286
        -- upvalues: v13 (copy)
        return v13:cancel()
    end)
    v5:GiveTask(RunService.Heartbeat:Connect(function() -- line: 289
        -- upvalues: v8 (copy), v2 (copy)
        for _, v38 in v8 do
            v2.update(v38.surfaceGui, {
                viewportFrame = v38.slice.viewportFrame,
                camera = v38.slice.camera
            })
        end
    end))
    v5:GiveTask(function() -- line: 297
        -- upvalues: v8 (copy)
        for _, v39 in v8 do
            v39.surfaceGui:Destroy()
        end
    end)

    return v5
end

return self
