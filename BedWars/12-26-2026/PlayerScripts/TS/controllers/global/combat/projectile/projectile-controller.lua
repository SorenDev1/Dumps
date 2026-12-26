-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, DeviceUtil, RandomUtil = out.AudioCategory, out.ConstantManager, out.DeviceUtil, out.RandomUtil
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "bezier", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BlockEngineCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-engine-character").BlockEngineCharacter
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local IdUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "id-util").IdUtil
local ProjectileHandler = RuntimeLib.import(script, script.Parent, "projectile-handler").ProjectileHandler
local ProjectilePreviewBeam = RuntimeLib.import(script, script.Parent, "projectile-preview-beam").ProjectilePreviewBeam
local v1 = ConstantManager.registerConstants(script, {
    RelX = 0.8,
    RelY = -0.6,
    RelZ = 0,
    CameraMultiplier = 10,
    BeamGrowthMultiplier = 0.08,
    YTargetOffset = DeviceUtil.isMobileControls() and 0.25 or 0.05
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "ProjectileController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 53
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ProjectileController"
    p1.isTargeting = false
    p1.targetingId = 0
    p1.targetingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 60
    p2:projectileSetup()
end

function self.projectileSetup(p3) -- line: 63
    -- upvalues: make (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), default2 (copy)
    p3.projectileTargetingFolder = make("Folder", {
        Name = "ProjectileTargeting",
        Parent = Workspace
    })
    default2.Client:OnEvent("ProjectileLaunchClient", function(p4) -- line: 68
        -- upvalues: p3 (copy), EntityUtil (copy)
        local shooter = p4.shooter
        local v4 = if shooter then EntityUtil:getEntity(shooter) else nil
        local ammoType, projectileType, positionFrom, projectileRefId = p4.ammoType, p4.projectileType, p4.positionFrom, p4.projectileRefId
        local initialVelocity = p4.initialVelocity
        local v5 = if p4 == nil then p4 else p4.launchData

        if v5 == nil then
            v5 = {}
        end

        local config = p4.config

        if config ~= nil then
            config = config.projectileModel
        end

        local t5 = {
            projectileModel = config
        }
        local config2 = p4.config

        t5.projectileModelScale = if config2 ~= nil then config2.projectileModelScale else config2

        local config3 = p4.config

        t5.relativeOverride = if config3 ~= nil then config3.relativeOverride else config3

        local config4 = p4.config

        t5.launchSound = if config4 ~= nil then config4.launchSound else config4

        local config5 = p4.config

        t5.projectileNameOverride = if config5 ~= nil then config5.projectileOverrideName else config5
        p3:createLocalProjectile(nil, ammoType, projectileType, positionFrom, projectileRefId, initialVelocity, v5, t5, v4)
    end)
    ClientSyncEvents.FireClientProjectile:connect(function(p5) -- line: 121
        -- upvalues: p3 (copy)
        p3:createLocalProjectile(p5.projectileSource, p5.ammoType, p5.projectileType, p5.positionFrom, p5.projectileRefId, p5.initialVelocity, p5.launchData, p5.config)
    end)
end

function self.enableTargeting(p6, _, p8, p9, p10, p11) -- line: 125
    -- upvalues: KnitClient (copy), Players (copy), GameAnimationUtil (copy), ProjectileHandler (copy)
    if p6.isTargeting then
        p6:disableTargeting()
    end

    local v6 = (p6.targetingId + 1) % 10000

    p6.targetingId = v6
    p6.isTargeting = true

    local v7 = if p11 == nil then p11 else p11.initialVelocityMultiplier

    if v7 == nil then
        v7 = 1
    end

    local t6

    if p10 ~= nil then
        t6 = {
            inputObject = p10
        }

        local v8 = if p10 == nil then p10 else p10.Position.X
        local v9 = if p10 == nil then p10 else p10.Position.Y

        t6.initialPosition = Vector2.new(v8, v9)
    end

    local v10 = if p11 == nil then p11 else p11.lockedAimPoint
    local v11 = if p11 == nil then p11 else p11.startAtCenterOfCamera
    local v12 = ProjectileHandler.new(1, v7, p8, t6, nil, nil, nil, v10, v6, v11)
    local _task = task
    local v13 = if p11 == nil then p11 else p11.displayBeamDelay

    if v13 == nil then
        v13 = 0
    end

    _task.delay(v13, function() -- line: 178
        -- upvalues: p6 (copy), p9 (copy), v6 (copy), v12 (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy)
        if not p6.isTargeting or v6 ~= p6.targetingId then
            return nil
        end

        local firstPerson = p9.firstPerson

        if firstPerson ~= nil then
            firstPerson = firstPerson.aimAnimation
        end

        if firstPerson ~= 0 and firstPerson == firstPerson and firstPerson then
            local v14 = KnitClient.Controllers.ViewmodelController:playAnimation(p9.firstPerson.aimAnimation, {
                looped = true,
                fadeTime = 0.18
            })

            p6.targetingMaid:GiveTask(function() -- line: 192
                -- upvalues: v14 (copy)
                if v14 ~= nil then
                    v14:Stop()
                end
            end)
        end

        local thirdPerson = p9.thirdPerson

        if thirdPerson ~= nil then
            thirdPerson = thirdPerson.aimAnimation
        end

        if thirdPerson ~= 0 and thirdPerson == thirdPerson and thirdPerson then
            local v15 = GameAnimationUtil:playAnimation(Players.LocalPlayer, p9.thirdPerson.aimAnimation, {
                looped = true
            })

            p6.targetingMaid:GiveTask(function() -- line: 207
                -- upvalues: v15 (copy)
                if v15 ~= nil then
                    v15:Stop()
                end
            end)
        end

        local thirdPerson2 = p9.thirdPerson

        if thirdPerson2 ~= nil then
            thirdPerson2 = thirdPerson2.drawAnimation
        end

        if thirdPerson2 ~= 0 and thirdPerson2 == thirdPerson2 and thirdPerson2 then
            local v16 = GameAnimationUtil:playAnimation(Players.LocalPlayer, p9.thirdPerson.drawAnimation, {
                looped = false
            })

            p6.targetingMaid:GiveTask(function() -- line: 222
                -- upvalues: v16 (copy)
                if v16 ~= nil then
                    v16:Stop()
                end
            end)
        end

        p6:enableBeam(v6, v12, nil, p9.beamModifier)
    end)

    return v12
end

function self.getLaunchPosition(_, p13) -- line: 233
    -- upvalues: Players (copy), BlockEngineCharacter (copy)
    if if p13 == nil then p13 else p13:IsA("BasePart") then
        return p13.Head.BulletOrigin.WorldPosition
    end

    local Handle

    if p13 ~= nil then
        Handle = p13:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("BulletOrigin")
        end
    else
        Handle = p13
    end

    if Handle and Handle:IsA("Attachment") then
        return Handle.WorldPosition
    end

    local v17 = BlockEngineCharacter.getActingCharacter(Players.LocalPlayer)

    if v17 ~= nil then
        v17 = v17.PrimaryPart

        if v17 ~= nil then
            v17 = v17.Position
        end
    end

    return v17
end

function self.getRecentBeamVelocity(p14, p15) -- line: 263
    return if p14.lastBeamVelocity and not (p15 < os.clock() - p14.lastBeamVelocity.time) then p14.lastBeamVelocity.velocity else nil
end

function self.disableTargeting(p16, p17) -- line: 269
    if p17 ~= nil and p17 ~= p16.targetingId then
        return nil
    end

    p16.isTargeting = false
    p16.targetingMaid:DoCleaning()
end

self.launchProjectile = RuntimeLib.async(function(p18, _, p20, p21, p22, p23, p24, p25, p26) -- line: 276
    -- upvalues: getItemSkinMeta (copy)
    local v18 = p18:calculateImportantLaunchValues(p21, false, p22)

    if v18 then
        local ItemSkin = p22:GetAttribute("ItemSkin")
        local v19 = p23

        if ItemSkin then
            local v20 = getItemSkinMeta(ItemSkin)

            if v20 then
                v19 = {}

                for v21, v22 in p23 do
                    v19[v21] = v22
                end

                local projectileSourceOverrides = v20.projectileSourceOverrides

                if type(projectileSourceOverrides) == "table" then
                    for v23, v24 in projectileSourceOverrides do
                        v19[v23] = v24
                    end
                end
            end
        end

        return p18:launchProjectileWithValues(v18, p22, v19, p20, p24, p25, p26)
    end

    p18:disableTargeting()

    return nil
end)
self.launchProjectileWithValues = RuntimeLib.async(function(p27, p28, p29, p30, p31, p32, p33, p34) -- line: 301
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), GameAnimationUtil (copy), BlockEngineCharacter (copy), EntityUtil (copy), default2 (copy), IdUtil (copy)
    local v25 = p32
    local v26 = if p32 == nil then {} else p32

    if p28 and not ClientSyncEvents.PerformCombat:fire():isCancelled() then
        local v27 = IdUtil.generateId(8)
        local v28 = p33 or p30.projectileType(p31)
        local v29 = ClientSyncEvents.StartLaunchProjectile:fire(v28, p30)

        if not v29:isCancelled() then
            local projectileType = v29.projectileType
            local initialVelocity, positionFrom, _, _ = p28.initialVelocity, p28.positionFrom, p28.deltaT, p28.gravitationalAcceleration
            local t7 = {}

            for v30, v31 in v26 do
                t7[v30] = v31
            end

            t7.shotId = v27
            t7.drawDurationSec = p28.drawDurationSeconds
            v25 = t7

            if p30.launchSound then
                local launchSoundConfig = p30.launchSoundConfig
                local v32 = if launchSoundConfig == nil then launchSoundConfig else launchSoundConfig.pitch
                local v33 = if p30 == nil then p30 else p30.launchSound
                local v34 = RandomUtil.fromList(unpack(v33))
                local t8 = {
                    playbackSpeedMultiplier = if v32 then math.random() * (v32.Max - v32.Min) + v32.Min else nil
                }

                if launchSoundConfig ~= nil then
                    launchSoundConfig = launchSoundConfig.volumeMultiplier
                end

                t8.volumeMultiplier = if launchSoundConfig == nil then 1 else launchSoundConfig
                t8.category = AudioCategory.GAMEPLAY
                AudioManager:playAudio(v34, t8)
            end

            local launchOverlaySound = p30.launchOverlaySound

            if launchOverlaySound ~= "" and launchOverlaySound then
                local launchSoundConfig = p30.launchSoundConfig

                if launchSoundConfig ~= nil then
                    launchSoundConfig = launchSoundConfig.launchOverlayPitch
                end

                AudioManager:playAudio(p30.launchOverlaySound, {
                    playbackSpeedMultiplier = if launchSoundConfig then math.random() * (launchSoundConfig.Max - launchSoundConfig.Min) + launchSoundConfig.Min else nil,
                    category = AudioCategory.GAMEPLAY
                })
            end

            local firstPerson = p30.firstPerson

            if firstPerson ~= nil then
                firstPerson = firstPerson.fireAnimation
            end

            if firstPerson ~= 0 and firstPerson == firstPerson and firstPerson then
                KnitClient.Controllers.ViewmodelController:playAnimation(p30.firstPerson.fireAnimation, {
                    fadeTime = 0.12
                })
            end

            local thirdPerson = p30.thirdPerson

            if thirdPerson ~= nil then
                thirdPerson = thirdPerson.fireAnimation
            end

            if thirdPerson ~= 0 and thirdPerson == thirdPerson and thirdPerson then
                GameAnimationUtil:playAnimation(Players.LocalPlayer, p30.thirdPerson.fireAnimation)
            end

            local v35 = IdUtil.generateId(8)
            local v36 = p27:createLocalProjectile(p30, p31, projectileType, positionFrom, v35, initialVelocity, t7, nil, nil, p29)

            if v36 then
                local ProjectileLaunched = ClientSyncEvents.ProjectileLaunched
                local v37 = EntityUtil:getLocalPlayerEntity()

                if v37 ~= nil then
                    v37 = v37:getInstance()
                end

                ProjectileLaunched:fire(projectileType, v36, initialVelocity, positionFrom, v37, t7)
            end

            local v38 = BlockEngineCharacter.getActingCharacter(Players.LocalPlayer)

            if v38 ~= nil then
                v38 = v38.PrimaryPart

                if v38 ~= nil then
                    v38 = v38.Position
                end
            end

            if not p34 then
                if v38 ~= nil then
                    local ProjectileFire = default2.Client:WaitFor("ProjectileFire")
                    local v39 = v38

                    local function v40(p35) -- line: 421
                        -- upvalues: v25 (ref), p29 (copy), p31 (copy), projectileType (copy), initialVelocity (copy), positionFrom (copy), v35 (copy), v39 (copy), Workspace (copy)
                        return p35:CallServerAsync(p29, p31, projectileType, positionFrom, v39, initialVelocity, v35, v25, Workspace:GetServerTimeNow() - 0.045)
                    end

                    local v41 = RuntimeLib.await(ProjectileFire:andThen(v40):catch(function() -- line: 424
                        return nil
                    end))

                    if if v41 == nil then v41 else v41.accepted then
                        local model = v41.model

                        return if model and model.PrimaryPart then model else nil
                    end
                end

                if v36 ~= nil then
                    v36:Destroy()
                end
            end
        end
    end

    return nil
end)

function self.createLocalProjectile(_, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46) -- line: 444
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), BlockEngineCharacter (copy), ProjectileUtil (copy), EntityUtil (copy), ProjectileMeta (copy), default2 (copy)
    local v42 = if p39 then ProjectileMeta[p39] else nil
    local v43 = BlockEngineCharacter.getActingCharacter(Players.LocalPlayer)

    if v43 ~= nil then
        v43 = v43.PrimaryPart

        if v43 ~= nil then
            v43 = v43.CFrame
        end
    end

    if not v43 then
        return nil
    end

    local v44 = if p37 then p37.relativeOverride elseif p44 == nil then p44 else p44.relativeOverride
    local v45 = EntityUtil:getLocalPlayerEntity()
    local t10 = {
        projectileModel = if p44 == nil then p44 else p44.projectileModel,
        projectileName = if p44 == nil then p44 else p44.projectileNameOverride,
        projectileModelScale = if p44 == nil then p44 else p44.projectileModelScale
    }
    local v46 = ProjectileUtil.createProjectile(v45, p39, p38, v43, t10)

    if not v46 then
        return nil
    end

    if not (if v42 == nil then v42 else v42.useServerModel) then
        ProjectileUtil.setupProjectileConstantOrientation(v46, Players.LocalPlayer, p43.shotId)

        local v47 = p43.drawDurationSec ~= nil and (if p37 == nil then p37 else p37.maxStrengthChargeSec)
        local n1 = 1

        if v47 == 0 then
        elseif v47 == v47 and v47 then
            n1 = math.clamp(p43.drawDurationSec / p37.maxStrengthChargeSec, 0, 1)
        end

        local v49 = if p44 == nil then p44 else p44.launchSound

        if v49 ~= "" and v49 then
            AudioManager:playAudio(p44.launchSound, {
                position = p40,
                category = AudioCategory.GAMEPLAY
            })
        end

        local v50 = p45 or EntityUtil:getLocalPlayerEntity()
        local v51 = if v42 == nil then v42 else v42.gravitationalAcceleration

        if v51 == nil then
            v51 = 196.2
        end

        ProjectileUtil.fireProjectile(v50, v46, p41, p40, p42, v51, function(p47, p48) -- line: 536
            -- upvalues: p41 (copy), v46 (copy), v42 (copy), ClientSyncEvents (copy), EntityUtil (copy), default2 (copy)
            local v52 = EntityUtil:getEntityFromDescendant(p48)

            default2.Client:Get("ProjectileHit"):SendToServer(p41, if v52 == nil then v52 else v52:getInstance())
            ClientSyncEvents.LocalProjectileImpact:fire(v46, p47, v52, p48)

            local v54 = v42

            if v42 ~= nil then
                v54 = v42.returnOnHit
            end

            local v55 = not v54

            if v55 then
                local v56 = v42

                if v42 ~= nil then
                    v56 = v42.keepProjectileOnHit
                end

                v55 = not v56 or not v52
            end

            if v55 then
                v46:Destroy()
            end
        end, nil, p43, {
            relative = v44,
            drawPercent = n1,
            projectileSource = p46
        })

        return v46
    end

    v46:Destroy()
