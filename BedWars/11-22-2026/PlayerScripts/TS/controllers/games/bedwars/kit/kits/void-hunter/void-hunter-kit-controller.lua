-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local VoidHunterKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-hunter", "void-hunter-kit-balance").VoidHunterKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local VoidHunterMarkDurationUI = RuntimeLib.import(script, script.Parent, "ui", "void-hunter-mark-duration-ui").VoidHunterMarkDurationUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "VoidHunterKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: Maid (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.VOID_HUNTER, {
        sounds = {
            GameSound.VOID_HUNTER_PROJECTILE_FIRE_1,
            GameSound.VOID_HUNTER_PROJECTILE_FIRE_2,
            GameSound.VOID_HUNTER_PROJECTILE_FIRE_3,
            GameSound.VOID_HUNTER_PROJECTILE_HIT_1,
            GameSound.VOID_HUNTER_PROJECTILE_HIT_2,
            GameSound.VOID_HUNTER_PROJECTILE_HIT_3,
            GameSound.VOID_HUNTER_CHASING_LOOP,
            GameSound.VOID_HUNTER_DETONATE_1,
            GameSound.VOID_HUNTER_DETONATE_2
        },
        imageIds = {
            BedwarsImageId.VOID_HUNTER_DETONATE_ABILITY_ICON,
            BedwarsImageId.VOID_HUNTER_PROJECTILE_ABILITY_ICON,
            BedwarsImageId.VOID_HUNTER_MARKED_STATUS_EFFECT_ICON,
            BedwarsImageId.VOID_HUNTER_CHASING_STATUS_EFFECT_ICON
        },
        animations = {}
    })
    p1.Name = "VoidHunterKitController"
    p1.beamTransparencyNumberSequence_transparent = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.8),
        NumberSequenceKeypoint.new(1, 1)
    })
    p1.beamTransparencyNumberSequence_opaque = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    p1.speedMaid = Maid.new()
    p1.entityMarkEffectsMaidMap = {}
    p1.aimMaid = Maid.new()
    p1.initialized = false
    p1.hasValidAim = false
    p1.kitMaid = Maid.new()
    p1.markDurationUIMaid = Maid.new()
    p1.chasingMaid = Maid.new()
    p1.defaultProjectileFireSounds = {
        GameSound.VOID_HUNTER_PROJECTILE_FIRE_1,
        GameSound.VOID_HUNTER_PROJECTILE_FIRE_2,
        GameSound.VOID_HUNTER_PROJECTILE_FIRE_3
    }
    p1.defaultProjectileHitSounds = {
        GameSound.VOID_HUNTER_PROJECTILE_HIT_1,
        GameSound.VOID_HUNTER_PROJECTILE_HIT_2,
        GameSound.VOID_HUNTER_PROJECTILE_HIT_3
    }
    p1.defaultDetonateSounds = {
        GameSound.VOID_HUNTER_DETONATE_1,
        GameSound.VOID_HUNTER_DETONATE_2
    }
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 73
end

function self.onKitLocalDeactivated(_) -- line: 75
end

