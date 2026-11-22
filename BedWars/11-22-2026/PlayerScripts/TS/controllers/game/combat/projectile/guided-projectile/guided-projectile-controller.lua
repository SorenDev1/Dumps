-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GuidedProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "guided-projectile", "guided-projectile-meta").GuidedProjectileMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "GuidedProjectileController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: src2 (copy), KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "GuidedProjectileController"
    p1.fireGuidedProjectile = default2.Client:Get("FireGuidedProjectile")
    p1.angleX = 0
    p1.angleY = 0
    p1.directionMotor = src2.GroupMotor.new({
        cameraX = 0,
        cameraY = 0,
        modelX = 0,
        modelY = 0
    })
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: src2 (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), GuidedProjectileMeta (copy), default2 (copy)
    KnitController.KnitStart(p2)

    local CurrentCamera = Workspace.CurrentCamera

    RunService.RenderStepped:Connect(function() -- line: 52
        -- upvalues: p2 (copy), CurrentCamera (copy), src2 (copy), Players (copy), UserInputService (copy), Workspace (copy), GuidedProjectileMeta (copy)
        if p2.currentlyGuidingProjectile then
            if p2.currentlyGuidingProjectile.enabled == false then
                return nil
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                local Descendants = Character:GetDescendants()

                local function v3(p3) -- line: 61
                    if p3:IsA("BasePart") then
                        p3.LocalTransparencyModifier = 0
                    end
                end

                for v4, v5 in Descendants do
                    local _ = v4 - 1

                    if v5:IsA("BasePart") then
                        v5.LocalTransparencyModifier = 0
                    end
                end
            end

            local model = p2.currentlyGuidingProjectile.model
            local PrimaryPartCFrame = model:GetPrimaryPartCFrame()
            local v6 = GuidedProjectileMeta[p2.currentlyGuidingProjectile.type]
            local LookVector, speed

            if p2.currentlyGuidingProjectile.disabling ~= true then
                p2.currentlyGuidingProjectile.forces.antiGravity.Force = Vector3.new(0, model.PrimaryPart.AssemblyMass * Workspace.Gravity, 0)
                model.PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                if v6.doNotSetVelocity ~= true then
                    LookVector = PrimaryPartCFrame.LookVector
                    speed = v6.speed

                    if speed == nil then
                        speed = 45
                    end

                    model.PrimaryPart.AssemblyLinearVelocity = LookVector * speed
                end
            end

            local v8 = p2.directionMotor:getValue()
            local v9 = v6.flightRotation or Vector3.new()
            local v10 = CFrame.Angles(v9.X, v9.Y, v9.Z)
            local v11 = CFrame.new(PrimaryPartCFrame.Position) * v10
            local v12 = CFrame.Angles(0, v8.modelX, 0)
            local v13 = CFrame.Angles(v8.modelY, 0, 0)

            model:PivotTo(v11 * v12 * v13)

            local v14 = CFrame.new(PrimaryPartCFrame.Position) * v10
            local v15 = CFrame.Angles(0, v8.cameraX, 0)
            local v16 = CFrame.Angles(v8.cameraY, 0, 0)
            local v17 = CFrame.new(v6.cameraOffset or Vector3.new(0, 2, 5))

            CurrentCamera.CFrame = v14 * v15 * v16 * v17

            local v18 = if p2.thumbstickPosition then Vector2.new(p2.thumbstickPosition.X, -p2.thumbstickPosition.Y) * 8 else UserInputService:GetMouseDelta()

            p2.angleX -= v18.X * 0.004

            local _math = math
            local v19 = p2.angleY - v18.Y * 0.004
            local yAngleLimit = v6.yAngleLimit

            if yAngleLimit ~= nil then
                yAngleLimit = yAngleLimit.lower
            end

            if yAngleLimit == nil then
                yAngleLimit = -0.8
            end

            local yAngleLimit2 = v6.yAngleLimit

            if yAngleLimit2 ~= nil then
                yAngleLimit2 = yAngleLimit2.upper
            end

            if yAngleLimit2 == nil then
                yAngleLimit2 = 0.8
            end

            p2.angleY = _math.clamp(v19, yAngleLimit, yAngleLimit2)

            local t4 = {
                frequency = 4,
                dampingRatio = 0.85
            }
            local v20 = src2.Spring.new(v8.cameraX, t4)
            local v21 = src2.Spring.new(v8.cameraY, t4)

            if v6.modelSpringSettings then
                if v6.modelSpringSettings == "Instant" then
                    v20 = src2.Instant.new(v8.cameraX)
                    v21 = src2.Instant.new(v8.cameraY)
                else
                    v20 = src2.Spring.new(v8.cameraX, v6.modelSpringSettings)
                    v21 = src2.Spring.new(v8.cameraY, v6.modelSpringSettings)
                end
            end

            p2.directionMotor:setGoal({
                cameraX = src2.Spring.new(p2.angleX, t4),
                cameraY = src2.Spring.new(p2.angleY, t4),
                modelX = v20,
                modelY = v21
            })
        end
    end)
    default2.Client:OnEvent("GuidedProjectileDetonated", function(p4) -- line: 148
        -- upvalues: p2 (copy), CurrentCamera (copy), ClientSyncEvents (copy), GuidedProjectileMeta (copy)
        local position = p4.position
        local Position, _task, observeExplosionTime
        local v22 = position

        if p2.currentlyGuidingProjectile ~= nil and p2.currentlyGuidingProjectile.model == p4.model then
            Position = p2.currentlyGuidingProjectile.model:GetPrimaryPartCFrame().Position
            v22 = Position

            local v23 = GuidedProjectileMeta[p2.currentlyGuidingProjectile.type]

            p2:destroyGuidedProjectile()
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            _task = task
            observeExplosionTime = v23.observeExplosionTime

            if observeExplosionTime == nil then
                observeExplosionTime = 2
            end

            _task.delay(observeExplosionTime, function() -- line: 161
                -- upvalues: CurrentCamera (copy)
                CurrentCamera.CameraType = Enum.CameraType.Custom
            end)
        end

        ClientSyncEvents.GuidedProjectileDetonated:fire(p4.type, v22)
    end)
    UserInputService.InputChanged:Connect(function(p5) -- line: 167
        -- upvalues: p2 (copy)
        if p5.UserInputType == Enum.UserInputType.Gamepad1 and p5.KeyCode == Enum.KeyCode.Thumbstick2 then
            p2:handleConsoleInput(p5)
        end
    end)
    UserInputService.InputEnded:Connect(function(p6) -- line: 174
        -- upvalues: p2 (copy)
        if p6.UserInputType == Enum.UserInputType.Gamepad1 and p6.KeyCode == Enum.KeyCode.Thumbstick2 then
            p2.thumbstickPosition = nil
        end
    end)
