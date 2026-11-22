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
    __tostring = function() -- __tostring | line: 49
        return "CactusController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 59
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

function self.KnitStart(p2) -- line: 77
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 80
    -- upvalues: Flamework (copy), SyncEventPriority (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), CactusBalance (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CACTUS_FIRE, AbilityMeta[AbilityId.CACTUS_FIRE].triggerConfig):andThen(function(p5) -- line: 82
        -- upvalues: p3 (copy)
        p3.buttonMaid:GiveTask(p5)
        p3.abilityRef = p5
    end)
    p3.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.CACTUS_FIRE)
    p4:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p6) -- line: 88
        -- upvalues: CactusBalance (copy)
        p6.attackSpeed += CactusBalance.ATTACK_SPEED_MODIFY
        p6.config = {
            respectAttackSpeedOverride = true
        }
    end))
    p4:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p7) -- line: 94
        p7.config = {
            respectAttackSpeedOverride = true
        }
    end))
end

function self.onKitLocalDeactivated(_) -- line: 100
end

function self.onKitReplicationActivated(p9, p10) -- line: 102
    -- upvalues: EntityUtil (copy), default2 (copy)
    p10:GiveTask(default2.Client:Get("CactusLinkStart"):Connect(function(p11) -- line: 103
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
    p10:GiveTask(default2.Client:Get("CactusLinkBreak"):Connect(function(p12) -- line: 113
        -- upvalues: p9 (copy)
        p9:removeLink(p12.id, p12.user)
    end))
    p10:GiveTask(default2.Client:Get("CactusGainMaxHealth"):Connect(function(p13) -- line: 116
        -- upvalues: p9 (copy)
        p9:createSiphonEffect(p13.user, p13.victim, p13.effectSize)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 120
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 122
end

function self.onAbilityUsed(p18, p19, p20) -- line: 124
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

    local function v10(p21) -- line: 159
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

    task.delay(0.65, function() -- line: 168
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
    AnimationUtil:playAnimation(p19, GameAnimationUtil:getAssetId(AnimationType.CACTUS_CAST))
end

function self.createAimLine(p22) -- line: 174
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
    local connection = RunService.Heartbeat:Connect(function() -- line: 223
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

function self.getProjectileDirection(_) -- line: 306
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

function self.createLink(p24, p25, p26, _, p28) -- line: 314
    -- upvalues: AudioCategory (copy), AudioManager (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), CactusBalance (copy), GameSound (copy)
    local v24 = p24:spikeEffect(p25, p26:getInstance())
    local Character = p25.Character
    local v25 = p26:getInstance()
    local v26 = ColorSequence.new(Color3.fromRGB(0, 69, 10))

    if p25.Team ~= Players.LocalPlayer.Team then
        v26 = ColorSequence.new(Color3.fromRGB(250, 0, 0))
    end

    if not (Character and v25) then
        return nil
    end

    if p24.loopAudioPlayerMap[p25] == nil then
        local v27 = p24:getKitSkinData(p25.Character)

        if v27 ~= nil then
            v27 = v27.cactusLoopSound
        end

        if v27 == nil then
            v27 = GameSound.CACTUS_LOOP
        end

        local v28 = AudioManager:createAudioPlayer(v27, {
            rollOffMinDistance = 20,
            rollOffMaxDistance = 40,
            volume = 1,
            play = true,
            looping = true,
            category = AudioCategory.EFFECTS,
            parent = Character.PrimaryPart
        })

        p24.loopAudioPlayerMap[p25] = v28
    end

    local UpperTorso = Character:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyBackAttachment")
    end

    local v29 = make("Model", {
        Parent = Workspace
    })

    if v24 then
        v24.Parent = v29
    end

    if v25 ~= nil then
        v25 = v25:WaitForChild("UpperTorso", 1)

        if v25 ~= nil then
            v25 = v25:WaitForChild("BodyFrontAttachment", 1)
        end
    end

    local t12 = {}

    if UpperTorso and v25 then
        local clone = ReplicatedStorage.Assets.Effects.CactusLine:Clone()

        clone.Parent = v29

        local Children = clone:GetChildren()

        for v30, v31 in Children do
            local _ = v30 - 1

            if v31:IsA("Beam") then
                table.insert(t12, v31)
                v31.Attachment0 = v25
                v31.Attachment1 = UpperTorso
                v31.Color = v26
            end
        end

        local v32 = (UpperTorso.WorldPosition - v25.WorldPosition).Magnitude / 5 * 0.1 + 0.1

        task.delay(v32, function() -- line: 393
            -- upvalues: t12 (copy)
            local function v33(p29) -- line: 394
                p29.Enabled = true
            end

            for v34, v35 in t12 do
                local _ = v34 - 1

                v35.Enabled = true
            end
        end)

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 402
            -- upvalues: p24 (copy), p28 (copy), v25 (ref), UpperTorso (ref), v29 (copy), t12 (copy), connection (ref), Workspace (copy), CactusBalance (copy)
            if p24.linkMap[p28] == nil or v29.Parent ~= Workspace or not (UpperTorso and v25) then
                connection:Disconnect()

                return nil
            end

            local Magnitude = (UpperTorso.WorldPosition - v25.WorldPosition).Magnitude

            if CactusBalance.LINK_DISTANCE < Magnitude then
                local function v36(p31) -- line: 421
                    p31.Width0 = 0
                    p31.Width1 = 0
                end

                for v37, v38 in t12 do
                    local _ = v37 - 1

                    v38.Width0 = 0
                    v38.Width1 = 0
                end
            else
                local v40 = math.min(5, (1.05 - Magnitude / CactusBalance.LINK_DISTANCE) * 10)

                for v41, v42 in t12 do
                    local _ = v41 - 1

                    v42.Width0 = v40
                    v42.Width1 = v40
                end
            end
        end)
        p24.linkMap[p28] = v29

        local v43 = p24.linkCount[p25]

        if v43 == nil then
            v43 = 0
        end

        p24.linkCount[p25] = v43 + 1
    end
end

function self.removeLink(p32, p33, p34) -- line: 455
    local v44 = p32.linkMap[p33]

    if v44 then
        v44:Destroy()
    end

    p32.linkMap[p33] = nil

    local v45 = p32.linkCount[p34]

    if v45 == nil then
        v45 = 1
    end

    local v46 = v45 - 1

    p32.linkCount[p34] = v46

    if v46 <= 0 and p32.loopAudioPlayerMap[p34] ~= nil then
        local v47 = p32.loopAudioPlayerMap[p34]

        if v47 ~= nil then
            v47:Destroy()
        end

        p32.loopAudioPlayerMap[p34] = nil
    end
end

function self.createSiphonEffect(p35, p36, p37, p38) -- line: 494
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), v2 (copy), t1 (copy), t2 (copy)
    local clone = ReplicatedStorage.Assets.Effects.CactusSiphon:Clone()

    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v48(p39) -- line: 498
        -- upvalues: v2 (copy)
        if p39:IsA("Beam") then
            p39:SetTextureOffset(v2.offset)
            p39.TextureSpeed = 1.1
        end
    end

    for v49, v50 in Descendants do
        local _ = v49 - 1

        if v50:IsA("Beam") then
            v50:SetTextureOffset(v2.offset)
            v50.TextureSpeed = 1.1
        end
    end

    local v51 = Maid.new()
    local Character = p36.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local v52 = (table.find(t1, p38) or 0) - 1
    local Children = clone.destination:GetChildren()
    local n2 = 0
    local v53 = false

    while true do
        if v53 then
            n2 += 1
        else
            v53 = true
        end

        if not (n2 <= v52) then
            break
        end

        if Children[n2 + 1]:IsA("Beam") then
            Children[n2 + 1].CurveSize0 = math.random(-20, 20)
            Children[n2 + 1].CurveSize1 = math.random(-10, 10)
            Children[n2 + 1].Enabled = true
        end
    end

    if Character and v52 >= 0 then
        local v54 = p35:getKitSkinData(p36.Character)

        if v54 ~= nil then
            v54 = v54.orderedCactusAbsorbSounds
        end

        if v54 == nil then
            v54 = t2
        end

        AudioManager:playAudio(v54[v52 + 1], {
            rollOffMaxDistance = 220,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end

    v51:GiveTask(clone)
    v51:GiveTask(RunService.Heartbeat:Connect(function() -- line: 555
        -- upvalues: p36 (copy), p37 (copy), clone (copy), v51 (copy)
        local Character = p37.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v55 = not Character

        if not v55 then
            local Character = p36.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            v55 = not Character
        end

        if v55 then
            v51:DoCleaning()

            return nil
        end

        clone.Position = p36.Character.PrimaryPart.Position

        for _, child in clone:GetChildren() do
            if child:IsA("Attachment") then
                local Character = p37.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart.Position
                end

                child.WorldPosition = if child.Name == "destination" then p36.Character.PrimaryPart.Position else Character
            end
        end
    end))
    task.delay(0.7, function() -- line: 588
        -- upvalues: v51 (copy)
        v51:DoCleaning()
    end)
end

function self.spikeEffect(p40, p41, p42) -- line: 592
    -- upvalues: InQuad (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
    local PrimaryPart = p42.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local PrimaryPart2 = PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v56 = p40:getKitSkinData(p41.Character)

    if v56 ~= nil then
        v56 = v56.spikeMesh

        if v56 ~= nil then
            v56 = v56:Clone()
        end
    end

    if v56 == nil then
        v56 = ReplicatedStorage.Assets.Effects.CactusSpike:Clone()
    end

    v56:SetAttribute("FirstPersonVisible", false)
    CollectionService:AddTag(v56, "FirstPersonHidden")
    v56.Parent = Workspace

    local Character = p41.Character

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

    v56:PivotTo(CFrame.new(Character, PrimaryPart))

    local v57 = (PrimaryPart - Character).Magnitude / 80

    default(v57, InQuad, function(p43) -- line: 633
        -- upvalues: v56 (ref)
        v56:PivotTo(p43)
    end, v56.CFrame, CFrame.new(PrimaryPart, PrimaryPart + Unit))

    local clone = v56:Clone()

    task.delay(v57, function() -- line: 637
        -- upvalues: p42 (copy), PrimaryPart2 (ref), v56 (ref), Unit (copy), clone (copy), make (copy)
        local PrimaryPart = p42.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        PrimaryPart2 = PrimaryPart

        if not PrimaryPart2 then
            return nil
        end

        clone.Anchored = false

        local PrimaryPart3 = PrimaryPart2
        local v58 = Unit * 2
        local v61 = Vector3.new(math.random(), math.random(), math.random())

        clone:PivotTo(CFrame.new(PrimaryPart3 - v58 + v61, PrimaryPart2 + Unit))
        v56:Destroy()
        make("WeldConstraint", {
            Part0 = clone,
            Part1 = p42.PrimaryPart,
            Parent = clone
        })
    end)

    return clone
end

function self.cactusEffect(p44, p45) -- line: 663
    -- upvalues: Linear (copy), OutQuad (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy)
    local v62 = p44:getKitSkinData(p45)

    if v62 ~= nil then
        v62 = v62.ballMesh

        if v62 ~= nil then
            v62 = v62:Clone()
        end
    end

    if v62 == nil then
        v62 = ReplicatedStorage.Assets.Effects.CactusBall:Clone()
    end

    v62:SetAttribute("FirstPersonVisible", false)
    v62:SetAttribute("InitialTransparency", 0.55)
    CollectionService:AddTag(v62, "FirstPersonHidden")
    v62.Transparency = 0.55

    local PrimaryPart = p45.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local PrimaryPart2 = PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v63 = make("Model", {})

    v62.Parent = v63
    v63.PrimaryPart = v62
    v63:PivotTo(CFrame.new(PrimaryPart))
    v63.Parent = Workspace

    local connection

    connection = RunService.Heartbeat:Connect(function(_) -- line: 695
        -- upvalues: p45 (copy), PrimaryPart2 (ref), v63 (copy), connection (ref)
        local PrimaryPart = p45.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        PrimaryPart2 = PrimaryPart

        if not PrimaryPart2 then
            connection:Disconnect()

            return nil
        end

        v63:PivotTo(CFrame.new(PrimaryPart2))
    end)

    if v62.Transparency ~= 1 then
        v62.Transparency = 0.55
    end

    v62.Size *= 2.5

    local v64 = v62.Size * 1.3
    local v65 = v62.Size * 0.8

    task.delay(0.4, function() -- line: 713
        -- upvalues: v63 (copy), connection (ref)
        connection:Disconnect()
        v63:Destroy()
    end)
    default(0.2, OutQuad, function(p47) -- line: 717
        -- upvalues: v62 (ref)
        v62.Size = p47
    end, v62.Size, v65)
    task.delay(0.2, function() -- line: 720
        -- upvalues: v62 (ref), v64 (copy), Linear (copy), default (copy)
        default(0.3, Linear, function(p48) -- line: 721
            -- upvalues: v62 (ref)
            v62.Size = p48
        end, v62.Size, v64)
    end)
end

function self.getKitSkinData(_, p50) -- line: 726
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p50 then
        return nil
    end

    local v67 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p50)]

    if v67.cactus then
        return v67.cactus
    end
end

KnitClient.CreateController(self.new())

return nil
