-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioCategory, AudioManager, ConstantManager = out.AnimationUtil, out.AudioCategory, out.AudioManager, out.ConstantManager
local MobileTouchType = out.MobileTouchType
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, RunService, TweenService = services.Lighting, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EntityDeathEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDeathEventZap
local v1 = ConstantManager.registerConstants(script, {
    FlightSpeed = 55
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "RavenController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 48
    -- upvalues: Maid (copy), make (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "RavenController"
    p1.maid = Maid.new()
    p1.detonateMaid = Maid.new()
    p1.spawnMaid = Maid.new()
    p1.cameraMaid = Maid.new()
    p1.watchingExplosion = false
    p1.activeRaven = make("BoolValue", {
        Value = false
    })
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: AnimationUtil (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 62
        -- upvalues: p2 (copy), AnimationUtil (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
        if p3.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        if p3.ability ~= AbilityId.RAVEN_SPAWN then
            return
        end

        if not p2:isEnabled() or p2.activeRaven.Value and not p2.watchingExplosion then
            return nil
        end

        AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.RAVEN_THROW))
        p2.activeRaven.Value = true
        default2.Client:Get("SpawnRaven"):CallServerAsync():andThen(function(p4) -- line: 76
            -- upvalues: p3 (copy), p2 (copy)
            if p4 then
                if not p4.PrimaryPart then
                    p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
                end

                if p4.Parent and p4.PrimaryPart then
                    p2:handleRaven(p4, p3.userCharacter)

                    return
                end
            end

            p2.activeRaven.Value = false

            return nil
        end):catch(function() -- line: 90
            -- upvalues: p2 (copy)
            p2.activeRaven.Value = false
        end)
    end)
end

function self.handleRaven(p5, p6, p7) -- line: 96
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), default (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EntityDeathEventZap (copy), v1 (copy)
    local v4 = Maid.new()
    local v5 = false

    v4:GiveTask(function() -- line: 99
        -- upvalues: p5 (copy), v5 (ref)
        v5 = true
        p5.activeRaven.Value = false
        task.defer(function() -- line: 102
            -- upvalues: p5 (copy)
            local v6 = p5:getHandItem()

            if not p5.activeRaven.Value and p5:isEnabled() and v6 then
                p5:onEnable(v6)
            end
        end)
    end)

    local LocalPlayer = Players.LocalPlayer
    local PrimaryPart = p6.PrimaryPart
    local v7 = not p6.Parent or not PrimaryPart or LocalPlayer.Character ~= p7

    if not v7 then
        local v8 = EntityUtil:getEntity(LocalPlayer)

        if v8 ~= nil then
            v8 = v8:isAlive()
        end

        v7 = not v8
    end

    if v7 then
        v4:DoCleaning()
    else
        v4:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0,
            blockSprint = true
        }))

        local function v9() -- line: 127
            -- upvalues: p5 (copy), v4 (copy), v5 (ref)
            if v5 then
                return nil
            end

            p5:detonateRaven()
            v4:DoCleaning()
        end

        v4:GiveTask(EntityDeathEventZap.On(function(p8) -- line: 134
            -- upvalues: p5 (copy), p7 (copy), v4 (copy), v5 (ref)
            if p8.entityInstance ~= p7 or v5 then
                return
            end

            p5:detonateRaven()
            v4:DoCleaning()
        end))
        v4:GiveTask(LocalPlayer.CharacterRemoving:Connect(function(p9) -- line: 140
            -- upvalues: p7 (copy), v4 (copy)
            if p9 == p7 then
                v4:DoCleaning()
            end
        end))

        local Humanoid = p7:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            v4:GiveTask(Humanoid.Died:Connect(v9))
        end

        v4:GiveTask(p6.AncestryChanged:Connect(function() -- line: 149
            -- upvalues: p6 (copy), v4 (copy)
            if not p6.Parent then
                v4:DoCleaning()
            end
        end))

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera then
            local _CFrame = CurrentCamera.CFrame

            local function v10() -- line: 160
                -- upvalues: p6 (copy)
                local Descendants = p6:GetDescendants()

                local function v11(p10, p11) -- line: 162
                    if p11:IsA("BasePart") then
                        return p10 + p11:GetMass()
                    end

                    return p10
                end

                local n1 = 0

                for i = 1, #Descendants do
                    local v13 = Descendants[i]
                    local _ = i - 1

                    if v13:IsA("BasePart") then
                        n1 += v13:GetMass()
                    end
                end

                return n1
            end

            local v15 = make("BodyForce", {
                Name = "AntiGravity",
                Force = Vector3.new(0, v10() * Workspace.Gravity, 0),
                Parent = PrimaryPart
            })
            local v16 = p6:WaitForChild("Handle", 3)

            if not v5 then
                if if v16 == nil then v16 else v16:IsA("BasePart") then
                    p5.cameraMaid:DoCleaning()

                    local CameraMinZoomDistance, CameraMaxZoomDistance = LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance

                    CurrentCamera.CameraSubject = v16
                    LocalPlayer.CameraMaxZoomDistance = 6.5
                    LocalPlayer.CameraMinZoomDistance = 6.5
                    v4:GiveTask(function() -- line: 201
                        -- upvalues: p5 (copy), LocalPlayer (copy), PrimaryPart (copy), CurrentCamera (copy), _CFrame (ref), v16 (copy), CameraMinZoomDistance (copy), CameraMaxZoomDistance (copy), RunService (copy)
                        LocalPlayer.CameraMinZoomDistance = 0
                        LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
                        LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
                        p5.cameraMaid:GiveTask(function() -- line: 205
                            -- upvalues: p5 (copy), LocalPlayer (copy), PrimaryPart (copy), CurrentCamera (copy), v16 (copy)
                            p5.watchingExplosion = false

                            local CameraSubject = CurrentCamera.CameraSubject

                            if CameraSubject and CameraSubject.Parent and CameraSubject ~= v16 and CameraSubject ~= PrimaryPart then
                                return
                            end

                            local Character = LocalPlayer.Character

                            CurrentCamera.CameraSubject = if Character ~= nil then Character:FindFirstChildOfClass("Humanoid") else Character
                        end)
                        p5.watchingExplosion = true
                        p5.cameraMaid:GiveTask(RunService.RenderStepped:Connect(function() -- line: 217
                            -- upvalues: CurrentCamera (copy), _CFrame (ref)
                            CurrentCamera.CFrame = _CFrame * CFrame.new((Vector3.new(0, 0, 8)))
                        end))
                        p5.cameraMaid:GiveTask(task.delay(0.5, function() -- line: 222
                            -- upvalues: p5 (copy)
                            return p5.cameraMaid:DoCleaning()
                        end))
                    end)

                    local v18 = AudioManager:playAudio(GameSound.RAVEN_SPACE_AMBIENT, {
                        category = AudioCategory.COSMETICS
                    })
                    local v19 = v18:getAudioPlayer()

                    if v19 ~= nil then
                        v19 = v19.Volume
                    end

                    if v19 == nil then
                        v19 = 0.5
                    end

                    v18:setProperty("Volume", 0)
                    v4:GiveTask(function() -- line: 239
                        -- upvalues: v18 (copy), AudioManager (copy)
                        AudioManager:tweenAudioVolume(v18, 0, 0.5)
                        task.delay(0.5, function() -- line: 241
                            -- upvalues: v18 (copy)
                            v18:Destroy()
                        end)
                    end)

                    local v20 = make("Folder", {
                        Name = "Disabled",
                        Parent = Lighting
                    })
                    local Atmosphere = Lighting:FindFirstChildWhichIsA("Atmosphere")
                    local SunRaysEffect = Lighting:FindFirstChildWhichIsA("SunRaysEffect")

                    if SunRaysEffect then
                        SunRaysEffect.Parent = v20
                        v4:GiveTask(function() -- line: 254
                            -- upvalues: SunRaysEffect (copy), Lighting (copy)
                            SunRaysEffect.Parent = Lighting
                        end)
                    end

                    local v21 = false

                    if not Atmosphere then
                        Atmosphere = make("Atmosphere", {
                            Parent = Lighting
                        })
                        v21 = true
                        v4:GiveTask(Atmosphere)
                    end

                    local clone = Atmosphere:Clone()
                    local v22 = make("ColorCorrectionEffect", {
                        Parent = Lighting
                    })
                    local v23 = make("DepthOfFieldEffect", {
                        Name = "RavenDepthOfField",
                        FocusDistance = 19.76,
                        InFocusRadius = 28.2,
                        FarIntensity = 0,
                        NearIntensity = 0,
                        Parent = Lighting
                    })

                    v4:GiveTask(v22)
                    v4:GiveTask(v23)
                    v4:GiveTask(function() -- line: 280
                        -- upvalues: Atmosphere (ref), v21 (ref), clone (copy), Lighting (copy)
                        if v21 then
                            clone:Destroy()
                        else
                            clone.Parent = Lighting
                        end

                        Atmosphere:Destroy()
                    end)

                    local v24 = make("NumberValue", {
                        Value = 0
                    })

                    v4:GiveTask(v24)
                    v24.Changed:Connect(function(p12) -- line: 292
                        -- upvalues: v18 (copy), v19 (ref), Atmosphere (ref), clone (copy), v22 (copy), v23 (copy)
                        v22.Brightness = -0.05 * p12
                        v22.Contrast = 0.05 * p12
                        v22.TintColor = Color3.fromRGB(248 * p12 + 255 * (1 - p12), 250 * p12 + 255 * (1 - p12), 250 * p12 + 255 * (1 - p12))
                        v23.FarIntensity = p12

                        local Atmosphere2 = Atmosphere

                        Atmosphere2.Density = 0.65 * p12 + clone.Density * (1 - p12)
                        Atmosphere2.Color = Color3.fromRGB(45 * p12 + clone.Color.R * 255 * (1 - p12), 56 * p12 + clone.Color.R * 255 * (1 - p12), 46 * p12 + clone.Color.R * 255 * (1 - p12))
                        Atmosphere2.Decay = Color3.fromRGB(30 * p12 + clone.Color.R * 255 * (1 - p12), 32 * p12 + clone.Color.R * 255 * (1 - p12), 35 * p12 + clone.Color.R * 255 * (1 - p12))
                        Atmosphere2.Haze = 10 * p12 + clone.Haze * (1 - p12)
                        v18:setProperty("Volume", p12 * v19)
                    end)
                    TweenService:Create(v24, TweenInfo.new(1.25, Enum.EasingStyle.Linear), {
                        Value = 1
                    }):Play()

                    if p6.Parent then
                        RuntimeLib.Promise.any({
                            RuntimeLib.Promise.try(function() -- line: 307
                                -- upvalues: p6 (copy)
                                return p6:WaitForChild("Flying", 5)
                            end),
                            RuntimeLib.Promise.try(function() -- line: 309
                                -- upvalues: p6 (copy)
                                return (p6.AncestryChanged:Wait())
                            end)
                        }):await()

                        if v5 or not p6.Parent then
                            return nil
                        end

                        if not p6:FindFirstChild("Flying") then
                            default.Warn("[RavenController] Flying marker was not available after 5 seconds.")
                            v4:DoCleaning()

                            return nil
                        end
                    end

                    p5:mountDetonate(v4, function() -- line: 324
                        -- upvalues: v5 (ref)
                        return not v5
                    end)

                    if v5 then
                        return nil
                    end

                    RuntimeLib.Promise.delay(0):andThen(function() -- line: 331
                        -- upvalues: p6 (copy), v5 (ref), CurrentCamera (copy)
                        if not v5 and p6.Parent and p6.PrimaryPart then
                            CurrentCamera.CameraSubject = p6.PrimaryPart
                        end
                    end)

                    local v25 = make("Vector3Value", {
                        Value = p6:GetPivot().LookVector.Unit
                    })

                    v4:GiveTask(v25)
                    v4:GiveTask(RunService.RenderStepped:Connect(function() -- line: 342
                        -- upvalues: p6 (copy), v4 (copy), CurrentCamera (copy), _CFrame (ref), v10 (copy), v15 (copy), v25 (copy), TweenService (copy), Workspace (copy), v1 (copy)
                        local PrimaryPart = p6.PrimaryPart

                        if not (p6.Parent and PrimaryPart) then
                            v4:DoCleaning()

                            return nil
                        end

                        if CurrentCamera.CameraSubject then
                            _CFrame = CurrentCamera.CFrame
                        end

                        local v26 = v25.Value * v1.FlightSpeed

                        PrimaryPart.AssemblyLinearVelocity = v26
                        v15.Force = Vector3.new(0, v10() * Workspace.Gravity, 0)
                        p6:PivotTo(CFrame.new(PrimaryPart.Position, PrimaryPart.Position + v26))
                        TweenService:Create(v25, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                            Value = (p6:GetPivot() - CurrentCamera.CFrame.Position).Position.Unit
                        }):Play()
                    end))

                    return
                end

                default.Warn("[RavenController] Raven Handle was not available after 3 seconds.")
                v4:DoCleaning()
            end
        else
            v4:DoCleaning()
        end
    end

    return nil