function self.onKitReplicationActivated(p6, _) -- line: 77
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), VoidHunterKitBalance (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    ClientSyncEvents.StatusEffectAdded:connect(function(p8) -- line: 79
        -- upvalues: p6 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), BedwarsKitSkinMeta (copy), VoidHunterKitBalance (copy), GameSound (copy), StatusEffectType (copy)
        if p8.statusEffect ~= StatusEffectType.VOID_HUNTER_BOOSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        p6.speedMaid:DoCleaning()

        local v3 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = VoidHunterKitBalance.SPEED_BOOST_MULTIPLIER
        })

        p6.speedMaid:GiveTask(v3)
        p6.chasingMaid:DoCleaning()

        local VOID_HUNTER_CHASING_LOOP = GameSound.VOID_HUNTER_CHASING_LOOP
        local Character = PlayerFromCharacter.Character

        if Character then
            local v5 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)]

            if v5.skoll then
                VOID_HUNTER_CHASING_LOOP = v5.skoll.chasingLoopSound
            end
        end

        local v6 = AudioManager:playAudio(VOID_HUNTER_CHASING_LOOP, {
            looped = true,
            category = AudioCategory.EFFECTS
        })

        p6.chasingMaid:GiveTask(v6)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p9) -- line: 113
        -- upvalues: p6 (copy), Players (copy), StatusEffectType (copy)
        if p9.statusEffect ~= StatusEffectType.VOID_HUNTER_BOOSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p9.entityInstance)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        p6.speedMaid:DoCleaning()
        p6.chasingMaid:DoCleaning()
    end)
    default.Client:Get("VoidHunter_TargetMarked"):Connect(function(p10) -- line: 128
        -- upvalues: p6 (copy), Flamework (copy), Players (copy), AbilityId (copy), EntityUtil (copy)
        local v7 = EntityUtil:getPlayerFromEntityInstance(p10.targetEntityInstance)

        if (p10.userPlayer == Players.LocalPlayer or v7 == Players.LocalPlayer) and p10.targetEntityInstance then
            p6:markTarget(p10.userPlayer, p10.targetEntityInstance, p10.serverStartTime, p10.serverEndTime)
        end

        if p10.userPlayer == Players.LocalPlayer then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VOID_HUNTER_DETONATE, nil)
        end
    end)
    default.Client:Get("VoidHunter_TargetMarkRemoved"):Connect(function(p11) -- line: 141
        -- upvalues: p6 (copy), Flamework (copy), Players (copy), AbilityId (copy), EntityUtil (copy)
        local v8 = EntityUtil:getPlayerFromEntityInstance(p11.targetEntityInstance)

        if (p11.userPlayer == Players.LocalPlayer or v8 == Players.LocalPlayer) and p11.targetEntityInstance then
            p6:removeMark(p11.userPlayer, p11.targetEntityInstance)
        end

        if p11.userPlayer == Players.LocalPlayer then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.VOID_HUNTER_DETONATE)
        end
    end)
    default.Client:Get("VoidHunter_TargetDetonated"):Connect(function(p12) -- line: 154
        -- upvalues: p6 (copy)
        p6:detonateMark(p12.userPlayer, p12.targetEntityInstance)
    end)
    default.Client:Get("VoidHunter_MarkAbilityUsed"):Connect(function(p13) -- line: 158
        -- upvalues: p6 (copy)
        p6:useMarkAbility(p13.userPlayer, p13.originPosition, p13.direction, p13.startTime, p13.uuid, p13.targetEntityInstance)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 162
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 164
end

function self.onAbilityUsed(_, p19, p20) -- line: 166
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), AbilityId (copy), EntityUtil (copy), default (copy)
    local v9 = EntityUtil:getPlayerFromEntityInstance(p20.userCharacter)

    if not v9 or v9 ~= Players.LocalPlayer then
        return nil
    end

    if p20.ability ~= AbilityId.VOID_HUNTER_MARK then
        return
    end

    local PrimaryPartPosition = p19.PrimaryPart.Position
    local LookVector, v10

    if PrimaryPartPosition then
        LookVector = Workspace.CurrentCamera.CFrame.LookVector

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
            LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.35, LookVector.Z)
        end

        v10 = false
    else
        v10 = true
    end

    if v10 or not LookVector then
        return nil
    end

    default.Client:Get("VoidHunter_MarkAbilityRequest"):SendToServer({
        originPosition = PrimaryPartPosition,
        direction = LookVector
    })
end

