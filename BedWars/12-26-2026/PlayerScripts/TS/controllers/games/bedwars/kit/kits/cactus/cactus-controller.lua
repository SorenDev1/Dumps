-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ConstantManager, DeviceUtil = out.AudioCategory, out.AnimationUtil, out.ConstantManager, out.DeviceUtil
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out", "sync-event-priority").SyncEventPriority
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear, OutQuad = v1.InQuad, v1.Linear, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CactusBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cactus-balance").CactusBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v2 = ConstantManager.registerConstants(script, {
    offset = 0.58
})
local v3 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 2),
    NumberSequenceKeypoint.new(0.1, 3),
    NumberSequenceKeypoint.new(0.2, 5),
    NumberSequenceKeypoint.new(0.3, 10),
    NumberSequenceKeypoint.new(0.4, 15),
    NumberSequenceKeypoint.new(0.5, 20),
    NumberSequenceKeypoint.new(0.6, 25),
    NumberSequenceKeypoint.new(0.7, 30),
    NumberSequenceKeypoint.new(0.8, 30),
    NumberSequenceKeypoint.new(0.9, 30),
    NumberSequenceKeypoint.new(1, 30)
})
local t1 = {
    3, 6, 8, 10
}
local t2 = {
    GameSound.CACTUS_ABSORB_1,
    GameSound.CACTUS_ABSORB_2,
    GameSound.CACTUS_ABSORB_3,
    GameSound.CACTUS_ABSORB_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "CactusController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: Maid (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy), t2 (copy)
    local CACTUS = BedwarsKit.CACTUS
    local t6 = {
        animations = { AnimationType.CACTUS_CAST }
    }
    local t7 = {
        GameSound.CACTUS_ATTACH,
        GameSound.CACTUS_LOOP
    }
    local v6 = #t7

    table.move(t2, 1, #t2, v6 + 1, t7)
    t6.sounds = t7
    BaseKitController.constructor(p1, CACTUS, t6)
    p1.Name = "CactusController"
    p1.chargeMaid = Maid.new()
    p1.buttonMaid = Maid.new()
    p1.linkMap = {}
    p1.linkCount = {}
    p1.loopAudioPlayerMap = {}
end

function self.KnitStart(p2) -- line: 78
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 81
    -- upvalues: Flamework (copy), SyncEventPriority (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), CactusBalance (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CACTUS_FIRE, AbilityMeta[AbilityId.CACTUS_FIRE].triggerConfig):andThen(function(p5) -- line: 83
        -- upvalues: p3 (copy)
        p3.buttonMaid:GiveTask(p5)
        p3.abilityRef = p5
    end)
    p3.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.CACTUS_FIRE)
    p4:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p6) -- line: 89
        -- upvalues: CactusBalance (copy)
        p6.attackSpeed += CactusBalance.ATTACK_SPEED_MODIFY
        p6.config = {
            respectAttackSpeedOverride = true
        }
    end))
    p4:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p7) -- line: 95
        p7.config = {
            respectAttackSpeedOverride = true
        }
    end))
end

function self.onKitLocalDeactivated(_) -- line: 101
end

