-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BeeController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: make (copy), ReplicatedStorage (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BEEKEEPER)
    p1.Name = "BeeController"

    local v3 = make("Part", {
        Name = "Root",
        Size = Vector3.new(1, 1, 1),
        Anchored = false,
        CanCollide = false
    })

    p1.beelessModel = make("Model", {
        PrimaryPart = v3,
        Children = { v3 },
        Parent = ReplicatedStorage
    })
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 54
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy), default (copy), GameSound (copy)
    default.Client:OnEvent("BeeSpawn", function(p5) -- line: 55
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), GameSound (copy)
        local v4 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)
        local t4 = {
            maxDistanceFromOrigin = 6,
            includeProximityPrompt = true,
            id = p5.beeId,
            origin = p5.position,
            beeModel = if p5.useBeeModel then p3:getCollectibleBeeModel() else p3.beelessModel:Clone()
        }
        local beekeeper

        if p5.useBeeModel then
            if v4 ~= nil then
                beekeeper = v4.beekeeper

                if beekeeper ~= nil then
                    beekeeper = beekeeper.sounds

                    if beekeeper ~= nil then
                        beekeeper = beekeeper.beeLoop
                    end
                end
            else
                beekeeper = v4
            end

            if beekeeper == nil then
                beekeeper = GameSound.BEE_LOOP
            end
        end

        t4.beeLoopSound = beekeeper
        p3:createLocalBee(t4)
    end):andThen(function(p6) -- line: 89
        -- upvalues: p4 (copy)
        return p4:GiveTask(function() -- line: 90
            -- upvalues: p6 (copy)
            return p6:Disconnect()
        end)
    end)
    default.Client:OnEvent("BeeRemoved", function(p7) -- line: 95
        -- upvalues: CollectionService (copy)
        local v5

        for v6, v7 in (CollectionService:GetTagged("bee")) do
            local _ = v6 - 1

            if v7:GetAttribute("BeeId") == p7.beeId == true then
                v5 = v7
                break
            end

            v5 = nil
        end

        if v5 ~= nil then
            v5:Destroy()
        end
    end):andThen(function(p8) -- line: 116
        -- upvalues: p4 (copy)
        return p4:GiveTask(function() -- line: 117
            -- upvalues: p8 (copy)
            return p8:Disconnect()
        end)
    end)
end

function self.onKitLocalDeactivated(_) -- line: 123
end

function self.onKitReplicationActivated(_, _) -- line: 125
end

function self.onKitReplicationDeactivated(_) -- line: 127
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 129
end

function self.onAbilityUsed(_, _, _) -- line: 131
end

function self.getCollectibleBeeModel(_) -- line: 133
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy)
    local v8 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v8 ~= nil then
        v8 = v8.beekeeper

        if v8 ~= nil then
            v8 = v8.beeModel

            if v8 ~= nil then
                v8 = v8:Clone()
            end
        end
    end

    if v8 == nil then
        v8 = ReplicatedStorage.Assets.Effects.Bee:Clone()
    end

    return v8
end

function self.createLocalBee(p20, p21) -- line: 150
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local clone = p21.beeModel:Clone()

    if p21.scale ~= nil then
        clone:ScaleTo(p21.scale)
    end

    clone:PivotTo(CFrame.new(p21.origin))

    local Root = clone.Root
    local v9 = make("Attachment", {
        Name = "BeeMovementAttachment",
        Parent = Root
    })

    make("LinearVelocity", {
        Parent = Root,
        Attachment0 = v9,
        MaxForce = Root.AssemblyMass * 1E+05,
        RelativeTo = Enum.ActuatorRelativeTo.World
    })
    make("VectorForce", {
        Parent = Root,
        Attachment0 = v9,
        Force = Vector3.new(0, Root.AssemblyMass * Workspace.Gravity, 0),
        RelativeTo = Enum.ActuatorRelativeTo.World
    })
    make("AlignOrientation", {
        Responsiveness = 15,
        Parent = Root,
        Attachment0 = v9,
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        MaxTorque = Root.AssemblyMass * 1E+05
    })

    if p21.includeProximityPrompt then
        KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Pick Up",
            ObjectText = "Bee",
            HoldDuration = 0.1,
            RequiresLineOfSight = false,
            Enabled = false,
            MaxActivationDistance = 10,
            Triggered = function(p22) -- Triggered | line: 188
                -- upvalues: clone (copy), KnitClient (copy)
                KnitClient.Controllers.BeeNetController:trigger(p22, clone)
            end,
            Parent = Root
        })
    end

    clone.Parent = Workspace

    if p21.beeLoopSound ~= nil then
        local v11 = Maid.new()

        v11:GiveTask(AudioManager:playAudio(p21.beeLoopSound, {
            looped = true,
            parent = Root,
            category = AudioCategory.EFFECTS
        }))
        clone.Destroying:Once(function() -- line: 202
            -- upvalues: v11 (copy)
            return v11:DoCleaning()
        end)
    end

    clone:SetAttribute("BeeId", p21.id)
    clone:SetAttribute("BeeOrigin", p21.origin)
    clone:SetAttribute("MaxDistanceFromOrigin", p21.maxDistanceFromOrigin)
    clone:SetAttribute("NextUpdateDirection", -1)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    local AnimationController = clone:FindFirstChildOfClass("AnimationController")

    if AnimationController ~= nil then
        local track = AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BEE_FLAP))

        track.Looped = true
        track:Play()
    end

    local v12 = p20:makePulseEffect()

    v12.Parent = Root
    v12.Enabled = true
    CollectionService:AddTag(clone, "bee")

    return clone
end

function self.makePulseEffect(_) -- line: 227
    -- upvalues: make (copy), images (copy)
    return make("ParticleEmitter", {
        LightEmission = 1,
        Acceleration = Vector3.new(0, 4, 0),
        Drag = 3.5,
        Rate = 0.3,
        TimeScale = 1,
        ZOffset = 0.11,
        Color = ColorSequence.new(Color3.fromRGB(255, 189, 0)),
        Orientation = Enum.ParticleOrientation.FacingCamera,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0, 0),
            NumberSequenceKeypoint.new(0.265, 6.5, 0.383),
            NumberSequenceKeypoint.new(1, 9, 0)
        }),
        Transparency = NumberSequence.new(0.412, 1),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.35, 0.55),
        Texture = images.effects.particles.spark_particle_texture
    })
end

KnitClient.CreateController(self.new())

return nil
