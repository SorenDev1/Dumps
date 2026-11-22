-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out")
local scaleModel, scalePart = out2.scaleModel, out2.scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local Tween = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").Tween
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "FlowerBowController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlowerBowController"
    p1.flowers = {}
    p1.count = 0
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), make (copy), Players (copy), v1 (copy), Tween (copy), KnitController (copy), BedwarsKitSkinMeta (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("FlowerSpawn"):Connect(function(p3) -- line: 52
        -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        p2.flowers[p3.flower] = true
        p2:createBee(p3.flower)

        local PlacedByUserId = p3.flower:GetAttribute("PlacedByUserId")

        if PlacedByUserId == 0 or PlacedByUserId ~= PlacedByUserId or not PlacedByUserId then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

        if not PlayerByUserId then
            return nil
        end

        local FLOWER_PLANT = GameSound.FLOWER_PLANT
        local Character = p3.owner.Character

        if Character then
            local v5 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]

            if v5.lyla then
                FLOWER_PLANT = RandomUtil.fromList(v5.lyla.flowerPlantSounds)[1]
            end
        end

        AudioManager:playAudio(FLOWER_PLANT, {
            rollOffMaxDistance = 220,
            position = p3.hitCFrame.Position,
            category = AudioCategory.EFFECTS
        })

        if Players.LocalPlayer.UserId == PlacedByUserId or PlayerByUserId.Team == Players.LocalPlayer.Team then
            return
        end

        local PrimaryPart = p3.flower.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:FindFirstChild("flower")
        end

        make("Highlight", {
            Parent = PrimaryPart,
            OutlineColor = Color3.fromRGB(255, 120, 120),
            FillColor = Color3.fromRGB(255, 150, 150),
            FillTransparency = 1,
            OutlineTransparency = 0,
            DepthMode = Enum.HighlightDepthMode.Occluded
        })
    end)
    default2.Client:Get("SpawnBeeOnTarget"):Connect(function(p4) -- line: 101
        -- upvalues: p2 (copy)
        local n1 = 0
        local v6 = false

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if n1 < p4.count then
                p2:createBee(p4.target)
                continue
            end

            break
        end
    end)
    default2.Client:Get("BloomEvent"):Connect(function(p5) -- line: 118
        -- upvalues: p2 (copy)
        p2:bloomEffect(p5.target, p5.attackerUserId)
    end)
    default2.Client:Get("FlowerTriggered"):Connect(function(p6) -- line: 121
        -- upvalues: Linear (copy), Tween (copy)
        if not p6.flower then
            return nil
        end

        if p6.target then
            local SmallerBee = p6.flower:FindFirstChild("SmallerBee")

            if SmallerBee then
                SmallerBee.Parent = p6.target
            end

            local lastTime = p6.lastTime

            if lastTime ~= 0 and lastTime == lastTime and lastTime then
                task.delay(p6.lastTime, function() -- line: 132
                    -- upvalues: SmallerBee (copy)
                    if SmallerBee ~= nil then
                        SmallerBee:Destroy()
                    end
                end)
            end
        end

        Tween(0.9, Linear, function(p7) -- line: 140
            -- upvalues: p6 (copy)
            local PrimaryPart = p6.flower.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("flower")
            end

            if PrimaryPart then
                PrimaryPart.Transparency = p7
            end
        end, 0, 1)
    end)
    default2.Client:Get("BloomEnd"):Connect(function(p8) -- line: 152
        -- upvalues: Linear (copy), v1 (copy), Tween (copy)
        local Children = p8.target:GetChildren()

        local function v7(p9) -- line: 154
            -- upvalues: Linear (copy), v1 (copy), Tween (copy)
            if p9.Name == "SmallerBee" then
                p9:SetAttribute("MaxDistanceFromOrigin", 100)
                task.delay(1, function() -- line: 157
                    -- upvalues: p9 (copy)
                    p9:Destroy()
                end)
            elseif v1.startsWith(p9.Name, "Flower") and p9:IsA("Model") and p9.PrimaryPart ~= nil then
                local Root = p9:FindFirstChild("Root")

                if Root ~= nil then
                    Root = Root:FindFirstChild("flower")
                end

                local Root2 = p9:FindFirstChild("Root")

                if Root2 ~= nil then
                    Root2 = Root2:FindFirstChild("flower")

                    if Root2 ~= nil then
                        Root2 = Root2:FindFirstChild("BeeSound")
                    end
                end

                if Root2 then
                    Root2.Volume = 0.5

                    local Root = Root2

                    Tween(1, Linear, function(p10) -- line: 176
                        -- upvalues: Root (copy)
                        Root.Volume = p10
                    end, 0.5, 0)
                end

                local Root3 = Root

                Tween(0.8, Linear, function(p11) -- line: 180
                    -- upvalues: Root3 (copy)
                    if Root3 then
                        Root3.Transparency = p11
                    end
                end, 0, 1)

                local Descendants = p9.PrimaryPart:GetDescendants()

                local function v8(p12) -- line: 186
                    if p12:IsA("ParticleEmitter") then
                        p12:Emit(30)
                    end
                end

                for v9, v10 in Descendants do
                    local _ = v9 - 1

                    if v10:IsA("ParticleEmitter") then
                        v10:Emit(30)
                    end
                end

                task.delay(1, function() -- line: 194
                    -- upvalues: p9 (copy)
                    p9:Destroy()
                end)
            end
        end

        for v11, v12 in Children do
            v7(v12, v11 - 1, Children)
        end
    end)