function self.onKitReplicationActivated(p9, p10) -- line: 103
    -- upvalues: EntityUtil (copy), default2 (copy)
    p10:GiveTask(default2.Client:Get("CactusLinkStart"):Connect(function(p11) -- line: 104
        -- upvalues: p9 (copy), EntityUtil (copy)
        local victim = p11.victim

        if not victim then
            return nil
        end

        local v7 = EntityUtil:getEntity(victim)

        if v7 then
            p9:createLink(p11.user, v7, true, p11.id)
        end
    end))
    p10:GiveTask(default2.Client:Get("CactusLinkBreak"):Connect(function(p12) -- line: 114
        -- upvalues: p9 (copy)
        p9:removeLink(p12.id, p12.user)
    end))
    p10:GiveTask(default2.Client:Get("CactusGainMaxHealth"):Connect(function(p13) -- line: 117
        -- upvalues: p9 (copy)
        p9:createSiphonEffect(p13.user, p13.victim, p13.effectSize)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 121
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 123
end

function self.onAbilityUsed(p18, p19, p20) -- line: 125
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), v3 (copy)
    if p20.ability ~= AbilityId.CACTUS_FIRE then
        return
    end

    local PrimaryPart = p19.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    p18:cactusEffect(p19)

    local clone = ReplicatedStorage.Assets.Effects.CactusPulse:Clone()
    local v8 = p18:getKitSkinData(p19)

    if v8 ~= nil then
        v8 = v8.cactusAttachSound
    end

    if v8 == nil then
        v8 = GameSound.CACTUS_ATTACH
    end

    AudioManager:playAudio(v8, {
        rollOffMaxDistance = 220,
        position = PrimaryPart.Position,
        category = AudioCategory.EFFECTS
    })

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    clone:PivotTo(PrimaryPart)
    clone.Parent = Workspace

    local v9 = clone:WaitForChild("1", 5)

    if not v9 then
        clone:Destroy()

        return nil
    end

    local Children = v9:GetChildren()

    local function v10(p21) -- line: 160
        -- upvalues: v3 (copy)
        if p21:IsA("ParticleEmitter") then
            p21.Size = v3
            p21:Emit(1)
        end
    end

    for v11, v12 in Children do
        local _ = v11 - 1

        if v12:IsA("ParticleEmitter") then
            v12.Size = v3
            v12:Emit(1)
        end
    end

    task.delay(0.65, function() -- line: 169
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
    AnimationUtil:playAnimation(p19, GameAnimationUtil:getAssetId(AnimationType.CACTUS_CAST))
end

function self.createAimLine(p22) -- line: 175
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ProjectileMeta (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p22.aimLineOrigin = make("Part", {
        Transparency = 1,
        CanCollide = false,
        Anchored = false,
        Parent = Workspace
    })

    local clone = ReplicatedStorage.Assets.Effects.SorcererHitIndicator:Clone()

    clone.Parent = Workspace
    p22.aimLineEnd = clone
    p22.aimLineOrigin:PivotTo(Players.LocalPlayer.Character:GetPivot())

    local v13 = make("WeldConstraint", {
        Part0 = p22.aimLineOrigin,
        Part1 = Players.LocalPlayer.Character.PrimaryPart,
        Parent = Players.LocalPlayer.Character
    })

    p22.chargeMaid:GiveTask(v13)
    GameQueryUtil:setQueryIgnored(p22.aimLineOrigin, true)
    GameQueryUtil:setQueryIgnored(p22.aimLineEnd, true)

    local v14 = make("Attachment", {
        Parent = p22.aimLineOrigin
    })
    local v15 = make("Attachment", {
        Parent = p22.aimLineEnd
    })
    local v16 = if DeviceUtil.isMobileControls() then 3 else 1
    local v17 = make("Beam", {
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = v14,
        Attachment1 = v15,
        Color = ColorSequence.new(Color3.fromRGB(0, 82, 5)),
        Transparency = NumberSequence.new(0),
        Width0 = v16 * 0.08,
        Width1 = v16 * 0.08,
        Parent = Workspace
    })

    CollectionService:AddTag(v17, "projectile-preview-beam")
    p22.chargeMaid:GiveTask(v17)

    local n1 = 0
    local connection = RunService.Heartbeat:Connect(function() -- line: 224
        -- upvalues: p22 (copy), clone (copy), v16 (copy), v17 (copy), n1 (ref), CollectionService (copy), Players (copy), Workspace (copy), ProjectileMeta (copy)
        local cactus = ProjectileMeta.cactus
        local launchVelocity = cactus.launchVelocity

        if launchVelocity == nil then
            launchVelocity = 120
        end

        local lifetimeSec = cactus.lifetimeSec

        if lifetimeSec == nil then
            lifetimeSec = 2.8
        end

        n1 = launchVelocity * lifetimeSec

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            return nil
        end

        local aimLineOrigin = p22.aimLineOrigin

        if aimLineOrigin ~= nil then
            aimLineOrigin = aimLineOrigin.Position
        end

        if not aimLineOrigin or not p22.aimLineEnd then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        local v18 = p22:getProjectileDirection()
        local v19 = RaycastParams.new()
        local t10 = {}
        local v20 = #t10
        local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

        table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v20 + 1, t10)
        v19.FilterDescendantsInstances = t10
        v19.FilterType = Enum.RaycastFilterType.Exclude

        local v21 = Workspace:Raycast(Character + v18 * 5, v18 * n1, v19)

        if v21 then
            local aimLineEnd = p22.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v21.Position))
            end

            v17.Color = ColorSequence.new(Color3.fromRGB(255, 36, 247))
            v17.Width0 = v16 * 0.1
            v17.Width1 = v16 * 0.1
            v17.Transparency = NumberSequence.new(0)
            p22.aimLineEnd.Color = Color3.new(1, 0.03, 0.9)
            p22.aimLineEnd.Transparency = 0
            clone.Attachment.ParticleEmitter.Enabled = true
        else
            local v22 = p22.aimLineOrigin.Position + v18 * n1
            local aimLineEnd = p22.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v22))
            end

            v17.Color = ColorSequence.new(Color3.fromRGB(255, 242, 255))
            v17.Transparency = NumberSequence.new(0.3)
            v17.Width0 = v16 * 0.08
            v17.Width1 = v16 * 0.08
            p22.aimLineEnd.Color = Color3.new(1, 0.95, 1)
            p22.aimLineEnd.Transparency = 0.8
            clone.Attachment.ParticleEmitter.Enabled = false
        end
    end)

    p22.chargeMaid:GiveTask(connection)