end

function self.calculateImportantLaunchValues(p49, p50, p51, p52, p53) -- line: 576
    -- upvalues: DeviceUtil (copy), Players (copy), Workspace (copy), v1 (copy)
    if not p50 then
        return nil
    end

    p53 = p53 or p49:getLaunchPosition(p52)

    if not p53 then
        return nil
    end

    local v58 = p50:getProjectileMeta()
    local v59 = if v58.getProjectileOverridesFunction then v58.getProjectileOverridesFunction(p50.player) else nil
    local v60 = if v59 == nil then v59 else v59.launchVelocityOverride

    if v60 == nil then
        v60 = v58.launchVelocity

        if v60 == nil then
            v60 = 100
        end
    end

    local v61 = v60 * p50.velocityMultiplier
    local gravitationalAcceleration = v58.gravitationalAcceleration

    if gravitationalAcceleration == nil then
        gravitationalAcceleration = 196.2
    end

    local v62 = gravitationalAcceleration * p50.gravityMultiplier
    local v63 = if v59 == nil then v59 else v59.lifetimeOverride

    if v63 == nil then
        v63 = v58.lifetimeSec
    end

    if v59 ~= nil then
        v59 = v59.predictionLifetimeOverride
    end

    if v59 == nil then
        v59 = v58.predictionLifetimeSec
    end

    if not p51 then
        v59 = v63
    end

    if v59 == nil then
        v59 = 3
    end

    local CurrentCamera = Workspace.CurrentCamera
    local CFrame = CurrentCamera.CFrame
    local v64 = p53 + p50.fromPositionOffset

    if p50.targetPoint ~= nil and not p50.lockedAimPoint then
        local Unit = (p50.targetPoint - v64).Unit

        return {
            initialVelocity = Unit * v61,
            positionFrom = v64,
            deltaT = v59,
            gravitationalAcceleration = v62,
            drawDurationSeconds = p50.drawDurationSeconds
        }
    end

    local Mouse = Players.LocalPlayer:GetMouse()
    local v65 = Vector2.new(Mouse.X, Mouse.Y)
    local inputInfo = p50.inputInfo

    if inputInfo then
        v65 = inputInfo.initialPosition
    end

    if p50.lockedAimPoint then
        v65 = p50.lockedAimPoint
    end

    local v66 = if p50.startAtCenterOfCamera or DeviceUtil.isMobileControls() and not inputInfo and not p50.lockedAimPoint then CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2) else CurrentCamera:ScreenPointToRay(v65.X, v65.Y)
    local Magnitude = (CFrame.Position - v64).Magnitude
    local v67 = if v58.useDirectAim then v66.Unit.Direction else (v66.Unit.Direction + Vector3.new(0, v1.YTargetOffset, 0)).Unit
    local v68

    if v58.useDirectAim then
        local _math = math
        local v69 = v61 * (if v63 == nil then 3 else v63)

        v68 = _math.max(v69, 1) + Magnitude
    else
        v68 = Magnitude * v1.CameraMultiplier
    end

    return {
        initialVelocity = (CFrame.Position + v67 * v68 - v64).Unit * v61,
        positionFrom = v64,
        deltaT = v59,
        gravitationalAcceleration = v62,
        drawDurationSeconds = p50.drawDurationSeconds
    }
