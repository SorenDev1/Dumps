-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, ExpireList, GameQueryUtil = out.AudioCategory, out.DeviceUtil, out.ExpireList, out.GameQueryUtil
local RandomUtil, AudioManager, WatchCharacterAnimation = out.RandomUtil, out.AudioManager, out.WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuart, Linear = v1.InOutQuart, v1.Linear
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, MaterialService, Players, ReplicatedStorage = services.CollectionService, services.MaterialService, services.Players, services.ReplicatedStorage
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v2.InteractionCategory, v2.InteractionPriority
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v3 = Color3.fromRGB(120, 120, 120)
local t1 = {
    "Head"
}
local t2 = {
    "RightUpperArm",
    "RightLowerArm",
    "RightHand",
    "LeftUpperArm",
    "LeftLowerArm",
    "LeftHand",
    "Right Arm",
    "Left Arm"
}
local t3 = {
    "UpperTorso",
    "Torso"
}
local t4 = {
    "LowerTorso",
    "RightUpperLeg",
    "RightLowerLeg",
    "RightFoot",
    "LeftUpperLeg",
    "LeftLowerLeg",
    "LeftFoot",
    "Right Leg",
    "Left Leg"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 52
        return "MinerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 62
    -- upvalues: ExpireList (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.MINER)
    p1.Name = "MinerController"
    p1.mineCooldowns = ExpireList.new(2)
end

function self.onKitLocalActivated(p2, p3) -- line: 67
    -- upvalues: Maid (copy)
    if not p2.minerPromptMaid then
        p2.minerPromptMaid = Maid.new()
    end

    p2.minerPromptMaid:GiveTask(p2:setupMinerPrompts(2.5))
    p3:GiveTask(p2.minerPromptMaid)
end

function self.onKitLocalDeactivated(_) -- line: 74
end

function self.onKitReplicationActivated(p5, p6) -- line: 76
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), KnitClient2 (copy), InOutQuart (copy), Linear (copy), default (copy), CollectionService (copy), MaterialService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), QueueType (copy), BedwarsKitSkinMeta (copy), ArmorSlot (copy), default3 (copy), GameSound (copy), v3 (copy)
    default3.Client:OnEvent("PetrifiedPlayerDestroyed", function(p7) -- line: 77
        -- upvalues: p5 (copy), KnitClient2 (copy), default (copy), Players (copy), EntityUtil (copy)
        local v6 = p7.destroyer == Players.LocalPlayer

        default.Debug("Petrified player was destroyed")

        local v7 = p5:getPetrifyModel(p7.petrifyId)

        if (if v7 == nil then v7 else v7.PrimaryPart) == nil then
            return nil
        end

        if p7.destroyer then
            local destroyer = p7.destroyer

            KnitClient2.Controllers.ReceiveItemEffectController:playEffectForItems(p7.rewards, v7.PrimaryPart.Position, function() -- line: 90
                -- upvalues: destroyer (copy), EntityUtil (copy)
                local v8 = EntityUtil:getEntity(destroyer)

                if v8 == nil then
                    return nil
                end

                local PrimaryPart = v8:getInstance().PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame
                end

                return PrimaryPart
            end, v6 and "PlayLocally" or "PlayGlobally", 1)
        end

        p5:destroyPetrifyModel(v7, p7.destroyer)
    end):andThen(function(p8) -- line: 103
        -- upvalues: p6 (copy)
        p6:GiveTask(p8)
    end)
    default3.Client:OnEvent("Petrified", function(p9) -- line: 107
        -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InOutQuart (copy), Linear (copy), CollectionService (copy), MaterialService (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), QueueType (copy), BedwarsKitSkinMeta (copy), ArmorSlot (copy), GameSound (copy), v3 (copy)
        if p9.penguin and KnitClient.Controllers.MatchController:getQueueType() ~= QueueType.SURVIVAL then
            return nil
        end

        local clone

        if p9.penguin then
            local PenguinModels = ReplicatedStorage.Assets.Misc:FindFirstChild("PenguinModels")

            if PenguinModels ~= nil then
                PenguinModels = PenguinModels:FindFirstChild(p9.penguin.modelName)
            end

            if not (if PenguinModels == nil then PenguinModels else PenguinModels:IsA("Model")) or not PenguinModels.PrimaryPart then
                return nil
            end

            clone = PenguinModels:Clone()

            local Humanoid = clone:FindFirstChildOfClass("Humanoid")

            if Humanoid ~= nil then
                Humanoid:Destroy()
            end

            clone:SetPrimaryPartCFrame(p9.penguin.cframe)
        else
            p9.to.Archivable = true
            clone = p9.to:Clone()
        end

        local t8 = {
            clone
        }
        local v9 = #t8
        local Descendants = clone:GetDescendants()

        table.move(Descendants, 1, #Descendants, v9 + 1, t8)

        for _, v10 in t8 do
            if v10:IsA("ProximityPrompt") then
                v10:Destroy()
            else
                for _, v11 in v10:GetTags() do
                    v10:RemoveTag(v11)
                end
            end
        end

        clone.Parent = Workspace

        if not p9.penguin then
            clone.HumanoidRootPart.Anchored = true

            local Team = p9.to:GetAttribute("Team")

            clone:SetAttribute("Team", Team)

            local PrimaryPart = clone.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart:SetAttribute("Team", Team)
            end
        end

        clone:SetAttribute("PetrifyId", p9.petrifyId)
        CollectionService:AddTag(clone, "petrified-player")
        CollectionService:AddTag(clone.PrimaryPart, "MinerInteraction")
        CollectionService:AddTag(clone, "petrified-player:" .. p9.petrifyId)

        if not p9.penguin then
            for _, descendant in p9.to:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 1
                end
            end
        end

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                GameQueryUtil:setQueryIgnored(descendant, true)
            elseif descendant:IsA("BillboardGui") or descendant:IsA("Highlight") then
                descendant:Destroy()
            elseif not descendant:IsA("Accessory") then
                if descendant:IsA("ParticleEmitter")
                    or descendant:IsA("AudioPlayer")
                    or descendant:IsA("AudioEmitter")
                    or descendant:IsA("Wire")
                    or descendant:IsA("ParticleEmitter")
                    or descendant:IsA("Beam") then
                    descendant:Destroy()
                elseif descendant:IsA("Attachment") then
                end
            end
        end

        AudioManager:playAudio(GameSound.TURN_TO_STONE, {
            position = clone:GetPrimaryPartCFrame().Position,
            category = AudioCategory.EFFECTS
        })

        local v13 = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p9.killer)]
        local v14

        if v13.miner then
            local v15 = if v13.miner.petrifyStatueColor then v13.miner.petrifyStatueColor else v3
            local petrifyStatueMaterial = v13.miner.petrifyStatueMaterial

            v14 = v15

            if petrifyStatueMaterial then
                local Descendants = clone:GetDescendants()

                local function v16(p10) -- line: 220
                    -- upvalues: petrifyStatueMaterial (copy), MaterialService (copy)
                    if p10:IsA("BasePart") then
                        if petrifyStatueMaterial.materialVariant ~= nil then
                            local v17 = MaterialService:FindFirstChild(petrifyStatueMaterial.materialVariant)

                            if if v17 == nil then v17 else v17:IsA("MaterialVariant") then
                                p10.Material = v17.BaseMaterial
                            end

                            p10.MaterialVariant = petrifyStatueMaterial.materialVariant
                        elseif petrifyStatueMaterial.material ~= nil then
                            p10.Material = petrifyStatueMaterial.material
                            p10.MaterialVariant = ""
                        end
                    end
                end

                for v18, v19 in Descendants do
                    v14 = v15
                    v16(v19, v18 - 1, Descendants)
                end
            end
        else
            v14 = v3
        end

        local Highlight = clone:FindFirstChildWhichIsA("Highlight")

        if Highlight ~= nil then
            Highlight:Destroy()
        end

        KnitClient.Controllers.EntityHighlightController:highlight(clone, {
            transparency = 0,
            fadeInTime = 1,
            lastsForever = true,
            color = v14,
            shouldApplyToPart = function(p11) -- shouldApplyToPart | line: 254
                -- upvalues: ArmorSlot (copy)
                local Accessory = p11:FindFirstAncestorWhichIsA("Accessory")

                if not Accessory or Accessory:GetAttribute("ArmorSlot") ~= ArmorSlot.HELMET then
                    return true
                end

                local Descendants = Accessory:GetDescendants()

                local function v20(p12) -- line: 259
                    if p12:IsA("Texture") then
                        p12.Transparency = 1
                    end
                end

                for v21, v22 in Descendants do
                    local _ = v21 - 1

                    if v22:IsA("Texture") then
                        v22.Transparency = 1
                    end
                end

                return false
            end
        })

        if p9.penguin then
            return nil
        end

        local Animator = clone.Humanoid.Animator
        local PlayingAnimationTracks = p9.to.Humanoid.Animator:GetPlayingAnimationTracks()
        local t9 = {}

        for _, v23 in PlayingAnimationTracks do
            if v23.Animation then
                local track = Animator:LoadAnimation(v23.Animation)

                track:AdjustWeight(v23.WeightTarget)
                track:AdjustSpeed(v23.Speed)
                track:Play()
                track.TimePosition = v23.TimePosition
                table.insert(t9, {
                    startingSpeed = v23.Speed,
                    animationTrack = track
                })
            end
        end

        default2(1, InOutQuart, function(p13) -- line: 293
            -- upvalues: t9 (copy), Linear (copy)
            for _, v24 in t9 do
                v24.animationTrack:AdjustSpeed(Linear(1 - p13, v24.startingSpeed, -v24.startingSpeed, 1))
            end
        end, 1, 0)
    end):andThen(function(p14) -- line: 298
        -- upvalues: p6 (copy)
        p6:GiveTask(p14)
    end)
    p6:GiveTask(WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.MINER_MINE_STONE) }, function(p15, p16) -- line: 302
        -- upvalues: p5 (copy), Players (copy)
        local Character = p15.Character

        if not Character or p15.UserId == Players.LocalPlayer.UserId or p5.mineCooldowns:has(p15.UserId) and p15.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        p5.mineCooldowns:add(p15.UserId)

        local PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        local v25 = p5:getClosestPetrifiedPlayer(PrimaryPart)

        if not v25 then
            return nil
        end

        p5:setupMineAnimationEffects(p15, p16, v25)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 329
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 331
end