end

function self.setupGuidedProjectileMaid(p7, p8, p9, p10) -- line: 182
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), CooldownId (copy), GuidedProjectileMeta (copy), default2 (copy)
    local v24 = GuidedProjectileMeta[p8]
    local v25 = Maid.new()

    if not v24.dontShowCooldown then
        v25:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.GUIDED_PROJECTILE))
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.GUIDED_PROJECTILE, p10 - Workspace:GetServerTimeNow(), {
        cooldownBar = {
            color = v24.barColor or Color3.fromRGB(255, 176, 31)
        }
    })
    v25:GiveTask(function() -- line: 193
        -- upvalues: Flamework (copy), CooldownId (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(CooldownId.GUIDED_PROJECTILE)
    end)
    v25:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        constantSpeedMultiplier = 0,
        blockSprint = true
    }))
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    UserInputService.MouseIconEnabled = false
    RunService:BindToRenderStep("KeepMouseLocked", Enum.RenderPriority.Camera.Value - 1, function() -- line: 202
        -- upvalues: UserInputService (copy)
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end)
    v25:GiveTask(function() -- line: 205
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("KeepMouseLocked")
    end)
    v25:GiveTask(function() -- line: 208
        -- upvalues: UserInputService (copy)
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
        task.delay(0.1, function() -- line: 211
            -- upvalues: UserInputService (copy)
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end)
    end)

    local FovController = KnitClient.Controllers.FovController
    local fov = v24.fov

    if fov == nil then
        fov = 85
    end

    v25:GiveTask(FovController:addModifier({
        fovMultiplier = fov / KnitClient.Controllers.FovController:getBaseFOV()
    }))
    Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
    v25:GiveTask(function() -- line: 226
        -- upvalues: Workspace (copy)
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
    v25:GiveTask(function() -- line: 229
        -- upvalues: p7 (copy), ClientSyncEvents (copy)
        if p7.currentlyGuidingProjectile then
            ClientSyncEvents.GuidedProjectileRemoved:fire(p7.currentlyGuidingProjectile.type, p7.currentlyGuidingProjectile.model)
        end
    end)

    local v28 = KnitClient.Controllers.ViewmodelController:addDisabler()

    v25:GiveTask(function() -- line: 235
        -- upvalues: v28 (copy), KnitClient (copy)
        KnitClient.Controllers.ViewmodelController:removeDisabler(v28)
    end)
    ClientSyncEvents.GuidedProjectileEnabling:fire(p8, p9)
    task.spawn(function() -- line: 239
        -- upvalues: p9 (copy), default2 (copy)
        default2.Client:Get("GuidedProjectileClientControlStateChanged"):SendToServer({
            newState = true,
            model = p9
        })
    end)

    return v25
end

self.launch = RuntimeLib.async(function(p11, p12) -- line: 247
    -- upvalues: RuntimeLib (copy), default (copy), make (copy), Workspace (copy), getItemMeta (copy)
    local v30 = RuntimeLib.await(p11.fireGuidedProjectile:CallServerAsync(p12))

    if not v30 then
        default.Warn("Server rejected request to launch guided projectile")

        return
    end

    local guidedProjectile = getItemMeta(p12).guidedProjectileSource.guidedProjectile
    local model, explodeTime = v30.model, v30.explodeTime

    model.AncestryChanged:Connect(function(_, p14) -- line: 254
        -- upvalues: p11 (copy), Workspace (copy)
        if not (if p14 == nil then p14 else p14:IsDescendantOf(Workspace)) then
            p11:destroyGuidedProjectile()
        end
    end)

    if not model.PrimaryPart then
        model:GetPropertyChangedSignal("PrimaryPart"):Wait()
    end

    local PrimaryPart = model.PrimaryPart
    local v31 = p11:setupGuidedProjectileMaid(guidedProjectile, model, explodeTime)
    local v33 = make("BodyForce", {
        Name = "AntiGravity",
        Force = Vector3.new(0, PrimaryPart.AssemblyMass * Workspace.Gravity, 0),
        Parent = PrimaryPart
    })
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.LookVector
    end

    if CurrentCamera == nil then
        CurrentCamera = Vector3.new(0, 1, 0)
    end

    p11.angleX = math.atan2(CurrentCamera.Z, -CurrentCamera.X) + 1.5707963267948966
    p11.angleY = 0

    local t9 = {
        enabled = true,
        disabling = false,
        maid = v31,
        type = guidedProjectile,
        model = model,
        explodeTime = explodeTime,
        forces = {
            antiGravity = v33
        }
    }
    local Descendants = model:GetDescendants()

    local function v35(p15) -- line: 297
        return p15:IsA("AudioPlayer")
    end

    local t10 = {}
    local n1 = 0

    for v36, v37 in Descendants do
        local _ = v36 - 1

        if v37:IsA("AudioPlayer") == true then
            n1 += 1
            t10[n1] = v37
        end
    end

    t9.audioPlayers = t10
    p11.currentlyGuidingProjectile = t9
end)

function self.handleConsoleInput(p16, p17) -- line: 316
    if p17.Position.Magnitude > 0.1 then
        p16.thumbstickPosition = p17.Position
    else
        p16.thumbstickPosition = nil
    end
end

function self.getCurrentGuidedProjectile(p18) -- line: 323
    return if p18.currentlyGuidingProjectile then {
        model = p18.currentlyGuidingProjectile.model,
        type = p18.currentlyGuidingProjectile.type,
        forces = p18.currentlyGuidingProjectile.forces,
        audioPlayers = p18.currentlyGuidingProjectile.audioPlayers,
        enabled = p18.currentlyGuidingProjectile.enabled,
        disabling = p18.currentlyGuidingProjectile.disabling
    } else nil
end

function self.enableGuidedProjectile(p19) -- line: 337
    -- upvalues: Workspace (copy)
    if not p19.currentlyGuidingProjectile or p19.currentlyGuidingProjectile.disabling then
        return
    end

    p19.currentlyGuidingProjectile.maid = p19:setupGuidedProjectileMaid(p19.currentlyGuidingProjectile.type, p19.currentlyGuidingProjectile.model, p19.currentlyGuidingProjectile.explodeTime)
    p19.currentlyGuidingProjectile.enabled = true
    p19.currentlyGuidingProjectile.forces.antiGravity.Force = Vector3.new(0, Workspace.Gravity * p19.currentlyGuidingProjectile.model.PrimaryPart.AssemblyMass, 0)
end

function self.disableGuidedProjectile(p20, p21) -- line: 344
    -- upvalues: ClientSyncEvents (copy), default2 (copy)
    local _task, v39

    if p20.currentlyGuidingProjectile and not p20.currentlyGuidingProjectile.disabling then
        p20.currentlyGuidingProjectile.disabling = true
        ClientSyncEvents.GuidedProjectileDisabling:fire(p20.currentlyGuidingProjectile.type, p20.currentlyGuidingProjectile.model)
        task.spawn(function() -- line: 348
            -- upvalues: p20 (copy), default2 (copy)
            default2.Client:Get("GuidedProjectileClientControlStateChanged"):SendToServer({
                newState = false,
                model = p20.currentlyGuidingProjectile.model
            })
        end)
        _task = task
        v39 = if p21 ~= nil then p21 else 0.1
        _task.delay(v39, function() -- line: 359
            -- upvalues: p20 (copy)
            if p20.currentlyGuidingProjectile then
                p20.currentlyGuidingProjectile.disabling = false
                p20.currentlyGuidingProjectile.maid:DoCleaning()
                p20.currentlyGuidingProjectile.enabled = false
                p20.currentlyGuidingProjectile.forces.antiGravity.Force = Vector3.new(0, 0, 0)
            end
        end)
    end
end

function self.destroyGuidedProjectile(p22) -- line: 369
    if p22.currentlyGuidingProjectile then
        p22.currentlyGuidingProjectile.maid:DoCleaning()

        if p22.currentlyGuidingProjectile.model then
            p22.currentlyGuidingProjectile.model:Destroy()
        end

        p22.currentlyGuidingProjectile = nil
    end
end

KnitClient.CreateController(self.new())

return nil