end

function self.enableBeam(p54, p55, p56, p57, p58) -- line: 690
    -- upvalues: default (copy), Maid (copy), CollectionService (copy), RunService (copy), Workspace (copy), ProjectilePreviewBeam (copy), v1 (copy)
    if p55 ~= p54.targetingId or not p56 then
        return nil
    end

    local projectileTargetingFolder = p54.projectileTargetingFolder
    local v70 = if p58 == nil then p58 else p58.color
    local v71 = ProjectilePreviewBeam.new(projectileTargetingFolder, v70)

    p54.targetingMaid:GiveTask(v71)

    local beam = v71.beam

    Maid.new()

    local v72 = p56:getProjectileMeta()
    local Map = Workspace:FindFirstChild("Map")
    local v73 = RaycastParams.new()

    if Map then
        v73.FilterType = Enum.RaycastFilterType.Include
        v73.FilterDescendantsInstances = { Map }
    end

    local v74 = false
    local v75 = Vector3.new(0, 0, 0)
    local v76 = Vector3.new(0, 0, 0)
    local t11 = {}

    t11[1] = nil

    local v77 = Vector3.new(0, 0, 0)
    local v78

    p54.targetingMaid:GiveTask(function() -- line: 719
        -- upvalues: p54 (copy)
        if p54.hitIndicatorPart then
            p54.hitIndicatorPart.Transparency = 1
        end
    end)

    local v79 = p54:calculateImportantLaunchValues(p56, true, p57)
    local v80 = if v79 == nil then v79 else v79.initialVelocity
    local v81 = if v79 == nil then v79 else v79.positionFrom
    local v82 = if v79 == nil then v79 else v79.deltaT

    if v79 ~= nil then
        v79 = v79.gravitationalAcceleration
    end

    local v83 = v79

    RunService:BindToRenderStep("projectile-beam-targeting", Enum.RenderPriority.Camera.Value + 1, function() -- line: 746
        -- upvalues: p54 (copy), p55 (copy), p56 (copy), p57 (copy), v71 (copy), beam (copy), v72 (copy), v73 (copy), v74 (ref), v75 (ref), v76 (ref), t11 (copy), v77 (ref), v78 (ref), v80 (ref), v81 (ref), v82 (ref), v83 (ref), default (copy), CollectionService (copy), Workspace (copy), v1 (copy)
        if p55 ~= p54.targetingId then
            return nil
        end

        local v85 = p54:calculateImportantLaunchValues(p56, true, p57)

        if v85 then
            v80 = v85.initialVelocity
            v81 = v85.positionFrom
            v82 = v85.deltaT
            v83 = v85.gravitationalAcceleration
            p54.lastBeamVelocity = {
                velocity = v80,
                time = os.clock()
            }

            local v86 = v81
            local v87 = v81
            local v88 = v80

            v81 = (CFrame.new(v86, v87 + v88) * CFrame.new((Vector3.new(v1.RelX, v1.RelY, v1.RelZ)))).Position

            local v90 = v82 / 2
            local v91 = v80.X * v90 + v81.X
            local v92 = v82 / 2
            local v93 = -0.5 * v83 * v92 ^ 2 + v80.Y * v92 + v81.Y
            local v94 = v82 / 2
            local v96 = Vector3.new(v91, v93, v80.Z * v94 + v81.Z)
            local v97 = v82
            local v98 = v80.X * v97 + v81.X
            local v99 = v82
            local v100 = -0.5 * v83 * v99 ^ 2 + v80.Y * v99 + v81.Y
            local v101 = v82
            local v103 = Vector3.new(v98, v100, v80.Z * v101 + v81.Z)
            local v104, v105 = v71:update(v81, v96, v103)

            beam.Width1 = 0.08 + v1.BeamGrowthMultiplier * ((v81 - v103).Magnitude / 100)
            v74 = false

            if v72.showIndicatorAtAimingBeamHit then
                t11[1] = default.new({ v81, v104, v96, v105, v103 })

                local v107 = false
                local n2 = 0

                while true do
                    if v107 then
                        n2 += 1
                    else
                        v107 = true
                    end

                    if n2 < 10 then
                        v75 = t11[1]:calculate(n2 / 10)
                        v76 = t11[1]:calculate((n2 + 1) / 10)
                        v77 = v76 - v75
                        v78 = Workspace:Raycast(v75, v77.Unit * (v77.Magnitude * 0.97), v73)

                        if not v78 or CollectionService:HasTag(v78.Instance, "DontBlockProjectileRaycast") then
                            continue
                        end

                        p54:showHitIndicator(v78.Position, Color3.fromRGB(56, 194, 33), v72.hitIndicatorConfig, v72.customHitIndicator)
                        v74 = true
                    end

                    break
                end

                if not v74 then
                    p54:showHitIndicator(v103, Color3.fromRGB(199, 41, 41), v72.hitIndicatorConfig, v72.customHitIndicator)
                end
            end

            return
        end

        p54:disableTargeting()

        return nil
    end)
    p54.targetingMaid:GiveTask(function() -- line: 833
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("projectile-beam-targeting")
    end)