function self.useMarkAbility(p21, p22, p23, p24, p25, p26, p27) -- line: 192
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), VoidHunterKitBalance (copy), default (copy)
    local v12 = Maid.new()
    local VoidHunter_WolfProjectile = ReplicatedStorage.Assets.Misc.VoidHunter_WolfProjectile
    local defaultProjectileFireSounds = p21.defaultProjectileFireSounds
    local Character = p22.Character

    if Character then
        local v14 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)]

        if v14.skoll then
            VoidHunter_WolfProjectile = v14.skoll.wolfModel
            defaultProjectileFireSounds = v14.skoll.projectileFireSounds
        end
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(defaultProjectileFireSounds)), {
        position = p23,
        category = AudioCategory.GAMEPLAY
    })

    local clone = VoidHunter_WolfProjectile:Clone()

    clone:PivotTo(CFrame.new(p23, p23 + p24))
    clone.Parent = Workspace
    v12:GiveTask(function() -- line: 218
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    AnimationUtil:playAnimation(clone.Pivot.WolfRig.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.VOID_HUNTER_WOLF_IDLE), {
        looped = true
    })

    local connection = default.Client:Get("VoidHunter_ProjectileTargetFound"):Connect(function(p28) -- line: 234
        -- upvalues: p26 (copy), p27 (ref)
        if p28.uuid ~= p26 then
            return nil
        end

        p27 = p28.targetEntityInstance
    end)

    v12:GiveTask(function() -- line: 240
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)

    local connection2 = RunService.Heartbeat:Connect(function(p29) -- line: 245
        -- upvalues: p25 (copy), p27 (ref), v12 (copy), clone (copy), Workspace (copy), VoidHunterKitBalance (copy)
        if Workspace:GetServerTimeNow() - p25 > VoidHunterKitBalance.MARK_PROJECTILE_DURATION then
            v12:DoCleaning()

            return nil
        end

        local _ = clone:GetPivot().Position
        local Unit = clone:GetPivot().LookVector.Unit
        local v15 = p27

        if v15 ~= nil then
            v15 = v15.PrimaryPart
        end

        if v15 then
            local Unit2 = (v15.Position - clone:GetPivot().Position).Unit
            local v18 = math.deg((math.acos((Unit:Dot(Unit2)))))
            local v20 = math.min(v18, VoidHunterKitBalance.MARK_PROJECTILE_ANGLE_LIMIT_DEGREES_PER_SECOND * p29)

            if Unit ~= Unit2 and v18 > 1 then
                Unit = Unit:Lerp(Unit2, v20 / v18).Unit
            end
        end

        local v21 = VoidHunterKitBalance.MARK_PROJECTILE_SPEED * p29
        local v22 = clone:GetPivot().Position + Unit * v21
        local v23 = v22 + Unit * v21

        clone:PivotTo(CFrame.new(v22, v23))
    end)

    v12:GiveTask(function() -- line: 292
        -- upvalues: connection2 (copy)
        connection2:Disconnect()
    end)

    local connection3 = default.Client:Get("VoidHunter_ProjectileHit"):Connect(function(p30) -- line: 296
        -- upvalues: p26 (copy), v12 (copy), clone (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy)
        if p30.uuid ~= p26 then
            return nil
        end

        local Position = clone:GetPivot().Position
        local hitEntityInstance = p30.hitEntityInstance

        if hitEntityInstance ~= nil then
            hitEntityInstance = hitEntityInstance.PrimaryPart
        end

        if hitEntityInstance then
            Position = p30.hitEntityInstance.PrimaryPart.Position
        end

        local v25 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p30.hitEntityInstance)]
        local hitEffectColor = if v25.skoll then v25.skoll.hitEffectColor else nil
        local clone2 = ReplicatedStorage.Assets.Effects.VoidHunterProjectileHitParticles:Clone()

        if hitEffectColor then
            clone2.Color = hitEffectColor
        end

        clone2:PivotTo(CFrame.new(Position))
        clone2.Parent = Workspace
        clone2.ParticleEmitter:Emit(60)
        task.delay(5, function() -- line: 323
            -- upvalues: clone2 (copy)
            clone2:Destroy()
        end)
        v12:DoCleaning()
    end)

    v12:GiveTask(function() -- line: 368
        -- upvalues: connection3 (copy)
        connection3:Disconnect()
    end)
