-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InCubic, Linear, OutBack, OutExpo = v1.InCubic, v1.Linear, v1.OutBack, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "viewport-portal-magic")
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "PortalKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 40
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 44
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), InCubic (copy), Linear (copy), OutBack (copy), OutExpo (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), v2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v5 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v5:GiveTask(clone)

    local Descendants = clone:GetDescendants()

    local function v6(p7) -- line: 57
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("GuiObject") or v8:IsA("UIStroke") or v8:IsA("Decal") then
            v8.Transparency = 1
        end
    end

    for v9, descendant in (clone:GetDescendants()) do
        local _ = v9 - 1

        if descendant:IsA("BasePart") and descendant.Transparency ~= 1 and descendant.Position.Y <= clone.PrimaryPart.Position.Y then
            descendant.Transparency = 0.01

            if descendant.Material == Enum.Material.Glass then
                descendant.Material = Enum.Material.SmoothPlastic
            end
        end
    end

    local v10 = RaycastParams.new()

    v10.FilterType = Enum.RaycastFilterType.Exclude
    v10:AddToFilter({
        clone
    })

    local v11 = GameQueryUtil:raycast(p6.Position, (Vector3.new(0, -20, 0)))
    local v12 = if if v11 == nil then v11 else v11.Position then CFrame.new(v11.Position) * CFrame.Angles(p6:ToOrientation(), select(2, p6:ToOrientation()), (select(3, p6:ToOrientation()))) else p6 + Vector3.new(0, -6, 0)
    local v13 = make("Part", {
        Size = Vector3.new(1E-04, 7, 7),
        Rotation = Vector3.new(0, -90, -90),
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Position = v12.Position,
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v13, true)
    v5:GiveTask(v13)

    local t4 = {
        Name = "KillEffectGlass",
        Anchored = true,
        Size = Vector3.new(1.5, 7, 7),
        CanCollide = false,
        Color = Color3.fromRGB(255, 255, 255)
    }
    local v14 = CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)

    t4.CFrame = (v12 - Vector3.new(0, 0.76, 0)) * v14
    t4.Material = Enum.Material.Glass
    t4.Shape = Enum.PartType.Cylinder
    t4.Transparency = 0.999
    t4.Parent = Workspace

    local v15 = make("Part", t4)

    GameQueryUtil:setQueryIgnored(v15, true)
    v5:GiveTask(v15)

    local v16 = v2.createFaces(v13, clone, { Enum.NormalId.Left })

    for _, v17 in v16 do
        local clone = ReplicatedStorage.Assets.Effects.PortalKillEffect.ViewportSkybox:Clone()

        clone.Parent = v17.slice.viewportFrame
        v5:GiveTask(clone)
        make("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v17.slice.viewportFrame
        })

        local clone2 = v17.slice.clone

        if clone2 ~= nil then
            clone2:PivotTo(CFrame.new((Vector3.new(0, 0, 0))))
        end
    end

    local clone2 = ReplicatedStorage.Assets.Effects.PortalKillEffect.PortalParticles:Clone()

    v5:GiveTask(clone2)

    local Size
    local v18 = RuntimeLib.Promise.new(function() -- line: 156
        -- upvalues: p3 (copy), p6 (copy), v5 (copy), clone (copy), v12 (copy), v13 (copy), v15 (copy), v16 (copy), clone2 (copy), Size (ref), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), InCubic (copy), Linear (copy), OutBack (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
        GameAnimationUtil:playAnimation(clone.Humanoid.Animator, AnimationType.SUCKED_INTO_HOLE)
        default(0.4, InCubic, function(p8) -- line: 165
            -- upvalues: clone (copy)
            clone:PivotTo(p8)
        end, p6, p6 + Vector3.new(0, 1, 0)):Wait()
        default(0.7, InCubic, function(p9) -- line: 173
            -- upvalues: clone (copy)
            clone:PivotTo(p9)
        end, p6 + Vector3.new(0, 1, 0), v12)
        clone2:PivotTo(CFrame.new(v13:GetPivot().Position) * CFrame.Angles(0, 0, 1.5707963267948966))
        clone2.Parent = v13
        v5:GiveTask(AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_SPAWN, {
            category = AudioCategory.COSMETICS
        }))

        local v21 = AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_LOOP, {
            rollOffMaxDistance = 100,
            looped = true,
            position = v13:GetPivot().Position,
            category = AudioCategory.COSMETICS
        })

        v5:GiveTask(v21)
        default(0.7, OutBack, function(p10) -- line: 196
            -- upvalues: v13 (copy), Size (ref)
            local v22 = math.noise(os.clock() * 15) * 1.5

            v13.Size = Vector3.new((Size.X + v22) * p10, (Size.Y + v22) * p10, Size.Z)
        end, 0, 1):Wait()

        if clone2.OnOpen then
            EffectUtil:playEffects({
                clone2.OnOpen
            }, nil)
        end

        if clone2.OnOpened then
            EffectUtil:playEffects({
                clone2.OnOpened
            }, nil)
        end

        v5:GiveTask(function() -- line: 208
            -- upvalues: v21 (copy)
            if v21 ~= nil then
                v21:Stop()
            end

            if v21 ~= nil then
                v21:Destroy()
            end
        end)
        KillEffect.hideCharacter(p3, clone)
        v15:Destroy()
        v5:GiveTask(AudioManager:playAudio(GameSound.GLITCH_KILL_EFFECT, {
            position = p6.Position
        }))

        for _, v25 in v16 do
            AnimationUtil:playAnimation(v25.slice.clone.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_LOCOMOTION_ASTRONAUT_FALL), {
                looped = true
            })
        end

        default(3, Linear, function(p11) -- line: 230
            -- upvalues: v12 (copy), v16 (copy)
            for _, v26 in v16 do
                local clone = v26.slice.clone

                if clone ~= nil then
                    local v27 = CFrame.new(0, -60 * p11, 0)
                    local v28 = CFrame.Angles(6.283185307179586 * p11, 6.283185307179586 * p11, 6.283185307179586 * p11)

                    clone:PivotTo(v12 * v27 * v28)
                end
            end
        end)
    end)

    v5:GiveTask(function() -- line: 244
        -- upvalues: v18 (copy)
        return v18:cancel()
    end)
    Size = v13.Size

    local v29 = RuntimeLib.Promise.new(function() -- line: 248
        -- upvalues: v5 (copy), v13 (copy), clone2 (copy), Size (ref), Linear (copy), OutBack (copy), OutExpo (copy), default (copy)
        task.wait(2)

        local v30

        v30 = default(1, Linear, function(p12) -- line: 252
            -- upvalues: v30 (ref), clone2 (copy)
            if not clone2:FindFirstChild("OnOpened") then
                v30:Cancel()

                return nil
            end

            local Descendants = clone2.OnOpened:GetDescendants()

            local function v31(p13) -- line: 255
                -- upvalues: p12 (copy)
                if not (p13:IsA("ParticleEmitter") or p13:IsA("Beam")) then
                    if p13:IsA("ImageLabel") and p13.ImageTransparency < p12 then
                        p13.ImageTransparency = p12
                    end
                else
                    local n1 = 1

                    for v32, v33 in p13.Transparency.Keypoints do
                        local _ = v32 - 1

                        if v33.Value < n1 then
                            n1 = v33.Value
                        end
                    end

                    if p12 > n1 then
                        p13.Transparency = NumberSequence.new(p12)
                    end
                end
            end

            for v34, v35 in Descendants do
                v31(v35, v34 - 1, Descendants)
            end
        end)
        default(1.4, OutBack, function(p14) -- line: 285
            -- upvalues: v13 (copy), Size (ref)
            local v36 = math.noise(os.clock() * 15) * 1.5

            v13.Size = Vector3.new((Size.X + v36) * p14, (Size.Y + v36) * p14, Size.Z)
        end, 1, 0.3):Wait()
        task.wait(0.2)
        default(0.2, OutExpo, function(p15) -- line: 290
            -- upvalues: v13 (copy), Size (ref)
            local v39 = math.random() * 3

            v13.Size = Vector3.new((Size.X + v39) * p15, (Size.Y + v39) * p15, Size.Z)
        end, 0.3, 0)
        task.delay(1, function() -- line: 294
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end)
    end)

    v5:GiveTask(function() -- line: 298
        -- upvalues: v29 (copy)
        return v29:cancel()
    end)
    v5:GiveTask(RunService.Heartbeat:Connect(function() -- line: 302
        -- upvalues: v16 (copy), v2 (copy)
        for _, v42 in v16 do
            v2.update(v42.surfaceGui, {
                viewportFrame = v42.slice.viewportFrame,
                camera = v42.slice.camera
            })
        end
    end))
    v5:GiveTask(function() -- line: 310
        -- upvalues: v16 (copy)
        for _, v43 in v16 do
            v43.surfaceGui:Destroy()
        end
    end)
    v5:GiveTask(v13)

    return v5
end

return self
