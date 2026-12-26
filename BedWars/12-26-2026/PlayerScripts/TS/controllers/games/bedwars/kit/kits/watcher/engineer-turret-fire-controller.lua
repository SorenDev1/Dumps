-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HapticService, Players, RunService = services.CollectionService, services.HapticService, services.Players, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local getProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getProjectileTypeByEncoding
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "CameraTurretFireController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CameraTurretFireController"
    p1.mouseDown = false
    p1.nextAllowedShot = -1
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), ClientStore (copy), TurretId (copy), getProjectileTypeByEncoding (copy), BedwarsKitSkinMeta (copy), ItemType (copy), default (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal(TurretId.VULCAN_TURRET):Connect(function(p3) -- line: 52
        -- upvalues: BlockEngine (copy), KnitClient (copy), Players (copy), ItemType (copy), default (copy)
        if p3.Name ~= ItemType.CAMERA_TURRET or p3:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return nil
        end

        KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "TakeBackPrompt",
            HoldDuration = 0.25,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Take Back",
            ObjectText = "Camera Turret",
            Parent = p3
        }).Triggered:Connect(function(p4) -- line: 69
            -- upvalues: p3 (copy), BlockEngine (copy), Players (copy), default (copy)
            if p4 ~= Players.LocalPlayer or not p3:IsDescendantOf(game) then
                return nil
            end

            default.Client:Get("TakeBackCameraTurret"):SendToServer({
                turretBlockPos = BlockEngine:getBlockPosition(p3.Position)
            })
        end)
    end)
    CollectionService:GetInstanceAddedSignal(TurretId.VULCAN_TURRET):Connect(function(p5) -- line: 81
        -- upvalues: GameQueryUtil (copy)
        p5:SetAttribute("ProjectilesIgnore", true)

        for _, descendant in p5:GetDescendants() do
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p6) -- line: 87
        -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
        if p6.projectileType ~= "turretBullet" and p6.projectileType ~= "turretArtilleryBullet" or not p6.shooter then
            return nil
        end

        local vulcan = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p6.shooter)].vulcan

        if vulcan ~= nil then
            vulcan = vulcan.projectileColor
        end

        if not vulcan then
            return nil
        end

        local Handle = p6.projectile:FindFirstChild("Handle")

        if Handle then
            Handle.Color = vulcan
        end
    end)
    ClientStore.changed:connect(function(p7, p8) -- line: 109
        -- upvalues: p2 (copy), CollectionService (copy), RunService (copy), UserInputService (copy), TurretId (copy)
        local selectedTurret = p7.Game.selectedTurret

        if selectedTurret == p8.Game.selectedTurret then
            return nil
        end

        p2.maid:DoCleaning()

        local v4 = selectedTurret == nil

        if not v4 then
            local Tags = CollectionService:GetTags(selectedTurret)
            local VULCAN_TURRET = TurretId.VULCAN_TURRET

            v4 = table.find(Tags, VULCAN_TURRET) == nil
        end

        if v4 then
            p2.mouseDown = false

            return nil
        end

        p2.maid:GiveTask(UserInputService.InputBegan:Connect(function(p9, p10) -- line: 126
            -- upvalues: p2 (copy)
            if not p10 and p2:isAcceptableInput(p9) and p9.UserInputState == Enum.UserInputState.Begin then
                p2.mouseDown = true
            end
        end))
        p2.maid:GiveTask(UserInputService.InputEnded:Connect(function(p11, p12) -- line: 131
            -- upvalues: p2 (copy)
            if not p12 and p2:isAcceptableInput(p11) and p11.UserInputState == Enum.UserInputState.End then
                p2.mouseDown = false
            end
        end))
        p2.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 136
            -- upvalues: selectedTurret (copy), p2 (copy)
            if p2.mouseDown == true then
                p2:fire(selectedTurret)
            end
        end))
        p2.maid:GiveTask(UserInputService.TouchTapInWorld:Connect(function(_, p14) -- line: 141
            -- upvalues: selectedTurret (copy), p2 (copy)
            if not p14 then
                p2:fire(selectedTurret)
            end
        end))
    end)
    EntityDamageEventZap.On(function(p15, _, _, _, _, _, _, p22, _, _, _, _, _, _) -- line: 147
        -- upvalues: KnitClient (copy), Maid (copy), Players (copy), getProjectileTypeByEncoding (copy)
        local v5 = if p22 == nil then p22 else p22.projectileData
        local v6 = true

        if v5 then
            local v7 = getProjectileTypeByEncoding(p22.projectileData.projectileType)

            v6 = v7 ~= "turretBullet" and v7 ~= "turretArtilleryBullet"
        end

        if not v6 and p15 == Players.LocalPlayer.Character then
            local v8 = Maid.new()

            v8:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0.5
            }))
            task.delay(0.1, function() -- line: 160
                -- upvalues: v8 (copy)
                v8:DoCleaning()
            end)
        end
    end)
