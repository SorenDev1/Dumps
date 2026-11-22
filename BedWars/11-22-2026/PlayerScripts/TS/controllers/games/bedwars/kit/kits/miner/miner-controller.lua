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
    __tostring = function() -- __tostring | line: 51
        return "MinerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: ExpireList (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.MINER)
    p1.Name = "MinerController"
    p1.mineCooldowns = ExpireList.new(2)
end

function self.onKitLocalActivated(p2, p3) -- line: 66
    -- upvalues: Maid (copy)
    if not p2.minerPromptMaid then
        p2.minerPromptMaid = Maid.new()
    end

    p2.minerPromptMaid:GiveTask(p2:setupMinerPrompts(2.5))
    p3:GiveTask(p2.minerPromptMaid)
end

function self.onKitLocalDeactivated(_) -- line: 73
end

function self.onKitReplicationActivated(p5, p6) -- line: 75
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), KnitClient2 (copy), InOutQuart (copy), Linear (copy), default (copy), CollectionService (copy), MaterialService (copy), Players (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), ArmorSlot (copy), default3 (copy), GameSound (copy), v3 (copy)
    default3.Client:OnEvent("PetrifiedPlayerDestroyed", function(p7) -- line: 76
        -- upvalues: p5 (copy), KnitClient2 (copy), default (copy), Players (copy), EntityUtil (copy)
        local v6 = p7.destroyer == Players.LocalPlayer

        default.Debug("Petrified player was destroyed")

        local v7 = p5:getPetrifyModel(p7.petrifyId)

        if (if v7 == nil then v7 else v7.PrimaryPart) == nil then
            return nil
        end

        if p7.destroyer then
            local destroyer = p7.destroyer

            KnitClient2.Controllers.ReceiveItemEffectController:playEffectForItems(p7.rewards, v7.PrimaryPart.Position, function() -- line: 89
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
    end):andThen(function(p8) -- line: 102
        -- upvalues: p6 (copy)
        p6:GiveTask(p8)
    end)
    default3.Client:OnEvent("Petrified", function(p9) -- line: 106
        -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InOutQuart (copy), Linear (copy), CollectionService (copy), MaterialService (copy), Workspace (copy), default2 (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), ArmorSlot (copy), GameSound (copy), v3 (copy)
        p9.to.Archivable = true

        local clone = p9.to:Clone()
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
        clone.HumanoidRootPart.Anchored = true

        local Team = p9.to:GetAttribute("Team")

        clone:SetAttribute("Team", Team)

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart:SetAttribute("Team", Team)
        end

        local v12 = EntityUtil:getEntity(p9.to)

        if v12 ~= nil then
            v12:getPlayer()
        end

        clone:SetAttribute("PetrifyId", p9.petrifyId)
        CollectionService:AddTag(clone, "petrified-player")
        CollectionService:AddTag(clone.PrimaryPart, "MinerInteraction")
        CollectionService:AddTag(clone, "petrified-player:" .. p9.petrifyId)

        for _, descendant in p9.to:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1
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

        local v14 = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(p9.killer)]
        local v15

        if v14.miner then
            local v16 = if v14.miner.petrifyStatueColor then v14.miner.petrifyStatueColor else v3
            local petrifyStatueMaterial = v14.miner.petrifyStatueMaterial

            v15 = v16

            if petrifyStatueMaterial then
                local Descendants = clone:GetDescendants()

                local function v17(p10) -- line: 191
                    -- upvalues: petrifyStatueMaterial (copy), MaterialService (copy)
                    if p10:IsA("BasePart") then
                        if petrifyStatueMaterial.materialVariant ~= nil then
                            local v18 = MaterialService:FindFirstChild(petrifyStatueMaterial.materialVariant)

                            if if v18 == nil then v18 else v18:IsA("MaterialVariant") then
                                p10.Material = v18.BaseMaterial
                            end

                            p10.MaterialVariant = petrifyStatueMaterial.materialVariant
                        elseif petrifyStatueMaterial.material ~= nil then
                            p10.Material = petrifyStatueMaterial.material
                            p10.MaterialVariant = ""
                        end
                    end
                end

                for v19, v20 in Descendants do
                    v15 = v16
                    v17(v20, v19 - 1, Descendants)
                end
            end
        else
            v15 = v3
        end

        local Highlight = clone:FindFirstChildWhichIsA("Highlight")

        if Highlight ~= nil then
            Highlight:Destroy()
        end

        KnitClient.Controllers.EntityHighlightController:highlight(clone, {
            transparency = 0,
            fadeInTime = 1,
            lastsForever = true,
            color = v15,
            shouldApplyToPart = function(p11) -- shouldApplyToPart | line: 225
                -- upvalues: ArmorSlot (copy)
                local Accessory = p11:FindFirstAncestorWhichIsA("Accessory")

                if not Accessory or Accessory:GetAttribute("ArmorSlot") ~= ArmorSlot.HELMET then
                    return true
                end

                local Descendants = Accessory:GetDescendants()

                local function v21(p12) -- line: 230
                    if p12:IsA("Texture") then
                        p12.Transparency = 1
                    end
                end

                for v22, v23 in Descendants do
                    local _ = v22 - 1

                    if v23:IsA("Texture") then
                        v23.Transparency = 1
                    end
                end

                return false
            end
        })

        local PlayingAnimationTracks = p9.to.Humanoid.Animator:GetPlayingAnimationTracks()
        local t9 = {}

        for _, v24 in PlayingAnimationTracks do
            if v24.Animation then
                local track = clone.Humanoid.Animator:LoadAnimation(v24.Animation)

                track:AdjustWeight(v24.WeightTarget)
                track:AdjustSpeed(v24.Speed)
                track:Play()
                track.TimePosition = v24.TimePosition
                table.insert(t9, {
                    startingSpeed = v24.Speed,
                    animationTrack = track
                })
            end
        end

        default2(1, InOutQuart, function(p13) -- line: 260
            -- upvalues: t9 (copy), Linear (copy)
            for _, v25 in t9 do
                v25.animationTrack:AdjustSpeed(Linear(1 - p13, v25.startingSpeed, -v25.startingSpeed, 1))
            end
        end, 1, 0)
    end):andThen(function(p14) -- line: 265
        -- upvalues: p6 (copy)
        p6:GiveTask(p14)
    end)
    p6:GiveTask(WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.MINER_MINE_STONE) }, function(p15, p16) -- line: 269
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

        local v26 = p5:getClosestPetrifiedPlayer(PrimaryPart)

        if not v26 then
            return nil
        end

        p5:setupMineAnimationEffects(p15, p16, v26)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 296
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 298
end