end

function self.createBee(_, p14) -- line: 204
    -- upvalues: GameQueryUtil (copy), make (copy), scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SmallerBee:Clone()

    if p14:GetAttribute("Strength") == 2 then
        scaleModel(clone, 2)
    end

    clone:PivotTo(p14:GetPivot())

    local Root = clone.Root
    local v13 = make("Attachment", {
        Name = "BeeMovementAttachment",
        Parent = Root
    })

    make("LinearVelocity", {
        Parent = Root,
        Attachment0 = v13,
        MaxForce = Root.AssemblyMass * 1E+05,
        RelativeTo = Enum.ActuatorRelativeTo.World
    })
    make("VectorForce", {
        Parent = Root,
        Attachment0 = v13,
        Force = Vector3.new(0, Root.AssemblyMass * Workspace.Gravity, 0),
        RelativeTo = Enum.ActuatorRelativeTo.World
    })
    make("AlignOrientation", {
        Responsiveness = 15,
        Parent = Root,
        Attachment0 = v13,
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        MaxTorque = Root.AssemblyMass * 1E+05
    })
    clone.Parent = p14
    clone:SetAttribute("BeeOrigin", p14:GetPivot().Position)
    clone:SetAttribute("MaxDistanceFromOrigin", 1)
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

    CollectionService:AddTag(clone, "flower-bee")
end

function self.bloomEffect(_, p16, p17) -- line: 251
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), default (copy), scaleModel (copy), scalePart (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local Flower = ReplicatedStorage.Assets.Effects.Lyla.Flower
    local PlayerByUserId = Players:GetPlayerByUserId(p17)

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Character
    end

    local v15 = if PlayerByUserId then KnitClient.Controllers.KitSkinController:getKitSkin(PlayerByUserId) else nil
    local v16 = if v15 then BedwarsKitSkinMeta[v15] else nil

    if if v16 == nil then v16 else v16.lyla then
        Flower = ReplicatedStorage.Assets.Effects.Lyla:FindFirstChild(v16.lyla.customFlowerName)
    end

    local clone = Flower:Clone()

    scaleModel(clone, 0.3)
    clone.Parent = p16

    if clone.PrimaryPart == nil then
        local BasePart = clone:FindFirstChildWhichIsA("BasePart")

        if not BasePart then
            default.Error("flower has no primary part")

            return nil
        end

        clone.PrimaryPart = BasePart
    end

    local Head = p16:FindFirstChild("Head")

    if Head ~= nil then
        Head = Head:FindFirstChild("HairAttachment")
    end

    if not Head then
        return nil
    end

    local v17 = EntityUtil:getEntity(p16)
    local FLOWER_BLOOM, ANGRY_BEE = GameSound.FLOWER_BLOOM, GameSound.ANGRY_BEE

    if if v16 == nil then v16 else v16.lyla then
        FLOWER_BLOOM = v16.lyla.flowerBloomSound
        ANGRY_BEE = v16.lyla.angryBeesSound
    end

    AudioManager:createAudioPlayer(FLOWER_BLOOM, {
        rollOffMinDistance = 30,
        rollOffMaxDistance = 45,
        volume = 0.5,
        play = true,
        category = AudioCategory.EFFECTS,
        parent = clone.PrimaryPart
    })
    AudioManager:playAudio(AudioManager:createAudioPlayer(ANGRY_BEE, {
        name = "BeeSound",
        rollOffMinDistance = 30,
        rollOffMaxDistance = 45,
        category = AudioCategory.EFFECTS
    }), {
        looped = true,
        parent = clone.PrimaryPart,
        category = AudioCategory.EFFECTS
    })

    local connection

    connection = RunService.Heartbeat:Connect(function(p18) -- line: 320
        -- upvalues: p16 (copy), clone (copy), v17 (copy), connection (ref), scalePart (copy)
        if clone.PrimaryPart and clone.PrimaryPart.Size.Y < 3 then
            scalePart(clone.PrimaryPart, 1 + p18 * 4)
        end

        if not v17 or v17:isDead() then
            connection:Disconnect()
            clone:Destroy()
        else
            if p16.PrimaryPart then
                clone:PivotTo(p16.PrimaryPart.CFrame + Vector3.new(0, 3.5, 0))

                return
            end

            clone:Destroy()
            connection:Disconnect()
        end

        return nil
    end)
    clone.Destroying:Connect(function() -- line: 342
        -- upvalues: connection (ref)
        connection:Disconnect()
    end)
end

KnitClient.CreateController(self.new())

return nil