end

function self.isAcceptableInput(_, p30) -- line: 168
    -- upvalues: KnitClient2 (copy)
    local v9 = KnitClient2.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v9 ~= nil then
        keyboard = v9.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v9
    end

    local v10 = keyboard or Enum.UserInputType.MouseButton1

    if v9 ~= nil then
        v9 = v9.gamepad

        if v9 ~= nil then
            v9 = v9.controlActions.Attack
        end
    end

    local v11 = v9 or Enum.KeyCode.ButtonR2

    return p30.UserInputType == v10 or p30.KeyCode == v10 or p30.UserInputType == Enum.UserInputType.Touch or p30.KeyCode == v11
end

function self.fire(p31, p32) -- line: 212
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), KnitClient2 (copy), HapticService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), ProjectileHandler (copy), getItemMeta (copy), ItemType (copy), ProjectileMeta (copy)
    if not p32:FindFirstChild("Head") then
        return nil
    end

    local block = getItemMeta(p32.Name).block

    if block ~= nil then
        block = block.projectileSource
    end

    if not block or time() < p31.nextAllowedShot then
        return nil
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local fireDelaySec = block.fireDelaySec
    local cooldown = ClientSyncEvents.ProjectileCooldownModifierCheck:fire(fireDelaySec).cooldown

    p31.nextAllowedShot = time() + cooldown

    local BulletOrigin = p32.Head.BulletOrigin
    local turretBullet = ProjectileMeta.turretBullet
    local launchVelocity = turretBullet.launchVelocity

    if launchVelocity == nil then
        launchVelocity = 100
    end

    local lifetimeSec = turretBullet.lifetimeSec

    if lifetimeSec == nil then
        lifetimeSec = 3
    end

    local v12 = launchVelocity * lifetimeSec
    local v13 = CurrentCamera.CFrame.LookVector * v12
    local v14 = RaycastParams.new()
    local t4 = {
        p32
    }

    if Players.LocalPlayer.Character then
        table.insert(t4, Players.LocalPlayer.Character)
    end

    v14.FilterType = Enum.RaycastFilterType.Exclude
    v14.FilterDescendantsInstances = t4

    local v15 = GameQueryUtil:raycast(CurrentCamera.CFrame.Position, v13, v14)
    local v16 = if v15 ~= nil and (v15.Position - BulletOrigin.WorldPosition):Dot(CurrentCamera.CFrame.LookVector) > 0 then v15.Position else CurrentCamera.CFrame.Position + v13
    local v17 = ProjectileHandler.new(1, 1, "turretBullet", nil, v16, (Vector3.new(0, 0, 0)))

    KnitClient2.Controllers.ProjectileController:launchProjectile(ItemType.CAMERA_TURRET, nil, v17, p32, block)

    local ShootParticles1, ShootParticles2 = BulletOrigin.ShootParticles1, BulletOrigin.ShootParticles2

    if ShootParticles1 then
        ShootParticles1:Emit(1)
    end

    if ShootParticles2 then
        ShootParticles2:Emit(2)
    end

    if HapticService:IsVibrationSupported(Enum.UserInputType.Gamepad1) then
        local hapticCancelPromise = p31.hapticCancelPromise

        if hapticCancelPromise ~= nil then
            hapticCancelPromise:cancel()
        end

        local v18 = if HapticService:IsMotorSupported(Enum.UserInputType.Gamepad1, Enum.VibrationMotor.RightTrigger) then Enum.VibrationMotor.RightTrigger else Enum.VibrationMotor.Small

        HapticService:SetMotor(Enum.UserInputType.Gamepad1, v18, 1)
        p31.hapticCancelPromise = RuntimeLib.Promise.defer(function(_, _, p35) -- line: 282
            -- upvalues: v18 (copy), HapticService (copy)
            local v19 = false

            p35(function() -- line: 284
                -- upvalues: v19 (ref)
                v19 = true
            end)
            task.wait(0.1)

            if v19 then
                return nil
            end

            HapticService:SetMotor(Enum.UserInputType.Gamepad1, v18, 0)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