end

function self.getProjectileDirection(_) -- line: 307
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

function self.getDrainAttachment(_, p25, p26) -- line: 315
    local UpperTorso = p25:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    if if UpperTorso == nil then UpperTorso else UpperTorso:IsA("Attachment") then
        return UpperTorso
    end

    local v24 = p25:FindFirstChild("HumanoidRootPart") or p25.PrimaryPart

    if not (if v24 == nil then v24 else v24:IsA("BasePart")) then
        return nil
    end

    local RootRigAttachment = v24:FindFirstChild("RootRigAttachment")

    if if RootRigAttachment == nil then RootRigAttachment else RootRigAttachment:IsA("Attachment") then
        return RootRigAttachment
    end

    local Attachment = Instance.new("Attachment", v24)

    p26.Destroying:Connect(function() -- line: 345
        -- upvalues: Attachment (copy)
        return Attachment:Destroy()
    end)

    return Attachment
end

function self.createLink(p27, p28, p29, _, p31) -- line: 350
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), CactusBalance (copy), QueueType (copy), GameSound (copy)
    local v25 = p27:spikeEffect(p28, p29:getInstance())
    local Character = p28.Character
    local v26 = p29:getInstance()
    local v27 = ColorSequence.new(Color3.fromRGB(0, 69, 10))

    if p28.Team ~= Players.LocalPlayer.Team then
        v27 = ColorSequence.new(Color3.fromRGB(250, 0, 0))
    end

    if not (Character and v26) then
        return nil
    end

    if p27.loopAudioPlayerMap[p28] == nil then
        local v28 = p27:getKitSkinData(p28.Character)

        if v28 ~= nil then
            v28 = v28.cactusLoopSound
        end

        if v28 == nil then
            v28 = GameSound.CACTUS_LOOP
        end

        local v29 = AudioManager:createAudioPlayer(v28, {
            rollOffMinDistance = 20,
            rollOffMaxDistance = 40,
            volume = 1,
            play = true,
            looping = true,
            category = AudioCategory.EFFECTS,
            parent = Character.PrimaryPart
        })

        p27.loopAudioPlayerMap[p28] = v29
    end

    local UpperTorso = Character:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyBackAttachment")
    end

    local v30 = make("Model", {
        Parent = Workspace
    })

    if v25 then
        v25.Parent = v30
    end

    local v31 = KnitClient.Controllers.MatchController:getQueueType() == QueueType.SURVIVAL
    local v32

    if v31 then
        v32 = p27:getDrainAttachment(v26, v30)
    else
        v32 = v26:WaitForChild("UpperTorso", 1)

        if v32 ~= nil then
            v32 = v32:WaitForChild("BodyFrontAttachment", 1)
        end
    end

    local t12 = {}

    if UpperTorso and v32 then
        local clone = ReplicatedStorage.Assets.Effects.CactusLine:Clone()

        clone.Parent = v30

        local Children = clone:GetChildren()
        local v33 = v32
        local UpperTorso2 = UpperTorso

        for v34, v35 in Children do
            local _ = v34 - 1

            if v35:IsA("Beam") then
                table.insert(t12, v35)
                v35.Attachment0 = v32
                v35.Attachment1 = UpperTorso
                v35.Color = v27
            end
        end

        local v36 = (UpperTorso.WorldPosition - v32.WorldPosition).Magnitude / 5 * 0.1 + 0.1

        task.delay(v36, function() -- line: 431
            -- upvalues: t12 (copy)
            local function v37(p32) -- line: 432
                p32.Enabled = true
            end

            for v38, v39 in t12 do
                local _ = v38 - 1

                v39.Enabled = true
            end
        end)

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 440
            -- upvalues: p27 (copy), p31 (copy), v30 (copy), t12 (copy), v33 (copy), UpperTorso2 (copy), connection (ref), Workspace (copy), CactusBalance (copy)
            if p27.linkMap[p31] == nil or v30.Parent ~= Workspace or not (UpperTorso2 and v33) then
                connection:Disconnect()

                return nil
            end

            local Magnitude = (UpperTorso2.WorldPosition - v33.WorldPosition).Magnitude

            if CactusBalance.LINK_DISTANCE < Magnitude then
                local function v40(p34) -- line: 459
                    p34.Width0 = 0
                    p34.Width1 = 0
                end

                for v41, v42 in t12 do
                    local _ = v41 - 1

                    v42.Width0 = 0
                    v42.Width1 = 0
                end
            else
                local v44 = math.min(5, (1.05 - Magnitude / CactusBalance.LINK_DISTANCE) * 10)

                for v45, v46 in t12 do
                    local _ = v45 - 1

                    v46.Width0 = v44
                    v46.Width1 = v44
                end
            end
        end)
    end

    if not v31 and (not UpperTorso or not v32) then
        return
    end

    p27.linkMap[p31] = v30

    local linkCount = p27.linkCount
    local v47 = p27.linkCount[p28]

    if v47 == nil then
        v47 = 0
    end

    linkCount[p28] = v47 + 1
