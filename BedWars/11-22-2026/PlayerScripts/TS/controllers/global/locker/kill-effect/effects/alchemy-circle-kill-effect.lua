-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "AlchemyCircleKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 56
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("GuiObject") or v6:IsA("UIStroke") or v6:IsA("Decal") then
            v6.Transparency = 1
        end
    end

    local clone2 = ReplicatedStorage.Assets.Effects.AlchemyCircle:Clone()

    clone2:PivotTo(p6 + Vector3.new(0, -2.9, 0))
    clone2.Parent = Workspace
    v3:GiveTask(clone2)
    clone2.Ground.Summon.SummonCircle:Clear()
    clone2.Ground.Summon.SummonCircle:Emit(1)
    v3:GiveTask(clone2)
    AnimationUtil:playAnimation(clone:FindFirstChild("Humanoid"):FindFirstChild("Animator"), GameAnimationUtil:getAssetId(AnimationType.ALCHEMY_CIRCLE_KILL_EFFECT), {
        looped = false
    })

    local v7 = AudioManager:playAudio(GameSound.MAGIC_CIRCLE_SPAWN, {
        playbackSpeedMultiplier = 0.5,
        rollOffMaxDistance = 180,
        volumeMultiplier = 1,
        position = p6.Position,
        category = AudioCategory.COSMETICS
    })

    AudioManager:tweenAudioVolume(v7, 0, 6)
    v3:GiveTask(v7)
    task.delay(0.8, function() -- line: 91
        -- upvalues: p3 (copy), v3 (copy), clone (copy), clone2 (copy)
        p3:fadeInImageLabel(clone2.Outer.UI.Circle0, 1)
        p3:fadeInImageLabel(clone2.Outer.UI.Circle1, 1)
        p3:fadeInImageLabel(clone2.Middle.UI.Star, 1)
        clone2.Ground.Particle.Main.Enabled = true
        clone2.Ground.Particle.PulseUp:Emit(1)
        task.delay(0.5, function() -- line: 97
            -- upvalues: p3 (copy), clone (copy), clone2 (copy)
            clone2.Ground1.Sparks.Enabled = false
            clone2.Ground1.GoldSparks.Enabled = true
            p3:turnModelGold(clone)
        end)
        task.delay(1.5, function() -- line: 102
            -- upvalues: p3 (copy), clone2 (copy)
            p3:fadeOutImageLabel(clone2.Outer.UI.Circle0, 1)
            p3:fadeOutImageLabel(clone2.Outer.UI.Circle1, 1)
            p3:fadeOutImageLabel(clone2.Middle.UI.Star, 1)
            clone2.Ground.Particle.Main.Enabled = false
        end)
        task.delay(4, function() -- line: 108
            -- upvalues: p3 (copy), clone (copy)
            p3:detachParts({ clone:FindFirstChild("Head") })
        end)
        task.delay(4.25, function() -- line: 111
            -- upvalues: p3 (copy), clone (copy)
            p3:detachParts({
                clone:FindFirstChild("RightUpperArm"),
                clone:FindFirstChild("LeftUpperArm")
            })
        end)
        task.delay(4.5, function() -- line: 114
            -- upvalues: p3 (copy), clone (copy)
            p3:detachParts({ clone:FindFirstChild("UpperTorso") })
        end)
        task.delay(4.75, function() -- line: 117
            -- upvalues: p3 (copy), clone (copy)
            p3:detachParts({
                clone:FindFirstChild("LeftLowerLeg"),
                clone:FindFirstChild("RightLowerLeg"),
                clone:FindFirstChild("LowerTorso")
            })
        end)
        task.delay(5, function() -- line: 120
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)

    return v3
end

function self.fadeInImageLabel(_, p9, p10) -- line: 126
    -- upvalues: TweenService (copy)
    TweenService:Create(p9, TweenInfo.new(p10, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        ImageTransparency = 0
    }):Play()
end

function self.fadeOutImageLabel(_, p12, p13) -- line: 131
    -- upvalues: TweenService (copy)
    TweenService:Create(p12, TweenInfo.new(p13, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        ImageTransparency = 1
    }):Play()
end

function self.turnModelGold(_, p15) -- line: 136
    -- upvalues: KnitClient (copy), ArmorSlot (copy)
    local Descendants = p15:GetDescendants()

    local function v8(p16) -- line: 138
        if p16:IsA("BasePart") then
            p16.Material = Enum.Material.Metal
        end
    end

    for v9, v10 in Descendants do
        local _ = v9 - 1

        if v10:IsA("BasePart") then
            v10.Material = Enum.Material.Metal
        end
    end

    KnitClient.Controllers.EntityHighlightController:highlight(p15, {
        transparency = 0,
        fadeInTime = 1,
        lastsForever = true,
        color = Color3.fromHex("#dbb658"),
        shouldApplyToPart = function(p17) -- shouldApplyToPart | line: 151
            -- upvalues: ArmorSlot (copy)
            local Accessory = p17:FindFirstAncestorWhichIsA("Accessory")

            if not Accessory or Accessory:GetAttribute("ArmorSlot") ~= ArmorSlot.HELMET then
                return true
            end

            local Descendants = Accessory:GetDescendants()

            local function v11(p18) -- line: 156
                if p18:IsA("Texture") then
                    p18.Transparency = 1
                end
            end

            for v12, v13 in Descendants do
                local _ = v12 - 1

                if v13:IsA("Texture") then
                    v13.Transparency = 1
                end
            end

            return false
        end
    })
end

function self.detachParts(p19, p20) -- line: 171
    -- upvalues: GameQueryUtil (copy)
    for _, v14 in p20 do
        if if v14 == nil then v14 else v14:IsA("BasePart") then
            for _, child in v14:GetChildren() do
                if child:IsA("Motor6D") then
                    child:Destroy()
                end
            end

            local v15 = p19:getRandomPositionAround(v14.Position, 6)
            local v16 = v14.Position - v15

            v14:ApplyImpulse((Vector3.new(v16.X, 0, v16.Z).Unit * 10 + Vector3.new(0, 15, 0)) * v14.AssemblyMass)
            v14:ApplyAngularImpulse(Vector3.new(5, 10, 5) * v14.AssemblyMass)
            v14.Touched:Connect(function(p21) -- line: 199
                -- upvalues: p19 (copy), v14 (copy), GameQueryUtil (copy)
                if v14.Parent and p21:IsDescendantOf(v14.Parent) or GameQueryUtil:isQueryIgnored(p21) then
                    return nil
                end

                task.wait(0.15)
                p19:despawnPart(v14)
            end)
        end
    end
end

function self.getRandomPositionAround(_, p23, p24) -- line: 211
    local v17 = math.random() * 2 * 3.141592653589793
    local v18 = math.random() * p24

    return p23 + Vector3.new(math.cos(v17) * v18, 0, math.sin(v17) * v18)
end

function self.despawnPart(p25, p26) -- line: 220
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
    if not p26.Parent then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(GameSound.ROCK_CRUMBLE_1, GameSound.ROCK_CRUMBLE_2, GameSound.ROCK_CRUMBLE_3), {
        volumeMultiplier = 0.2,
        position = p26.Position,
        category = AudioCategory.COSMETICS
    })

    local ConnectedParts = p26:GetConnectedParts(false)

    p26:Destroy()
    task.delay(0.12, function() -- line: 232
        -- upvalues: p25 (copy), ConnectedParts (copy)
        for v22, v23 in ConnectedParts do
            local _ = v22 - 1

            p25:despawnPart(v23)
        end
    end)
end

return self
