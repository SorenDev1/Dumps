-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, RandomUtil = out.AudioManager, out.AudioCategory, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "DragonIncinerateBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.DRAGON_INCINERATE)
    p1.Name = "DragonIncinerateBreakEffectController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, p4, p5, p6, _) -- line: 43
    task.spawn(function() -- line: 44
        -- upvalues: p3 (copy), p4 (copy), p5 (copy), p6 (copy)
        p3:createEffect(p5, p4, p6)
    end)
end

function self.createEffect(p8, p9, _, p11) -- line: 48
    -- upvalues: AudioManager (copy), AudioCategory (copy), RandomUtil (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()

    p8.maid:GiveTask(v3)

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if not v4 then
        return nil
    end

    v4.Name = "BedBreakEffectBedClone"
    v4:PivotTo(p9)
    v4.Parent = Workspace
    v3:GiveTask(v4)

    local Descendants = v4:GetDescendants()

    local function v5(p12) -- line: 62
        if not (p12:IsA("BasePart") or p12:IsA("MeshPart")) then
            return
        end

        p12.CanCollide = false
        p12.CanQuery = false
        p12.CanTouch = false
    end

    for v6, v7 in Descendants do
        local _ = v6 - 1

        if v7:IsA("BasePart") or v7:IsA("MeshPart") then
            v7.CanCollide = false
            v7.CanQuery = false
            v7.CanTouch = false
        end
    end

    local clone = ReplicatedStorage.Assets.Misc.FlyingDragon:Clone()

    clone.PrimaryPart.Anchored = true
    clone:PivotTo(p9)
    clone:ScaleTo(0.5)
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local v8 = AudioManager:createAudioPlayer(GameSound.DRAGON_ROAR, {
        volume = 1,
        rollOffMaxDistance = 300,
        category = AudioCategory.COSMETICS,
        parent = clone.PrimaryPart
    })

    v3:GiveTask(v8)

    local v9 = AudioManager:createAudioPlayer(GameSound.DRAGON_WING_FLAP_1, {
        volume = 1,
        rollOffMaxDistance = 300,
        category = AudioCategory.COSMETICS,
        parent = clone.PrimaryPart
    })

    v3:GiveTask(v9)

    local v10 = AudioManager:createAudioPlayer(GameSound.DRAGON_WING_FLAP_2, {
        volume = 1,
        rollOffMaxDistance = 300,
        category = AudioCategory.COSMETICS,
        parent = clone.PrimaryPart
    })

    v3:GiveTask(v10)

    local Animator = clone.AnimationController.Animator
    local v11 = make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.DRAGON_FLYING)
    })

    v3:GiveTask(v11)

    local v12 = make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.DRAGON_BREATH)
    })

    v3:GiveTask(v12)

    local track = Animator:LoadAnimation(v11)

    v3:GiveTask(track)

    local track2 = Animator:LoadAnimation(v12)

    v3:GiveTask(track2)
    track:Play()

    local clone2 = ReplicatedStorage.Assets.Effects.DragonEffect:Clone()
    local _CFrame = clone.PrimaryPart.CFrame
    local v13 = CFrame.new(0, 5, -15)
    local v14 = CFrame.Angles(0, 1.5707963267948966, 0)

    clone2.CFrame = _CFrame * v13 * v14
    clone2.CanCollide = false
    clone2.Anchored = true
    clone2.Parent = Workspace
    v3:GiveTask(clone2)
    EffectUtil:toggleEffects(clone2, false)

    local t4 = {}

    for _, child in ReplicatedStorage.Assets.Effects.Burn:GetChildren() do
        if child:IsA("ParticleEmitter") then
            local clone = child:Clone()

            clone.Parent = v4:FindFirstChild("Root"):FindFirstChild("Bed")
            v3:GiveTask(clone)
            table.insert(t4, clone)
        end
    end

    task.delay(0.5, function() -- line: 126
        -- upvalues: v4 (copy), v8 (copy), track2 (copy), clone2 (copy), t4 (copy), Linear (copy), default (copy), EffectUtil (copy)
        track2:Play()
        v8:Play()
        EffectUtil:toggleEffects(clone2, true)
        EffectUtil:toggleEffects(clone2, true, 0.5)

        local Descendants = v4:GetDescendants()

        local function v15(p13) -- line: 132
            -- upvalues: Linear (copy), default (copy)
            if p13:IsA("BasePart") then
                default(3, Linear, function(p14) -- line: 134
                    -- upvalues: p13 (copy)
                    p13.LocalTransparencyModifier = p14
                end):Play()
            end
        end

        for v16, v17 in Descendants do
            local _ = v16 - 1

            if v17:IsA("BasePart") then
                default(3, Linear, function(p15) -- line: 134
                    -- upvalues: v17 (copy)
                    v17.LocalTransparencyModifier = p15
                end):Play()
            end
        end

        for _, v18 in t4 do
            v18.Enabled = true
        end
    end)
    task.delay(3.5, function() -- line: 147
        -- upvalues: track2 (copy), clone2 (copy), t4 (copy), EffectUtil (copy)
        EffectUtil:toggleEffects(clone2, false, 0.5)
        track2:Stop(1)

        for _, v19 in t4 do
            v19.Enabled = false
        end
    end)

    local elapsed = os.clock()
    local n1 = 0

    v3:GiveTask(RunService.Heartbeat:Connect(function(p16) -- line: 156
        -- upvalues: p8 (copy), p9 (copy), clone (copy), n1 (ref)
        n1 += p16

        local v20 = p8:getDragonOffsetAt(n1)
        local v21 = v20 - p8:getDragonOffsetAt(n1 + 0.05)
        local v22 = if v21.Magnitude > 0 then CFrame.Angles(0, -3.141592653589793, 0):VectorToWorldSpace(v21.Unit) else Vector3.new(1, 0, 0)
        local v23 = p9.Position + v20

        clone:PivotTo(CFrame.lookAt(v23, v23 + v22))

        local v24 = p8:getDragonTransparencyAt(n1)

        for v25, descendant in (clone:GetDescendants()) do
            local _ = v25 - 1
            local BasePart = descendant:IsA("BasePart")
            local v26, Decal

            if BasePart then
                v26 = descendant.Name == "RootPart"
            else
                Decal = descendant:IsA("Decal")
            end

            if BasePart and not v26 or not BasePart and Decal then
                descendant.Transparency = v24
            elseif BasePart then
                Decal = descendant:IsA("Decal")

                if Decal then
                    descendant.Transparency = v24
                end
            end
        end
    end))
    v3:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 175
        -- upvalues: p9 (copy), clone (copy), clone2 (copy), elapsed (copy)
        local TransformedWorldCFrame = clone.RootPart.master_bone.torso["torso.001"].neck["neck.001"]["neck.002"].head.TransformedWorldCFrame
        local v27 = CFrame.new(0, 20, 1)
        local v28 = CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)

        clone2.CFrame = TransformedWorldCFrame * v27 * v28

        local Position = p9.Position

        if Position then
            for _, descendant in clone2:GetDescendants() do
                if descendant:IsA("Beam") then
                    local Attachment0, Attachment1 = descendant.Attachment0, descendant.Attachment1

                    if Attachment1 and Attachment0 then
                        local v30 = math.clamp(os.clock() - elapsed, 0, 1)
                        local v31 = (CFrame.new(Position) * (Attachment1.CFrame - Attachment1.CFrame.Position)).Position + Attachment1.CFrame.LookVector * 7

                        Attachment1.WorldPosition = Attachment0.WorldPosition:Lerp(v31, (math.clamp(v30, 0.3, 1)))
                    end
                end
            end
        end
    end))
    v3:GiveTask(track:GetMarkerReachedSignal("sound"):Connect(function() -- line: 200
        -- upvalues: v9 (copy), v10 (copy), RandomUtil (copy)
        RandomUtil.fromList(v9, v10):Play()
    end))
    task.delay(5.5, function() -- line: 203
        -- upvalues: v3 (copy)
        v3:Destroy()
    end)
end

function self.getDragonOffsetAt(_, p19) -- line: 207
    -- upvalues: Linear (copy)
    return (Vector3.new(Linear(p19, -100, 200, 5), -20 / (((p19 - 2) / 0.5) ^ 2 + 2) + 50 + math.sin(p19 * 3) * 3, 0))
end

function self.getDragonTransparencyAt(_, p21) -- line: 212
    -- upvalues: Linear (copy)
    if p21 <= 1 then
        return (Linear(p21, 1, -1, 0.5))
    end

    if p21 <= 4.5 then
        return 0
    end

    return (Linear(p21 - 4.5, 0, 1, 0.5))
end

KnitClient.CreateController(self.new())

return nil