function self.onAbilityUsed(_, _, _) -- line: 300
end

function self.setupMineAnimationEffects(p24, p25, p26, p27) -- line: 302
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local Character = p25.Character

    if not Character then
        return nil
    end

    local v27 = EntityUtil:getEntity(p25)
    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not PrimaryPart then
        return nil
    end

    local v28 = Maid.new()

    if v27 ~= nil then
        v27 = v27:getItemInHandClient()
    end

    if v27 then
        for _, descendant in v27:GetDescendants() do
            if descendant:IsA("BasePart") then
                local Transparency = descendant.Transparency

                descendant.Transparency = 1
                v28:GiveTask(function() -- line: 327
                    -- upvalues: descendant (copy), Transparency (copy)
                    descendant.Transparency = Transparency
                end)
            end
        end
    end

    local v29 = Character == Players.LocalPlayer.Character
    local MinerPickaxe = ReplicatedStorage.Assets.Effects.MinerPickaxe
    local v31 = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(Character)]

    if v31.miner then
        MinerPickaxe = ReplicatedStorage.Assets.Effects:FindFirstChild(v31.miner.pickaxeSkinName) or MinerPickaxe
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
    v28:GiveTask(function() -- line: 360
        -- upvalues: clone2 (copy)
        task.delay(3, function() -- line: 362
            -- upvalues: clone2 (copy)
            clone2:Destroy()
        end)
    end)

    local v32 = {
        GameSound.MINER_STONE_HIT_1,
        GameSound.MINER_STONE_HIT_2,
        GameSound.MINER_STONE_HIT_3
    }
    local v33 = GameSound.MINER_STONE_BREAK

    if v31.miner then
        if v31.miner.hitParticleColor then
            for v34, descendant in (clone2:GetDescendants()) do
                local _ = v34 - 1

                if descendant:IsA("ParticleEmitter") then
                    descendant.Color = v31.miner.hitParticleColor
                end
            end
        end

        if v31.miner.pickaxeHitSounds then
            v32 = v31.miner.pickaxeHitSounds
        end

        local statueBreakSound = v31.miner.statueBreakSound

        if statueBreakSound ~= "" and statueBreakSound then
            v33 = v31.miner.statueBreakSound
        end
    end

    local function v35(p28) -- line: 390
        -- upvalues: Character (copy), v29 (copy), KnitClient2 (copy)
        if not v29 then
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

    connection = p26:GetMarkerReachedSignal("hammer_1"):Connect(function() -- line: 412
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v28 (copy), clone2 (copy), v32 (ref), v35 (copy), connection (ref), v29 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t1 (copy)
        connection:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t1, v28)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v36 = v32[1]
        local PrimaryPart2

        if not v29 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t12 = {
            position = PrimaryPart2
        }

        t12.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v36, t12)
        v35(1)
    end)

    local connection2

    connection2 = p26:GetMarkerReachedSignal("hammer_2"):Connect(function() -- line: 436
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v28 (copy), clone2 (copy), v32 (ref), v35 (copy), connection2 (ref), v29 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t2 (copy)
        connection2:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t2, v28)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v37 = v32[2]
        local PrimaryPart2

        if not v29 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t13 = {
            position = PrimaryPart2
        }

        t13.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v37, t13)
        v35(1.25)
    end)

    local connection3

    connection3 = p26:GetMarkerReachedSignal("hammer_3"):Connect(function() -- line: 460
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v28 (copy), clone2 (copy), v32 (ref), v35 (copy), connection3 (ref), v29 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t3 (copy)
        connection3:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t3, v28)
        EffectUtil:playEffects({
            clone2
        }, nil)

        local v38 = v32[3]
        local PrimaryPart2

        if not v29 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t14 = {
            position = PrimaryPart2
        }

        t14.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v38, t14)
        v35(1.25)
    end)

    local connection4

    connection4 = p26:GetMarkerReachedSignal("hammer_4"):Connect(function() -- line: 484
        -- upvalues: p24 (copy), p27 (copy), Character (copy), PrimaryPart (ref), v28 (copy), clone2 (copy), v33 (ref), v35 (copy), connection4 (ref), v29 (copy), AudioCategory (copy), AudioManager (copy), EffectUtil (copy), t4 (copy)
        connection4:Disconnect()
        p24:playMinedPartEffect(PrimaryPart, p27, t4, v28)
        EffectUtil:playEffects({
            clone2
        }, nil, {
            particleMultiplier = 3
        })

        local v39 = v33
        local PrimaryPart2

        if not v29 then
            PrimaryPart2 = Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position
            end
        end

        local t15 = {
            position = PrimaryPart2
        }

        t15.category = AudioCategory.GAMEPLAY
        AudioManager:playAudio(v39, t15)
        v35(2)
    end)
    p26.Stopped:Connect(function() -- line: 510
        -- upvalues: v28 (copy), clone (copy)
        clone:Destroy()
        v28:DoCleaning()
    end)
    p26.Destroying:Connect(function() -- line: 514
        -- upvalues: v28 (copy), clone (copy)
        clone:Destroy()
        v28:DoCleaning()
    end)