function self.onAbilityUsed(_, _, _) -- line: 333
end

function self.setupMineAnimationEffects(p24, p25, p26, p27) -- line: 335
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local Character = p25.Character

    if not Character then
        return nil
    end

    local v26 = EntityUtil:getEntity(p25)
    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not PrimaryPart then
        return nil
    end

    local v27 = Maid.new()

    if v26 ~= nil then
        v26 = v26:getItemInHandClient()
    end

    if v26 then
        for _, descendant in v26:GetDescendants() do
            if descendant:IsA("BasePart") then
                local Transparency = descendant.Transparency

                descendant.Transparency = 1
                v27:GiveTask(function() -- line: 360
                    -- upvalues: descendant (copy), Transparency (copy)
                    descendant.Transparency = Transparency
                end)
            end
        end
    end

    local v28 = Character == Players.LocalPlayer.Character
    local MinerPickaxe = ReplicatedStorage.Assets.Effects.MinerPickaxe
    local v30 = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(Character)]

    if v30.miner then
        MinerPickaxe = ReplicatedStorage.Assets.Effects:FindFirstChild(v30.miner.pickaxeSkinName) or MinerPickaxe
    end

    local clone = MinerPickaxe:Clone()

    clone.Parent = Character
    WeldUtil:weldCharacterAccessories(Character)

    local clone2 = ReplicatedStorage.Assets.Effects.MinerStoneHit:Clone()
    local PrimaryPart2 = p27.PrimaryPart

    if PrimaryPart2 ~= nil then
        PrimaryPart2 = PrimaryPart2.CFrame
    end

    clone2.CFrame = if PrimaryPart2 == nil then CFrame.new() else PrimaryPart2
    clone2.Anchored = true
    clone2.Parent = Workspace
    GameQueryUtil:setQueryIgnored(clone2, true)
    v27:GiveTask(function() -- line: 393
        -- upvalues: clone2 (copy)
        task.delay(3, function() -- line: 395
            -- upvalues: clone2 (copy)
            clone2:Destroy()
        end)
    end)

    local v31 = {
        GameSound.MINER_STONE_HIT_1,
        GameSound.MINER_STONE_HIT_2,
        GameSound.MINER_STONE_HIT_3
    }
    local v32 = GameSound.MINER_STONE_BREAK

    if v30.miner then
        if v30.miner.hitParticleColor then
            for v33, descendant in (clone2:GetDescendants()) do
                local _ = v33 - 1

                if descendant:IsA("ParticleEmitter") then
                    descendant.Color = v30.miner.hitParticleColor
                end
            end
        end

        if v30.miner.pickaxeHitSounds then
            v31 = v30.miner.pickaxeHitSounds
        end

        local statueBreakSound = v30.miner.statueBreakSound

        if statueBreakSound ~= "" and statueBreakSound then
            v32 = v30.miner.statueBreakSound
        end
    end

    local function v34(p28) -- line: 423
        -- upvalues: Character (copy), v28 (copy), KnitClient2 (copy)
        if not v28 then
            return
        end

        local PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if PrimaryPart then
            KnitClient2.Controllers.ScreenShakeController:shake(PrimaryPart.Position, PrimaryPart * Vector3.new(-0.25, -1, -1) - PrimaryPart.Position, {
                duration = 0.15,
                cycles = 2,
                magnitude = 0.07 * p28
            })
        end
    end

    local connection

    connection = p26:GetMarkerReachedSignal("hammer_1"):Connect(function() -- line: 445
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v27 (copy), clone2 (copy), v31 (ref), v34 (copy), connection (ref), v28 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t1 (copy)
        connection:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t1, v27)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v35 = v31[1]
        local PrimaryPart2

        if not v28 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t12 = {
            position = PrimaryPart2
        }

        t12.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v35, t12)
        v34(1)
    end)

    local connection2

    connection2 = p26:GetMarkerReachedSignal("hammer_2"):Connect(function() -- line: 469
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v27 (copy), clone2 (copy), v31 (ref), v34 (copy), connection2 (ref), v28 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t2 (copy)
        connection2:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t2, v27)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v36 = v31[2]
        local PrimaryPart2

        if not v28 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t13 = {
            position = PrimaryPart2
        }

        t13.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v36, t13)
        v34(1.25)
    end)

    local connection3

    connection3 = p26:GetMarkerReachedSignal("hammer_3"):Connect(function() -- line: 493
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v27 (copy), clone2 (copy), v31 (ref), v34 (copy), connection3 (ref), v28 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t3 (copy)
        connection3:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t3, v27)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v37 = v31[3]
        local PrimaryPart2

        if not v28 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t14 = {
            position = PrimaryPart2
        }

        t14.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v37, t14)
        v34(1.25)
    end)

    local connection4

    connection4 = p26:GetMarkerReachedSignal("hammer_4"):Connect(function() -- line: 517
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v27 (copy), clone2 (copy), v32 (ref), v34 (copy), connection4 (ref), v28 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t4 (copy)
        connection4:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t4, v27)
        EffectUtil:playEffects({
            clone2
        }, nil, {
            particleMultiplier = 3
        })

        local v38 = v32
        local PrimaryPart2

        if not v28 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t15 = {
            position = PrimaryPart2
        }

        t15.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v38, t15)
        v34(2)
    end)
    p26.Stopped:Connect(function() -- line: 543
        -- upvalues: v27 (copy), clone (copy)
        clone:Destroy()
        v27:DoCleaning()
    end)
    p26.Destroying:Connect(function() -- line: 547
        -- upvalues: v27 (copy), clone (copy)
        clone:Destroy()
        v27:DoCleaning()
    end)