end

function self.showHitIndicator(p59, p60, p61, p62, p63) -- line: 837
    -- upvalues: KnitClient (copy), make (copy), Workspace (copy)
    if p63 == "" or not p63 then
        if p59.hitIndicatorPart == nil then
            local t12 = {
                CastShadow = false,
                Anchored = true
            }
            local v109 = if p62 == nil then p62 else p62.radius

            t12.Size = if v109 ~= 0 and v109 == v109 and v109 then Vector3.new(p62.radius, p62.radius, p62.radius) else Vector3.new(2, 2, 2)
            t12.TopSurface = Enum.SurfaceType.Smooth
            t12.Material = Enum.Material.Neon

            local v110 = if p62 == nil then p62 else p62.color

            t12.Color = if v110 == nil then p61 else v110
            t12.Position = p60
            t12.CanCollide = false
            t12.CanQuery = false
            t12.CanTouch = false
            t12.Shape = Enum.PartType.Ball

            local v111 = if p62 == nil then p62 else p62.transparency

            t12.Transparency = if v111 == nil then 0.5 else v111
            p59.hitIndicatorPart = make("Part", t12)
            p59.hitIndicatorPart.Parent = Workspace
        end

        p59.hitIndicatorPart:PivotTo(CFrame.new(p60))

        local v112 = if p62 == nil then p62 else p62.color

        if v112 == nil then
            v112 = p61
        end

        p59.hitIndicatorPart.Color = v112

        local v113 = if p62 == nil then p62 else p62.transparency

        if v113 == nil then
            v113 = 0.5
        end

        p59.hitIndicatorPart.Transparency = v113
    elseif p63 == "spirit_summoner" then
        KnitClient.Controllers.SpiritSummonerIndicatorController:showHitIndicator(p60, p59.targetingMaid)
    end
end

return {
    ProjectileController = KnitClient.CreateController(self.new())
}