end

function self.playMinedPartEffect(p29, p30, p31, p32, p33) -- line: 519
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), Workspace (copy)
    for _, v40 in p29:getChipParts(p31, p32) do
        local clone = v40:Clone()

        p29:destroyClonedPartJoints(clone)
        clone.CFrame = v40.CFrame
        clone.Anchored = false
        clone.CanCollide = true
        GameQueryUtil:setQueryIgnored(clone, false)
        clone.Parent = Workspace

        local Parent, CFrame, Transparency = v40.Parent, v40.CFrame, v40.Transparency

        v40.Transparency = 1
        v40.Parent = nil
        p33:GiveTask(function() -- line: 533
            -- upvalues: p31 (copy), v40 (copy), clone (copy), Parent (copy), CFrame (copy), Transparency (copy), CollectionService (copy)
            task.delay(1, function() -- line: 534
                -- upvalues: p31 (copy), v40 (copy), Parent (copy), CFrame (copy), Transparency (copy), CollectionService (copy)
                if not (Parent and CollectionService:HasTag(p31, "petrified-player")) then
                    v40:Destroy()
                else
                    v40.Parent = Parent
                    v40.CFrame = CFrame
                    v40.Transparency = Transparency
                end
            end)
            task.delay(3, function() -- line: 543
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
        p29:throwPart(p30, clone)
        task.delay(1.5, function() -- line: 548
            -- upvalues: p29 (copy), clone (copy)
            p29:despawnPart(clone)
        end)
    end
end

function self.getChipParts(p34, p35, p36) -- line: 553
    local t16 = {}
    local t17 = {}

    for _, v41 in p36 do
        local v42 = p35:FindFirstChild(v41)

        if if v42 == nil then v42 else v42:IsA("BasePart") then
            t16[v42] = true
            t17[v42] = true
        end
    end

    for v43 in t16 do
        for _, v44 in v43:GetConnectedParts(false) do
            if t16[v44] ~= nil or p34:shouldChipConnectedPart(p35, v44) then
                t17[v44] = true
            end
        end
    end

    local t18 = {}

    for v45 in t17 do
        table.insert(t18, v45)

        local _ = #t18
    end

    return t18
end

function self.shouldChipConnectedPart(_, p38, p39) -- line: 585
    if not p39:IsDescendantOf(p38) or p39.Parent == p38 then
        return false
    end

    if p39:FindFirstAncestorWhichIsA("Accessory") == nil then
        return p39:FindFirstAncestor("3DClothing") ~= nil
    end

    return true
end

function self.destroyClonedPartJoints(_, p41) -- line: 594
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

function self.throwPart(_, p43, p44) -- line: 601
    local v46 = p44.Position - p43
    local v47 = Vector3.new(v46.X, 0, v46.Z)

    p44:ApplyImpulse(((if v47.Magnitude > 0 then v47.Unit * 20 else Vector3.new(0, 0, -20)) + Vector3.new(0, 30, 0)) * p44.AssemblyMass)
    p44:ApplyAngularImpulse(Vector3.new(5, 10, 5) * p44.AssemblyMass)
end

function self.despawnPart(p45, p46) -- line: 619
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
    task.delay(0.12, function() -- line: 631
        -- upvalues: p45 (copy), ConnectedParts (copy)
        for v49, v50 in ConnectedParts do
            local _ = v49 - 1

            p45:despawnPart(v50)
        end
    end)
end

function self.releasePetrifyModel(p47, p48) -- line: 640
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
    task.delay(3, function() -- line: 656
        -- upvalues: Model (copy)
        Model:Destroy()
    end)
end

function self.removePetrifyInteraction(_, p50) -- line: 660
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

function self.destroyPetrifyModel(p51, p52, p53) -- line: 671
    p51:removePetrifyInteraction(p52)

    if not p53 then
        p52:Destroy()

        return nil
    end

    p51:releasePetrifyModel(p52)
end

function self.getPetrifyModel(_, p55) -- line: 679
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("petrified-player:" .. p55)

    local function v51(_) -- line: 681
        return true
    end

    for v52, v53 in Tagged do
        local _ = v52 - 1

        return v53
    end

    return nil
end

function self.getClosestPetrifiedPlayer(_, p58) -- line: 695
    -- upvalues: CollectionService (copy)
    local Tagged = CollectionService:GetTagged("petrified-player")

    local function v54(p59) -- line: 697
        return p59.PrimaryPart ~= nil
    end

    local t19 = {}
    local n1 = 0

    for v55, v56 in Tagged do
        local _ = v55 - 1

        if v56.PrimaryPart ~= nil == true then
            n1 += 1
            t19[n1] = v56
        end
    end

    local function v57(p60, p61) -- line: 710
        -- upvalues: p58 (copy)
        return (p60.PrimaryPart.Position - p58).Magnitude < (p61.PrimaryPart.Position - p58).Magnitude
    end

    table.sort(t19, v57)

    local function v58(_) -- line: 719
        return true
    end

    local v59

    for v60, v61 in t19 do
        local _ = v60 - 1

        v59 = v61
        break
    end

    return v59
end

function self.setupMinerPrompts(p63, p64) -- line: 734
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), default3 (copy)
    local minerPromptMaid = p63.minerPromptMaid

    if minerPromptMaid ~= nil then
        minerPromptMaid:Destroy()
    end

    return KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Gather",
        interactionObjectText = "Petrified Player",
        interactionTag = "MinerInteraction",
        maxActivationDistance = 6,
        removePromptOnInteract = false,
        holdDuration = p64,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(_, p66, _) -- onInteracted | line: 749
            -- upvalues: default3 (copy)
            local Parent = p66.Parent

            if Parent == nil or not Parent:IsA("Model") then
                return nil
            end

            default3.Client:Get("DestroyPetrifiedPlayer"):SendToServer({
                petrifyId = Parent:GetAttribute("PetrifyId")
            })
        end,
        promptButtonHoldBegan = function(_, p69, p70) -- promptButtonHoldBegan | line: 758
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

            local v62 = Maid.new()
            local v63 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.MINER_MINE_STONE)
            local v64 = if p69:IsA("Model") then p69 else p69.Parent

            if v63 and (if v64 == nil then v64 else v64:IsA("Model")) then
                p63:setupMineAnimationEffects(Players.LocalPlayer, v63, v64)
            end

            v62:GiveTask(function() -- line: 786
                -- upvalues: v63 (copy)
                if v63 ~= nil then
                    v63:Stop()
                end

                if v63 ~= nil then
                    v63:Destroy()
                end
            end)
            p70.PromptButtonHoldEnded:Connect(function() -- line: 796
                -- upvalues: v62 (copy)
                v62:DoCleaning()
            end)
        end
    })
end

KnitClient.CreateController(self.new())

return nil