end

function self.playMinedPartEffect(p29, p30, p31, p32, p33) -- line: 552
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), Workspace (copy)
    for _, v39 in p29:getChipParts(p31, p32) do
        local clone = v39:Clone()

        p29:destroyClonedPartJoints(clone)
        clone.CFrame = v39.CFrame
        clone.Anchored = false
        clone.CanCollide = true
        GameQueryUtil:setQueryIgnored(clone, false)
        clone.Parent = Workspace

        local Parent, CFrame, Transparency = v39.Parent, v39.CFrame, v39.Transparency

        v39.Transparency = 1
        v39.Parent = nil
        p33:GiveTask(function() -- line: 566
            -- upvalues: p31 (copy), v39 (copy), clone (copy), Parent (copy), CFrame (copy), Transparency (copy), CollectionService (copy)
            task.delay(1, function() -- line: 567
                -- upvalues: p31 (copy), v39 (copy), Parent (copy), CFrame (copy), Transparency (copy), CollectionService (copy)
                if not (Parent and CollectionService:HasTag(p31, "petrified-player")) then
                    v39:Destroy()
                else
                    v39.Parent = Parent
                    v39.CFrame = CFrame
                    v39.Transparency = Transparency
                end
            end)
            task.delay(3, function() -- line: 576
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
        p29:throwPart(p30, clone)
        task.delay(1.5, function() -- line: 581
            -- upvalues: p29 (copy), clone (copy)
            p29:despawnPart(clone)
        end)
    end
end

function self.getChipParts(p34, p35, p36) -- line: 586
    local t16 = {}
    local t17 = {}

    for _, v40 in p36 do
        local v41 = p35:FindFirstChild(v40)

        if if v41 == nil then v41 else v41:IsA("BasePart") then
            t16[v41] = true
            t17[v41] = true
        end
    end

    for v42 in t16 do
        for _, v43 in v42:GetConnectedParts(false) do
            if t16[v43] ~= nil or p34:shouldChipConnectedPart(p35, v43) then
                t17[v43] = true
            end
        end
    end

    local t18 = {}

    for v44 in t17 do
        table.insert(t18, v44)

        local _ = #t18
    end

    return t18
end

function self.shouldChipConnectedPart(_, p38, p39) -- line: 618
    if not p39:IsDescendantOf(p38) or p39.Parent == p38 then
        return false
    end

    if p39:FindFirstAncestorWhichIsA("Accessory") == nil then
        return p39:FindFirstAncestor("3DClothing") ~= nil
    end

    return true
end

function self.destroyClonedPartJoints(_, p41) -- line: 627
    for _, descendant in p41:GetDescendants() do
        if descendant:IsA("JointInstance") then
            descendant:Destroy()
        elseif descendant:IsA("Constraint") then
            descendant:Destroy()
        elseif descendant:IsA("ProximityPrompt") then
            descendant:Destroy()
        end
    end
end

function self.throwPart(_, p43, p44) -- line: 634
    local v45 = p44.Position - p43
    local v46 = Vector3.new(v45.X, 0, v45.Z)

    p44:ApplyImpulse(((if v46.Magnitude > 0 then v46.Unit * 20 else Vector3.new(0, 0, -20)) + Vector3.new(0, 30, 0)) * p44.AssemblyMass)
    p44:ApplyAngularImpulse(Vector3.new(5, 10, 5) * p44.AssemblyMass)
end

function self.despawnPart(p45, p46) -- line: 652
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
    if not p46.Parent then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(GameSound.ROCK_CRUMBLE_1, GameSound.ROCK_CRUMBLE_2, GameSound.ROCK_CRUMBLE_3), {
        volumeMultiplier = 0.2,
        position = p46.Position,
        category = AudioCategory.EFFECTS
    })

    local ConnectedParts = p46:GetConnectedParts(false)

    p46:Destroy()
    task.delay(0.12, function() -- line: 664
        -- upvalues: p45 (copy), ConnectedParts (copy)
        for v48, v49 in ConnectedParts do
            local _ = v48 - 1

            p45:despawnPart(v49)
        end
    end)
end

function self.releasePetrifyModel(p47, p48) -- line: 673
    -- upvalues: GameQueryUtil (copy), Workspace (copy)
    local Model = Instance.new("Model")

    Model.Name = p48.Name .. "_Debris"
    Model.Parent = Workspace

    for _, descendant in p48:GetDescendants() do
        if descendant:IsA("BasePart") then
            local clone = descendant:Clone()

            p47:destroyClonedPartJoints(clone)
            clone.CFrame = descendant.CFrame
            clone.Anchored = false
            clone.CanCollide = descendant.Transparency < 1
            GameQueryUtil:setQueryIgnored(clone, false)
            clone.Parent = Model
        end
    end

    p48:Destroy()
    task.delay(3, function() -- line: 689
        -- upvalues: Model (copy)
        Model:Destroy()
    end)
end

function self.removePetrifyInteraction(_, p50) -- line: 693
    -- upvalues: CollectionService (copy)
    CollectionService:RemoveTag(p50, "petrified-player")

    local PetrifyId = p50:GetAttribute("PetrifyId")

    if type(PetrifyId) == "string" then
        CollectionService:RemoveTag(p50, "petrified-player:" .. PetrifyId)
    end

    local PrimaryPart = p50.PrimaryPart

    if PrimaryPart then
        CollectionService:RemoveTag(PrimaryPart, "MinerInteraction")
    end
end

function self.destroyPetrifyModel(p51, p52, p53) -- line: 704
    p51:removePetrifyInteraction(p52)

    if not p53 then
        p52:Destroy()

        return nil
    end

    p51:releasePetrifyModel(p52)
end

function self.getPetrifyModel(_, p55) -- line: 712
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("petrified-player:" .. p55)

    local function v50(_) -- line: 714
        return true
    end

    for v51, v52 in Tagged do
        local _ = v51 - 1

        return v52
    end

    return nil
end

function self.getClosestPetrifiedPlayer(_, p58) -- line: 728
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("petrified-player")

    local function v53(p59) -- line: 730
        return p59.PrimaryPart ~= nil
    end

    local t19 = {}
    local n1 = 0

    for v54, v55 in Tagged do
        local _ = v54 - 1

        if v55.PrimaryPart ~= nil == true then
            n1 += 1
            t19[n1] = v55
        end
    end

    local function v56(p60, p61) -- line: 743
        -- upvalues: p58 (copy)
        return (p60.PrimaryPart.Position - p58).Magnitude < (p61.PrimaryPart.Position - p58).Magnitude
    end

    table.sort(t19, v56)

    local function v57(_) -- line: 752
        return true
    end

    local v58

    for v59, v60 in t19 do
        local _ = v59 - 1

        v58 = v60
        break
    end

    return v58
end

function self.setupMinerPrompts(p63, p64) -- line: 767
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), QueueType (copy), default3 (copy)
    local minerPromptMaid = p63.minerPromptMaid

    if minerPromptMaid ~= nil then
        minerPromptMaid:Destroy()
    end

    return KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Gather",
        interactionTag = "MinerInteraction",
        maxActivationDistance = 6,
        removePromptOnInteract = false,
        interactionObjectText = KnitClient.Controllers.MatchController:getQueueType() == QueueType.SURVIVAL and "Petrified Penguin" or "Petrified Player",
        holdDuration = p64,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(_, p66, _) -- onInteracted | line: 782
            -- upvalues: default3 (copy)
            local Parent = p66.Parent

            if Parent == nil or not Parent:IsA("Model") then
                return nil
            end

            default3.Client:Get("DestroyPetrifiedPlayer"):SendToServer({
                petrifyId = Parent:GetAttribute("PetrifyId")
            })
        end,
        promptButtonHoldBegan = function(_, p69, p70) -- promptButtonHoldBegan | line: 791
            -- upvalues: p63 (copy), Flamework (copy), Maid (copy), Players (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy)
            local Team = p69:GetAttribute("Team")
            local myTeam = ClientStore:getState().Game.myTeam

            if myTeam ~= nil then
                myTeam = myTeam.id
            end

            if Team == myTeam then
                p70:InputHoldEnd()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You cannot mine your teammates!"
                })

                return nil
            end

            local v61 = Maid.new()
            local v62 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.MINER_MINE_STONE)
            local v63 = if p69:IsA("Model") then p69 else p69.Parent

            if v62 and (if v63 == nil then v63 else v63:IsA("Model")) then
                p63:setupMineAnimationEffects(Players.LocalPlayer, v62, v63)
            end

            v61:GiveTask(function() -- line: 819
                -- upvalues: v62 (copy)
                if v62 ~= nil then
                    v62:Stop()
                end

                if v62 ~= nil then
                    v62:Destroy()
                end
            end)
            p70.PromptButtonHoldEnded:Connect(function() -- line: 829
                -- upvalues: v61 (copy)
                v61:DoCleaning()
            end)
        end
    })
end

KnitClient.CreateController(self.new())

return nil
