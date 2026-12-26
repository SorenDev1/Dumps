-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, RandomUtil = out.AudioManager, out.AudioCategory, out.RandomUtil
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect

local function v1(p1) -- line: 20
    -- upvalues: Linear (copy)
    return (Vector3.new(Linear(p1, -100, 200, 5), -20 / (((p1 - 2) / 0.5) ^ 2 + 2) + 50 + math.sin(p1 * 3) * 3, 0))
end

local function v6(p2) -- line: 25
    -- upvalues: Linear (copy)
    if p2 <= 1 then
        return (Linear(p2, 1, -1, 0.5))
    end

    if p2 <= 4.5 then
        return 0
    end

    return (Linear(p2 - 4.5, 0, 1, 0.5))
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "DragonIncinerateKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, ...) -- line: 51
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p3, ...)
end

function self.onKill(p4, _, p6, p7) -- line: 54
    -- upvalues: AudioManager (copy), AudioCategory (copy), RandomUtil (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v9 = Maid.new()

    p6.Archivable = true

    local clone = p6:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p7)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p4, p6)
    v9:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    local Descendants = clone:GetDescendants()

    local function v10(p8) -- line: 72
        if p8:IsA("GuiObject") or p8:IsA("UIStroke") or p8:IsA("Decal") then
            p8.Transparency = 1
        end
    end

    for v11, v12 in Descendants do
        local _ = v11 - 1

        if v12:IsA("GuiObject") or v12:IsA("UIStroke") or v12:IsA("Decal") then
            v12.Transparency = 1
        end
    end

    if p6.PrimaryPart then
        local clone2 = ReplicatedStorage.Assets.Misc.FlyingDragon:Clone()

        clone2.PrimaryPart.Anchored = true
        clone2:PivotTo(p7)
        clone2:ScaleTo(0.5)
        clone2.Parent = Workspace
        v9:GiveTask(clone2)

        local v13 = AudioManager:createAudioPlayer(GameSound.DRAGON_ROAR, {
            volume = 1,
            rollOffMaxDistance = 300,
            category = AudioCategory.COSMETICS,
            parent = clone2.PrimaryPart
        })

        v9:GiveTask(v13)

        local v14 = AudioManager:createAudioPlayer(GameSound.DRAGON_WING_FLAP_1, {
            volume = 1,
            rollOffMaxDistance = 300,
            category = AudioCategory.COSMETICS,
            parent = clone2.PrimaryPart
        })

        v9:GiveTask(v14)

        local v15 = AudioManager:createAudioPlayer(GameSound.DRAGON_WING_FLAP_2, {
            volume = 1,
            rollOffMaxDistance = 300,
            category = AudioCategory.COSMETICS,
            parent = clone2.PrimaryPart
        })

        v9:GiveTask(v15)

        local Animator = clone2.AnimationController.Animator
        local v16 = make("Animation", {
            AnimationId = GameAnimationUtil:getAssetId(AnimationType.DRAGON_FLYING)
        })

        v9:GiveTask(v16)

        local v17 = make("Animation", {
            AnimationId = GameAnimationUtil:getAssetId(AnimationType.DRAGON_BREATH)
        })

        v9:GiveTask(v17)

        local track = Animator:LoadAnimation(v16)

        v9:GiveTask(track)

        local track2 = Animator:LoadAnimation(v17)

        v9:GiveTask(track2)
        track:Play()

        local clone3 = ReplicatedStorage.Assets.Effects.DragonEffect:Clone()
        local _CFrame = clone2.PrimaryPart.CFrame
        local v18 = CFrame.new(0, 5, -15)
        local v19 = CFrame.Angles(0, 1.5707963267948966, 0)

        clone3.CFrame = _CFrame * v18 * v19
        clone3.CanCollide = false
        clone3.Anchored = true
        clone3.Parent = Workspace
        v9:GiveTask(clone3)
        EffectUtil:toggleEffects(clone3, false)

        local t4 = {}

        for _, child in ReplicatedStorage.Assets.Effects.Burn:GetChildren() do
            if child:IsA("ParticleEmitter") then
                local clone2 = child:Clone()

                clone2.Parent = clone.UpperTorso
                v9:GiveTask(clone2)
                table.insert(t4, clone2)
            end
        end

        task.delay(0.5, function() -- line: 141
            -- upvalues: clone (copy), v13 (copy), track2 (copy), clone3 (copy), t4 (copy), Linear (copy), default (copy), EffectUtil (copy)
            track2:Play()
            v13:Play()
            EffectUtil:toggleEffects(clone3, true)
            EffectUtil:toggleEffects(clone3, true, 0.5)

            local Descendants = clone:GetDescendants()

            local function v20(p9) -- line: 147
                -- upvalues: Linear (copy), default (copy)
                if p9:IsA("BasePart") and p9.Name ~= "HumanoidRootPart" then
                    default(3, Linear, function(p10) -- line: 149
                        -- upvalues: p9 (copy)
                        p9.LocalTransparencyModifier = p10
                    end):Play()
                end
            end

            for v21, v22 in Descendants do
                v20(v22, v21 - 1, Descendants)
            end

            for _, v23 in t4 do
                v23.Enabled = true
            end
        end)
        task.delay(3.5, function() -- line: 162
            -- upvalues: track2 (copy), clone3 (copy), t4 (copy), EffectUtil (copy)
            EffectUtil:toggleEffects(clone3, false, 0.5)
            track2:Stop(1)

            for _, v24 in t4 do
                v24.Enabled = false
            end
        end)

        local elapsed = os.clock()
        local n1 = 0

        v9:GiveTask(RunService.Heartbeat:Connect(function(p11) -- line: 171
            -- upvalues: p7 (copy), clone2 (copy), n1 (ref), Linear (copy)
            n1 += p11

            local v25 = n1
            local v30 = Vector3.new(Linear(v25, -100, 200, 5), -20 / (((v25 - 2) / 0.5) ^ 2 + 2) + 50 + math.sin(v25 * 3) * 3, 0)
            local v31 = n1 + 0.05
            local v36 = v30 - Vector3.new(Linear(v31, -100, 200, 5), -20 / (((v31 - 2) / 0.5) ^ 2 + 2) + 50 + math.sin(v31 * 3) * 3, 0)
            local v37 = if v36.Magnitude > 0 then CFrame.Angles(0, -3.141592653589793, 0):VectorToWorldSpace(v36.Unit) else Vector3.new(1, 0, 0)
            local v38 = p7.Position + v30

            clone2:PivotTo(CFrame.lookAt(v38, v38 + v37))

            local v39 = n1
            local v40 = if v39 <= 1 then Linear(v39, 1, -1, 0.5) elseif v39 <= 4.5 then 0 else Linear(v39 - 4.5, 0, 1, 0.5)

            for v41, descendant in (clone2:GetDescendants()) do
                local _ = v41 - 1
                local BasePart = descendant:IsA("BasePart")
                local v42, Decal

                if BasePart then
                    v42 = descendant.Name == "RootPart"
                else
                    Decal = descendant:IsA("Decal")
                end

                if BasePart and not v42 or not BasePart and Decal then
                    descendant.Transparency = v40
                elseif BasePart then
                    Decal = descendant:IsA("Decal")

                    if Decal then
                        descendant.Transparency = v40
                    end
                end
            end
        end))
        v9:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 190
            -- upvalues: p7 (copy), clone2 (copy), clone3 (copy), elapsed (copy)
            local TransformedWorldCFrame = clone2.RootPart.master_bone.torso["torso.001"].neck["neck.001"]["neck.002"].head.TransformedWorldCFrame
            local v43 = CFrame.new(0, 20, 1)
            local v44 = CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)

            clone3.CFrame = TransformedWorldCFrame * v43 * v44

            local Position = p7.Position

            if Position then
                for _, descendant in clone3:GetDescendants() do
                    if descendant:IsA("Beam") then
                        local Attachment0, Attachment1 = descendant.Attachment0, descendant.Attachment1

                        if Attachment1 and Attachment0 then
                            local v46 = math.clamp(os.clock() - elapsed, 0, 1)
                            local v47 = (CFrame.new(Position) * (Attachment1.CFrame - Attachment1.CFrame.Position)).Position + Attachment1.CFrame.LookVector * 7

                            Attachment1.WorldPosition = Attachment0.WorldPosition:Lerp(v47, (math.clamp(v46, 0.3, 1)))
                        end
                    end
                end
            end
        end))
        v9:GiveTask(track:GetMarkerReachedSignal("sound"):Connect(function() -- line: 215
            -- upvalues: v14 (copy), v15 (copy), RandomUtil (copy)
            RandomUtil.fromList(v14, v15):Play()
        end))
        task.delay(5.5, function() -- line: 218
            -- upvalues: v9 (copy)
            v9:Destroy()
        end)
    end

    return v9
end

return self