end

function self.spawnRaven(p13) -- line: 367
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p13:isEnabled() then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.RAVEN_SPAWN)
end

function self.isRelevantItem(_, p15) -- line: 373
    -- upvalues: ItemType (copy)
    return p15.itemType == ItemType.RAVEN
end

function self.onEnable(p16, _, p18) -- line: 376
    -- upvalues: Flamework (copy), MobileTouchType (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v29 = p18

    if p18 == nil then
        v29 = function() -- line: 378
            -- upvalues: p16 (copy)
            return p16:isEnabled()
        end
    end

    if p16.activeDisabledThread then
        task.cancel(p16.activeDisabledThread)
        p16.activeDisabledThread = nil
    end

    if p16.activeEnabledThread then
        task.cancel(p16.activeEnabledThread)
        p16.activeEnabledThread = nil
    end

    p16.activeEnabledThread = task.spawn(function() -- line: 390
        -- upvalues: v29 (ref), p16 (copy), Flamework (copy), MobileTouchType (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p16.activeRaven.Value then
            p16.activeRaven.Changed:Wait()
        end

        if not v29() then
            p16.activeEnabledThread = nil

            return nil
        end

        p16:setupYield(function() -- line: 398
            -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v30 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.RAVEN_HOLD, {
                looped = true
            })

            return function() -- line: 402
                -- upvalues: v30 (copy)
                if v30 ~= nil then
                    v30:Stop()
                end
            end
        end)
        p16.spawnMaid:DoCleaning()
        p16.maid:GiveTask(p16.spawnMaid)

        local v31 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            action = "Attack",
            actionId = "raven-spawn",
            boundFunction = function(_, p20, _) -- boundFunction | line: 415
                -- upvalues: p16 (copy)
                if p20 == Enum.UserInputState.Begin then
                    p16:spawnRaven()
                end
            end,
            mobile = {
                touchType = MobileTouchType.TouchTap,
                mobileBoundFunction = function() -- mobileBoundFunction | line: 422
                    -- upvalues: p16 (copy)
                    p16:spawnRaven()
                end
            }
        })

        p16.spawnMaid:GiveTask(v31)
        p16.spawnMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.RAVEN_SPAWN, AbilityMeta[AbilityId.RAVEN_SPAWN].triggerConfig):expect())
        p16.activeEnabledThread = nil
    end)