end

function self.removeLink(p35, p36, p37) -- line: 493
    -- upvalues: KnitClient (copy), QueueType (copy)
    local v48 = p35.linkMap[p36]

    if not v48 and KnitClient.Controllers.MatchController:getQueueType() == QueueType.SURVIVAL then
        return nil
    end

    if v48 ~= nil then
        v48:Destroy()
    end

    p35.linkMap[p36] = nil

    local v49 = p35.linkCount[p37]

    if v49 == nil then
        v49 = 1
    end

    local v50 = v49 - 1

    p35.linkCount[p37] = v50

    if v50 <= 0 and p35.loopAudioPlayerMap[p37] ~= nil then
        local v51 = p35.loopAudioPlayerMap[p37]

        if v51 ~= nil then
            v51:Destroy()
        end

        p35.loopAudioPlayerMap[p37] = nil
    end
end

function self.createSiphonEffect(p38, p39, p40, p41) -- line: 536
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), v2 (copy), t1 (copy), t2 (copy)
    local clone = ReplicatedStorage.Assets.Effects.CactusSiphon:Clone()

    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v52(p42) -- line: 540
        -- upvalues: v2 (copy)
        if p42:IsA("Beam") then
            p42:SetTextureOffset(v2.offset)
            p42.TextureSpeed = 1.1
        end
    end

    for v53, v54 in Descendants do
        local _ = v53 - 1

        if v54:IsA("Beam") then
            v54:SetTextureOffset(v2.offset)
            v54.TextureSpeed = 1.1
        end
    end

    local v55 = Maid.new()
    local Character = p39.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v56 = (table.find(t1, p41) or 0) - 1
    local Children = clone.destination:GetChildren()
    local n2 = 0
    local v57 = false

    while true do
        if v57 then
            n2 += 1
        else
            v57 = true
        end

        if not (n2 <= v56) then
            break
        end

        if Children[n2 + 1]:IsA("Beam") then
            Children[n2 + 1].CurveSize0 = math.random(-20, 20)
            Children[n2 + 1].CurveSize1 = math.random(-10, 10)
            Children[n2 + 1].Enabled = true
        end
    end

    if Character and v56 >= 0 then
        local v58 = p38:getKitSkinData(p39.Character)

        if v58 ~= nil then
            v58 = v58.orderedCactusAbsorbSounds
        end

        if v58 == nil then
            v58 = t2
        end

        AudioManager:playAudio(v58[v56 + 1], {
            rollOffMaxDistance = 220,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end

    v55:GiveTask(clone)
    v55:GiveTask(RunService.Heartbeat:Connect(function() -- line: 597
        -- upvalues: p39 (copy), p40 (copy), clone (copy), v55 (copy)
        local Character = p40.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v59 = not Character

        if not v59 then
            local Character = p39.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            v59 = not Character
        end

        if v59 then
            v55:DoCleaning()

            return nil
        end

        clone.Position = p39.Character.PrimaryPart.Position

        for _, child in clone:GetChildren() do
            if child:IsA("Attachment") then
                local Character = p40.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart.Position
                end

                child.WorldPosition = if child.Name == "destination" then p39.Character.PrimaryPart.Position else Character
            end
        end
    end))
    task.delay(0.7, function() -- line: 630
        -- upvalues: v55 (copy)
        v55:DoCleaning()
    end)
end

function self.spikeEffect(p43, p44, p45) -- line: 634
    -- upvalues: KnitClient (copy), InQuad (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), QueueType (copy)
    local PrimaryPart = p45.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local PrimaryPart2 = PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v60 = p43:getKitSkinData(p44.Character)

    if v60 ~= nil then
        v60 = v60.spikeMesh

        if v60 ~= nil then
            v60 = v60:Clone()
        end
    end

    if v60 == nil then
        v60 = ReplicatedStorage.Assets.Effects.CactusSpike:Clone()
    end

    v60:SetAttribute("FirstPersonVisible", false)
    CollectionService:AddTag(v60, "FirstPersonHidden")
    v60.Parent = Workspace

    local Character = p44.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local Unit = (PrimaryPart - Character).Unit

    v60:PivotTo(CFrame.new(Character, PrimaryPart))

    local v61 = (PrimaryPart - Character).Magnitude / 80

    default(v61, InQuad, function(p46) -- line: 675
        -- upvalues: v60 (ref)
        v60:PivotTo(p46)
    end, v60.CFrame, CFrame.new(PrimaryPart, PrimaryPart + Unit))

    local clone = v60:Clone()

    task.delay(v61, function() -- line: 679
        -- upvalues: p45 (copy), PrimaryPart2 (ref), v60 (ref), Unit (copy), clone (copy), KnitClient (copy), make (copy), QueueType (copy)
        local PrimaryPart = p45.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        PrimaryPart2 = PrimaryPart

        if not (KnitClient.Controllers.MatchController:getQueueType() ~= QueueType.SURVIVAL or PrimaryPart2 and clone.Parent) then
            v60:Destroy()

            return nil
        end

        if not PrimaryPart2 then
            return nil
        end

        clone.Anchored = false

        local PrimaryPart3 = PrimaryPart2
        local v62 = Unit * 2
        local v65 = Vector3.new(math.random(), math.random(), math.random())

        clone:PivotTo(CFrame.new(PrimaryPart3 - v62 + v65, PrimaryPart2 + Unit))
        v60:Destroy()
        make("WeldConstraint", {
            Part0 = clone,
            Part1 = p45.PrimaryPart,
            Parent = clone
        })
    end)

    return clone
end

function self.cactusEffect(p47, p48) -- line: 708
    -- upvalues: Linear (copy), OutQuad (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy)
    local v66 = p47:getKitSkinData(p48)

    if v66 ~= nil then
        v66 = v66.ballMesh

        if v66 ~= nil then
            v66 = v66:Clone()
        end
    end

    if v66 == nil then
        v66 = ReplicatedStorage.Assets.Effects.CactusBall:Clone()
    end

    v66:SetAttribute("FirstPersonVisible", false)
    v66:SetAttribute("InitialTransparency", 0.55)
    CollectionService:AddTag(v66, "FirstPersonHidden")
    v66.Transparency = 0.55

    local PrimaryPart = p48.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local PrimaryPart2 = PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v67 = make("Model", {})

    v66.Parent = v67
    v67.PrimaryPart = v66
    v67:PivotTo(CFrame.new(PrimaryPart))
    v67.Parent = Workspace

    local connection

    connection = RunService.Heartbeat:Connect(function(_) -- line: 740
        -- upvalues: p48 (copy), PrimaryPart2 (ref), v67 (copy), connection (ref)
        local PrimaryPart = p48.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        PrimaryPart2 = PrimaryPart

        if not PrimaryPart2 then
            connection:Disconnect()

            return nil
        end

        v67:PivotTo(CFrame.new(PrimaryPart2))
    end)

    if v66.Transparency ~= 1 then
        v66.Transparency = 0.55
    end

    v66.Size *= 2.5

    local v68 = v66.Size * 1.3
    local v69 = v66.Size * 0.8

    task.delay(0.4, function() -- line: 758
        -- upvalues: v67 (copy), connection (ref)
        connection:Disconnect()
        v67:Destroy()
    end)
    default(0.2, OutQuad, function(p50) -- line: 762
        -- upvalues: v66 (ref)
        v66.Size = p50
    end, v66.Size, v69)
    task.delay(0.2, function() -- line: 765
        -- upvalues: v66 (ref), v68 (copy), Linear (copy), default (copy)
        default(0.3, Linear, function(p51) -- line: 766
            -- upvalues: v66 (ref)
            v66.Size = p51
        end, v66.Size, v68)
    end)
end

function self.getKitSkinData(_, p53) -- line: 771
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p53 then
        return nil
    end

    local v71 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p53)]

    if v71.cactus then
        return v71.cactus
    end
end

KnitClient.CreateController(self.new())

return nil