end

function self.markTarget(p31, p32, p33, p34, p35) -- line: 372
    -- upvalues: Flamework (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), WeldUtil (copy), VoidHunterMarkDurationUI (copy)
    local v26 = EntityUtil:getPlayerFromEntityInstance(p33)
    local PrimaryPart = p33.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local defaultProjectileHitSounds = p31.defaultProjectileHitSounds
    local Character = p32.Character
    local markEffectColor

    if Character then
        local v28 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)]

        if v28.skoll then
            defaultProjectileHitSounds = v28.skoll.projectileHitSounds
            markEffectColor = v28.skoll.markEffectColor
        end
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(defaultProjectileHitSounds)), {
        position = PrimaryPart.Position,
        category = AudioCategory.GAMEPLAY
    })

    local v29 = p31.entityMarkEffectsMaidMap[p33]

    if not v29 then
        v29 = Maid.new()
        p31.entityMarkEffectsMaidMap[p33] = v29
    end

    local v30 = PrimaryPart:FindFirstChild("VoidHunter_MarkTrailAttachment1") or make("Attachment", {
        Name = "VoidHunter_MarkTrailAttachment1",
        Position = Vector3.new(0, -0.5, 0),
        Parent = PrimaryPart
    })
    local v31 = PrimaryPart:FindFirstChild("VoidHunter_MarkTrailAttachment2") or make("Attachment", {
        Name = "VoidHunter_MarkTrailAttachment2",
        Position = Vector3.new(0, 0.5, 0),
        Parent = PrimaryPart
    })
    local VoidHunter_MarkTrail = PrimaryPart:FindFirstChild("VoidHunter_MarkTrail")
    local VoidHunter_MarkTrail2 = VoidHunter_MarkTrail

    if not VoidHunter_MarkTrail then
        VoidHunter_MarkTrail = if v26 == Players.LocalPlayer then make("Trail", {
            Name = "VoidHunter_MarkTrail",
            Lifetime = 999999999999,
            Attachment0 = v30,
            Attachment1 = v31,
            Parent = PrimaryPart,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(79, 74, 77)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(156, 140, 148))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.6),
                NumberSequenceKeypoint.new(1, 0.6)
            })
        }) else make("Trail", {
            Name = "VoidHunter_MarkTrail",
            Lifetime = 999999999999,
            Attachment0 = v30,
            Attachment1 = v31,
            Parent = PrimaryPart,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(84, 10, 43)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 77, 115))
            })
        })
        VoidHunter_MarkTrail2 = VoidHunter_MarkTrail
    end

    VoidHunter_MarkTrail.Enabled = true
    v29:GiveTask(function() -- line: 451
        -- upvalues: VoidHunter_MarkTrail2 (ref)
        if VoidHunter_MarkTrail2 and VoidHunter_MarkTrail2.Parent ~= nil then
            VoidHunter_MarkTrail2:Destroy()
        end
    end)

    local VoidHunterMarkParticles = PrimaryPart:FindFirstChild("VoidHunterMarkParticles")

    if not VoidHunterMarkParticles then
        VoidHunterMarkParticles = ReplicatedStorage.Assets.Misc.VoidHunterMarkParticles:Clone()
        VoidHunterMarkParticles.Anchored = false
        VoidHunterMarkParticles:PivotTo(CFrame.new(PrimaryPart.Position))
        VoidHunterMarkParticles.Parent = PrimaryPart
        WeldUtil:weldParts(VoidHunterMarkParticles, PrimaryPart)
    end

    local ParticleEmitter = VoidHunterMarkParticles:FindFirstChild("ParticleEmitter")

    if ParticleEmitter then
        if markEffectColor then
            ParticleEmitter.Color = ColorSequence.new(markEffectColor)
        end

        local v32 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0

        if v26 ~= Players.LocalPlayer or not v32 then
            ParticleEmitter.Enabled = true
        else
            ParticleEmitter.Enabled = false
        end
    end

    v29:GiveTask(function() -- line: 477
        -- upvalues: ParticleEmitter (copy)
        if ParticleEmitter then
            ParticleEmitter.Enabled = false
        end
    end)

    if p32 == Players.LocalPlayer then
        local v33 = make("Highlight", {
            Name = "VoidHunterHighlight",
            FillTransparency = 0.5,
            OutlineTransparency = 1,
            Parent = p33,
            FillColor = Color3.fromRGB(207, 0, 38),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })

        v29:GiveTask(function() -- line: 492
            -- upvalues: v33 (copy)
            return v33:Destroy()
        end)
    end

    if p32 ~= Players.LocalPlayer then
        return
    end

    p31.markDurationUIMaid:DoCleaning()

    local v34 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(VoidHunterMarkDurationUI, {
        HideOnComplete = true,
        Size = UDim2.fromScale(0.3, 0.03),
        StartTime = p34,
        EndTime = p35,
        ProgressBarConfig = {
            Flip = true,
            GradientRotation = 0,
            BarGradient = ColorSequence.new(Color3.fromRGB(184, 46, 82), Color3.fromRGB(140, 36, 36))
        }
    }))

    p31.markDurationUIMaid:GiveTask(v34)