end

function self.onDisable(p22) -- line: 432
    if p22.activeEnabledThread then
        task.cancel(p22.activeEnabledThread)
        p22.activeEnabledThread = nil
    end

    p22.spawnMaid:DoCleaning()

    if p22.activeDisabledThread then
        task.cancel(p22.activeDisabledThread)
        p22.activeDisabledThread = nil
    end

    p22.activeDisabledThread = task.spawn(function() -- line: 442
        -- upvalues: p22 (copy)
        if p22.activeRaven.Value then
            p22.activeRaven.Changed:Wait()
        end

        if p22:isEnabled() then
            p22.activeDisabledThread = nil

            return nil
        end

        p22.maid:DoCleaning()
        p22.activeDisabledThread = nil
    end)
end

function self.mountDetonate(p23, p24, p25) -- line: 454
    -- upvalues: Flamework (copy), MobileTouchType (copy), Maid (copy), AbilityId (copy), AbilityMeta (copy)
    p23.spawnMaid:DoCleaning()
    p23.detonateMaid:DoCleaning()

    local v32 = Maid.new()

    p23.detonateMaid = v32
    p23.maid:GiveTask(v32)
    p24:GiveTask(v32)
    v32:GiveTask((Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "raven-detonate",
        boundFunction = function(_, p27, _) -- boundFunction | line: 465
            -- upvalues: p23 (copy)
            if p27 == Enum.UserInputState.Begin then
                p23:detonateRaven()
            end
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 472
                -- upvalues: p23 (copy)
                p23:detonateRaven()
            end
        }
    })))

    local v34 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.RAVEN_DETONATE, AbilityMeta[AbilityId.RAVEN_DETONATE].triggerConfig):expect()

    if not p25() then
        if p23.detonateMaid == v32 then
            v34.Destroy()
        end

        return nil
    end

    v32:GiveTask(v34)
end

function self.detonateRaven(_) -- line: 487
    -- upvalues: Flamework (copy), AbilityId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.RAVEN_DETONATE)
end

KnitClient.CreateController(self.new())

return nil