end

function self.removeMark(p36, p37, p38) -- line: 515
    -- upvalues: Players (copy)
    if p37 == Players.LocalPlayer then
        p36.speedMaid:DoCleaning()
        p36.chasingMaid:DoCleaning()
    end

    local v35 = p36.entityMarkEffectsMaidMap[p38]

    if not v35 then
        return nil
    end

    v35:DoCleaning()

    if p37 == Players.LocalPlayer then
        p36.markDurationUIMaid:DoCleaning()
    end
end

function self.detonateMark(p39, p40, p41) -- line: 533
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy)
    local PrimaryPart = p41.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local defaultDetonateSounds = p39.defaultDetonateSounds
    local Character = p40.Character
    local detonateEffectColor

    if Character then
        local v37 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)]

        if v37.skoll then
            defaultDetonateSounds = v37.skoll.detonateSounds
            detonateEffectColor = v37.skoll.detonateEffectColor
        end
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(defaultDetonateSounds)), {
        position = PrimaryPart.Position,
        category = AudioCategory.EFFECTS
    })

    local clone = ReplicatedStorage.Assets.Effects.VoidHunterDetonateParticles:Clone()

    if detonateEffectColor then
        clone.Color = detonateEffectColor
    end

    clone:PivotTo(CFrame.new(PrimaryPart.Position))
    clone.Parent = Workspace
    clone.ParticleEmitter:Emit(120)
    task.delay(5, function() -- line: 562
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.setTransparencyOfWolfProjectile(p42, p43, p44) -- line: 566
    if p43 ~= nil then
        local Pivot = p43:FindFirstChild("Pivot")

        if Pivot ~= nil then
            for v38, child in (Pivot:GetChildren()) do
                local _ = v38 - 1

                if child:IsA("MeshPart") then
                    child.Transparency = p44 and 0.6 or 0
                end
            end
        end
    end

    if p43 ~= nil then
        local Pivot = p43:FindFirstChild("Pivot")

        if Pivot ~= nil then
            local Head2 = Pivot:FindFirstChild("Head2")

            if Head2 ~= nil then
                for v39, child in (Head2:GetChildren()) do
                    local _ = v39 - 1

                    if child:IsA("Beam") then
                        if p44 then
                            child.Transparency = p42.beamTransparencyNumberSequence_transparent
                        else
                            child.Transparency = p42.beamTransparencyNumberSequence_opaque
                        end
                    end
                end
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
