-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, MobileButton, MobileTouchType = out.AudioCategory, out.DeviceUtil, out.MobileButton, out.MobileTouchType
local PressMode, RandomUtil, AudioManager = out.PressMode, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, HttpService, Players, RunService = services.ContextActionService, services.HttpService, services.Players, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FrostyStaffUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "frosty-gun", "frosty-gun-util").FrostyStaffUtil
local GrapplingHookFunctions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "grappling-hook", "grappling-hook-util").GrapplingHookFunctions
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local fadeCharacterForProjectileAim = RuntimeLib.import(script, script.Parent, "projectile-aim-transparency").fadeCharacterForProjectileAim
local ProjectileController = RuntimeLib.import(script, script.Parent, "projectile-controller").ProjectileController
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "ProjectileSourceController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.constructor(p1, ...) -- line: 55
    -- upvalues: Maid (copy), HttpService (copy), HandKnitController (copy), signal (copy)
    HandKnitController.constructor(p1, ...)
    p1.drawDurationUpdateSignal = signal.new()
    p1.maid = Maid.new()
    p1.uiMaid = Maid.new()
    p1.aimingMaid = Maid.new()
    p1.mobileConfirmMaid = Maid.new()
    p1.mobileConfirmRenderStepId = "projectile-mobile-confirm-" .. HttpService:GenerateGUID(false)
    p1.reloadingWeaponSet = {}
end

function self.KnitStart(p2) -- line: 65
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), SyncEventPriority (copy), ClientSyncEvents (copy), HandKnitController (copy), EntityUtil (copy), StatusEffectUtil (copy), Theme (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.HIGH):connect(function(p3) -- line: 67
        -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), EntityUtil (copy), StatusEffectUtil (copy), Theme (copy)
        if p3:isCancelled() then
            return nil
        end

        local v2 = EntityUtil:getLocalPlayerEntity()

        if not v2 or not p3.projectileSource.blockingStatusEffects then
            return nil
        end

        if StatusEffectUtil:hasAnyActive(v2:getInstance(), p3.projectileSource.blockingStatusEffects) then
            AudioManager:playAudio(Theme.sound.uiDisabled, {
                bus = BedWarsAudioBuses.MATCH_MUSIC
            })
            p3:setCancelled(true)
        end
    end)
end

function self.onEnable(p4, p5, p6) -- line: 86
    -- upvalues: Flamework (copy), MobileTouchType (copy), KnitClient (copy), ContextActionService (copy), HttpService (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), GameAnimationUtil (copy), getItemMeta (copy), Setting (copy), SharedSyncEvents (copy)
    p4.maid:DoCleaning()

    local v3 = getItemMeta(p5.itemType)
    local sword = v3.sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if sword then
        p4:setupChargedSwordTargeting(p5, p6)
    end

    local projectileSource = v3.projectileSource

    if projectileSource ~= nil then
        projectileSource = projectileSource.thirdPerson

        if projectileSource ~= nil then
            projectileSource = projectileSource.idleAnimation
        end
    end

    if projectileSource ~= 0 and projectileSource == projectileSource and projectileSource then
        local projectileSource2 = projectileSource

        p4:setupYield(function() -- line: 105
            -- upvalues: p4 (copy), projectileSource2 (copy), Players (copy), GameAnimationUtil (copy)
            local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, projectileSource2)

            p4.maid:GiveTask(function() -- line: 107
                -- upvalues: v4 (copy)
                if v4 ~= nil then
                    v4:Stop()
                end
            end)

            return function() -- line: 113
                -- upvalues: v4 (copy)
                if v4 then
                    v4:Stop()
                end
            end
        end)
    end

    p4.maid:GiveTask(ClientSyncEvents.SettingChanged:connect(function(p7) -- line: 120
        -- upvalues: p4 (copy), p6 (copy), Setting (copy)
        if p7.setting ~= Setting.MOBILE_PROJECTILE_BUTTON or not p4:isEnabled() then
            return nil
        end

        if p7.value == true then
            p4:displayMobileButton(p6)
        else
            p4.uiMaid:DoCleaning()
        end
    end))

    local v5 = p4:getProjectileSource(p5)
    local v6 = p4:getCooldownId(v5, p5.itemType)

    if p4.reloadingWeaponSet[p5.itemType] ~= nil then
        local fireDelaySec = v5.fireDelaySec
        local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(fireDelaySec).cooldown
        local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController")
        local t4

        if v5.cooldownBar then
            t4 = {}

            local cooldownBar = v5.cooldownBar

            if cooldownBar ~= nil then
                cooldownBar = cooldownBar.colorGradient
            end

            t4.colorGradient = cooldownBar

            local cooldownBar2 = v5.cooldownBar

            if cooldownBar2 ~= nil then
                cooldownBar2 = cooldownBar2.title
            end

            t4.title = cooldownBar2
        end

        v7:setOnCooldown(v6, cooldown, {
            cooldownBar = t4
        })
        task.spawn(function() -- line: 168
            -- upvalues: p4 (copy), p6 (copy)
            p4:onStartReload(p6)
        end)
    end

    local v8 = "projectile-source-" .. HttpService:GenerateGUID(false)

    p4.maid:GiveTask(p4.aimingMaid)

    local v9

    SharedSyncEvents.HookFunctionSwapEvent:connect(function(p8) -- line: 175
        -- upvalues: p4 (copy)
        p4.hookStatus = p8.hookFunction
    end)
    p4:displayMobileButton(p6)

    local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v8,
        boundFunction = function(_, p10, p11) -- boundFunction | line: 182
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), v6 (copy), v9 (ref), Flamework (copy), RunService (copy)
            if p10 == Enum.UserInputState.Begin then
                if p4.projectileHandler or not p4:canLaunch() then
                    return nil
                end

                if p11.UserInputType == Enum.UserInputType.Touch then
                    v9 = p11
                end

                local function v11() -- line: 193
                    -- upvalues: p11 (copy), p4 (copy), p5 (copy), p6 (copy), RunService (copy)
                    if p4.projectileHandler or not p6() or not p4:canLaunch() or p11.UserInputState == Enum.UserInputState.End or p11.UserInputState == Enum.UserInputState.Cancel then
                        return nil
                    end

                    if p11.UserInputType == Enum.UserInputType.Touch then
                        local n1 = 0

                        p4.mobileConfirmMaid:DoCleaning()
                        RunService:BindToRenderStep(p4.mobileConfirmRenderStepId, 250, function(p12) -- line: 210
                            -- upvalues: n1 (ref), p11 (copy), p4 (copy), p5 (copy), p6 (copy)
                            n1 += p12

                            if not (n1 >= 0.3) then
                                return
                            end

                            p4.mobileConfirmMaid:DoCleaning()

                            if p4.projectileHandler or not p6() or not p4:canLaunch() or p11.UserInputState == Enum.UserInputState.End or p11.UserInputState == Enum.UserInputState.Cancel then
                                return nil
                            end

                            p4:beginHolding(p5, p11, p4.aimingMaid, false)
                        end)
                        p4.mobileConfirmMaid:GiveTask(function() -- line: 220
                            -- upvalues: p4 (copy), RunService (copy)
                            RunService:UnbindFromRenderStep(p4.mobileConfirmRenderStepId)
                        end)

                        return nil
                    end

                    p4:beginHolding(p5, nil, p4.aimingMaid, false)
                end

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(v6) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(v6, "callback", function() -- line: 228
                        -- upvalues: v11 (copy)
                        v11()
                    end)

                    return nil
                end

                v11()
            elseif p10 == Enum.UserInputState.End then
                if v9 and p11 ~= v9 then
                    return nil
                end

                v9 = nil
                p4:releaseChargeInput(p4.aimingMaid, p6, p11)
            end

            return Enum.ContextActionResult.Pass
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        },
        priority = Enum.ContextActionPriority.Medium.Value
    })

    p4.maid:GiveTask(v12)
    p4.maid:GiveTask(UserInputService.TouchMoved:Connect(function(p13, _) -- line: 249
        -- upvalues: p4 (copy), v9 (ref), Players (copy)
        if p13 ~= v9 then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")

            if Character ~= nil then
                Character = Character.MoveDirection
            end
        end

        if Character ~= nil and Character ~= Vector3.new() then
            p4.mobileConfirmMaid:DoCleaning()
        end
    end))
    p4.maid:GiveTask(function() -- line: 265
        -- upvalues: p4 (copy), v8 (copy), v9 (ref), KnitClient (copy), ContextActionService (copy)
        ContextActionService:UnbindAction(v8)
        KnitClient.Controllers.ProjectileController:disableTargeting()
        p4.projectileHandler = nil
        p4.mobileConfirmMaid:DoCleaning()
        v9 = nil
    end)
end

function self.setupChargedSwordTargeting(p15, p16, p17) -- line: 273
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ChargeState (copy), fadeCharacterForProjectileAim (copy), ProjectileController (copy)
    p15.maid:GiveTask(ClientSyncEvents.SwordCharge:connect(function(p18) -- line: 274
        -- upvalues: p15 (copy), p16 (copy), p17 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), ChargeState (copy), fadeCharacterForProjectileAim (copy), ProjectileController (copy)
        if p18.itemType ~= p16.itemType or p18:isCancelled() then
            return nil
        end

        local SwordChargeController = KnitClient.Controllers.SwordChargeController

        if p18.chargeState == ChargeState.Charging then
            task.defer(function() -- line: 280
                -- upvalues: p18 (copy), SwordChargeController (copy), p15 (copy), p16 (copy), p17 (copy), DeviceUtil (copy), Players (copy), fadeCharacterForProjectileAim (copy)
                if not p17() or p18:isCancelled() or not SwordChargeController:isWeaponCharging(p16.itemType) or p15.projectileHandler or not p15:canLaunch() then
                    return nil
                end

                local v13 = DeviceUtil.isMobileControls()

                if not p15:beginHolding(p16, nil, p15.aimingMaid, v13) then
                    return nil
                end

                local Character = Players.LocalPlayer.Character

                if v13 and Character then
                    p15.aimingMaid:GiveTask(fadeCharacterForProjectileAim(Character))
                end
            end)
        elseif p18.chargeState == ChargeState.Idle then
            local projectileHandler = p15.projectileHandler

            if not projectileHandler then
                return nil
            end

            p15.aimingMaid:DoCleaning()
            ProjectileController:disableTargeting(projectileHandler.targetingId)
            task.defer(function() -- line: 300
                -- upvalues: projectileHandler (copy), p15 (copy), p17 (copy)
                if p17() and p15.projectileHandler == projectileHandler then
                    p15:clearProjectileHandler()
                end
            end)
        end
    end))
end

function self.beginHolding(p19, p20, p21, p22, p23) -- line: 308
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), GrapplingHookFunctions (copy), InventoryUtil (copy), getItemMeta (copy), ProjectileMeta (copy), ProjectileController (copy)
    local v14 = getItemMeta(p20.itemType)
    local sword = v14.sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if sword and KnitClient.Controllers.SwordController:getRemainingCastingTime() > 0 then
        return false
    end

    local projectileSource = v14.projectileSource

    if projectileSource ~= nil then
        projectileSource = projectileSource.ammoItemTypes
    end

    if projectileSource and not p19:getAmmoType(p20.itemType) or ClientSyncEvents.BeginProjectileTargeting:fire(p20, p21):isCancelled() then
        return false
    end

    local v15 = p19:getProjectileSource(p20)
    local v16 = p19:getAmmoType(p20.itemType)

    if v15.waitForHit and p19.hookStatus ~= GrapplingHookFunctions.HOOK_CHAMBERED then
        return false
    end

    local projectileSource2 = v14.projectileSource

    if projectileSource2 ~= nil then
        projectileSource2 = projectileSource2.ammoItemTypes
    end

    if (projectileSource2 ~= nil or v16 ~= nil) and (v16 == nil or not InventoryUtil.hasEnough(Players.LocalPlayer, v16, 1)) then
        return false
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if Character then
        local v17 = false
        local v18 = false
        local v19 = false
        local v20 = false

        if EntityUtil:getEntity(Players.LocalPlayer) then
            v17 = true
        else
            v20 = true
        end

        local walkSpeedMultiplier

        if v17 then
            p19:onStartCharging()
            p22:GiveTask(function() -- line: 369
                -- upvalues: p19 (copy)
                return p19:onStopCharging()
            end)
            walkSpeedMultiplier = v15.walkSpeedMultiplier

            if walkSpeedMultiplier == 0 then
                v20 = false
            else
                v18 = true
            end
        end

        v17 = false

        if v18 then
            if walkSpeedMultiplier == walkSpeedMultiplier then
                v17 = true
            else
                v20 = false
            end
        end

        v18 = false

        if v17 then
            if walkSpeedMultiplier then
                v18 = true
            else
                v20 = false
            end
        end

        v17 = false

        local v21, v22

        if v18 then
            v21 = ProjectileMeta[v15.projectileType(v16)]

            if v21 ~= nil then
                v17 = true
            else
                v22 = v21
                v19 = true
            end
        end

        v18 = false

        if v17 then
            v22 = v21.getProjectileOverridesFunction
            v19 = true
        end

        v17 = false

        if v19 then
            if v22 then
                v18 = true
            else
                v17 = true
            end
        end

        v19 = false

        if v17 then
            v19 = true
        end

        v17 = false

        local v23

        if v18 then
            v23 = v21.getProjectileOverridesFunction(Players.LocalPlayer)
            v19 = true
        end

        v18 = false

        local v24

        if v19 then
            if v23 then
                v18 = true
            else
                v24 = v23
                v17 = true
            end
        end

        v19 = false

        if v18 then
            v24 = v23.walkSpeedMultiplierOverride
            v17 = true
        end

        v18 = false

        if v17 then
            if v24 == 0 then
                v19 = true
            else
                v18 = true
            end
        end

        v17 = false

        if v18 then
            if v24 == v24 then
                v17 = true
            else
                v19 = true
            end
        end

        v18 = false

        if v17 then
            if v24 then
                v18 = true
            else
                v19 = true
            end
        end

        v17 = false

        if v19 then
            v20 = false
            p22:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = v15.walkSpeedMultiplier
            }))
        end

        v19 = false

        if v18 then
            if v23.walkSpeedMultiplierOverride == 1 then
                v19 = true
            else
                v17 = true
            end
        end

        v18 = false

        local v25

        if v17 then
            v25 = true
            v18 = true
        end

        if v19 then
            v25 = false
            v18 = true
        end

        if v18 then
            v20 = false
            p22:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = v23.walkSpeedMultiplierOverride,
                blockSprint = v25
            }))
        end

        if v20 then
            return false
        end

        if v15.chargeBeginSound then
            local v26 = AudioManager:playAudio(RandomUtil.fromList(unpack(v15.chargeBeginSound)), {
                category = AudioCategory.GAMEPLAY
            })

            if v26 then
                p22:GiveTask(v26)
            end
        end

        local v27 = p23 and ProjectileMeta[v15.projectileType(v16)].useDirectAim
        local itemType = p20.itemType
        local v28 = v15.projectileType(v16)
        local minStrengthScalar = v15.minStrengthScalar

        if minStrengthScalar == nil then
            minStrengthScalar = 1
        end

        local t6 = {
            initialVelocityMultiplier = minStrengthScalar
        }
        local CurrentCamera, v29

        if not p23 or v27 then
            v29 = true
        else
            CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.ViewportSize / 2 - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y / 2)
            end

            v29 = false
        end

        t6.lockedAimPoint = if v29 then nil else CurrentCamera
        t6.startAtCenterOfCamera = if v27 then true else nil

        local sword = v14.sword

        if sword ~= nil then
            sword = sword.chargedAttack
        end

        t6.displayBeamDelay = if sword then 0.25 else nil

        local v30 = ProjectileController:enableTargeting(itemType, v28, v15, p21, t6)

        p19.projectileHandler = v30
        p19.projectileHandler.projectileSourceController = p19
        p19.projectileHandler.player = Players.LocalPlayer

        local sword2 = v14.sword

        if sword2 ~= nil then
            sword2 = sword2.chargedAttack
        end

        if sword2 then
            if DeviceUtil.isMobileControls() then
                KnitClient.Controllers.SwordChargeController:startCharging(p20.itemType)
            end

            task.delay(0.25, function() -- line: 451
                -- upvalues: p19 (copy), p20 (copy), v30 (copy), KnitClient (copy)
                if p19.projectileHandler == v30 and not KnitClient.Controllers.SwordChargeController:isWeaponCharging(p20.itemType) then
                    KnitClient.Controllers.ProjectileController:disableTargeting()
                end
            end)
        end

        local maxStrengthChargeSec = v15.maxStrengthChargeSec

        if maxStrengthChargeSec ~= 0 and maxStrengthChargeSec == maxStrengthChargeSec and maxStrengthChargeSec then
            local maxStrengthChargeSec = v15.maxStrengthChargeSec
            local maxChargeTime = ClientSyncEvents.ProjectileMaxChargeTimeModifierCheck:fire(maxStrengthChargeSec).maxChargeTime
            local v31 = true

            p19.maid:GiveTask(function() -- line: 462
                -- upvalues: v31 (ref)
                v31 = false
            end)
            RuntimeLib.Promise.defer(function() -- line: 465
                -- upvalues: p19 (copy), p20 (copy), v15 (copy), v30 (copy), maxChargeTime (copy), v31 (ref), RunService (copy), ClientSyncEvents (copy)
                v30.drawDurationSeconds = 0

                local v32 = false

                while v31 and v30 == p19.projectileHandler do
                    v30.drawDurationSeconds += RunService.RenderStepped:Wait()
                    p19.drawDurationUpdateSignal:Fire(v30.drawDurationSeconds)

                    local v34 = math.min(1, v30.drawDurationSeconds / maxChargeTime)
                    local v35 = 1 - v34
                    local minStrengthScalar = v15.minStrengthScalar

                    if minStrengthScalar == nil then
                        minStrengthScalar = 0.5
                    end

                    v30.velocityMultiplier = v34 + v35 * minStrengthScalar

                    if not v32 and v34 >= 1 then
                        ClientSyncEvents.ProjectileMaxCharged:fire(p20.itemType)
                        v32 = true
                        p19:onMaxCharge()
                    end
                end
            end)
        else
            p19:onMaxCharge()
        end
    end

    return true
end

function self.fireWithCurrentData(p24, p25, p26) -- line: 491
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), ClientSyncEvents (copy), getItemMeta (copy)
    if not p24:canLaunch() then
        return nil
    end

    if p24.bufferPromise then
        p24.bufferPromise:cancel()
        p24.bufferPromise = nil
    end

    p24.aimingMaid:DoCleaning()

    if p24.projectileHandler then
        local v36 = p24:getHandItem()

        if not v36 then
            return nil
        end

        local v37 = p24:getProjectileSource(v36)
        local v38 = p24:getAmmoType(v36.itemType)

        if p24:onLaunch(p26) == false or not p26() then
            return nil
        end

        if ClientSyncEvents.ProjectileTargetingEnded:fire(v36, p25):isCancelled() then
            return false
        end

        local v39 = getItemMeta(v36.itemType)
        local sword = v39.sword

        if sword ~= nil then
            sword = sword.chargedAttack
        end

        if sword and DeviceUtil.isMobileControls() then
            KnitClient.Controllers.SwordChargeController:stopCharging(v36.itemType)
        end

        local sword2 = v39.sword

        if sword2 ~= nil then
            sword2 = sword2.chargedAttack
        end

        if sword2 and v39.projectileSource then
            p24:clearProjectileHandler()

            return nil
        end

        KnitClient.Controllers.ProjectileController:launchProjectile(v36.itemType, v38, p24.projectileHandler, v36.tool, v37)

        local fireDelaySec = v37.fireDelaySec
        local cooldown = ClientSyncEvents.ProjectileCooldownModifierCheck:fire(fireDelaySec).cooldown
        local v40 = p24:getProjectileOverrides()

        if v40 then
            local cooldownOverride = v40.cooldownOverride

            if cooldownOverride ~= 0 and cooldownOverride == cooldownOverride and cooldownOverride then
                cooldown = v40.cooldownOverride
            end
        end

        local v41 = p24:getCooldownId(v37, v36.itemType)
        local v42 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController")
        local t8

        if v37.cooldownBar then
            t8 = {}

            local cooldownBar = v37.cooldownBar

            if cooldownBar ~= nil then
                cooldownBar = cooldownBar.colorGradient
            end

            t8.colorGradient = cooldownBar

            local cooldownBar2 = v37.cooldownBar

            if cooldownBar2 ~= nil then
                cooldownBar2 = cooldownBar2.title
            end

            t8.title = cooldownBar2
        end

        v42:setOnCooldown(v41, cooldown, {
            cooldownBar = t8
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(v41, "reloading_clear", function() -- line: 577
            -- upvalues: p24 (copy), v36 (copy)
            p24.reloadingWeaponSet[v36.itemType] = nil
        end)

        if v37.activeReload == true then
            p24.reloadingWeaponSet[v36.itemType] = true
        end

        task.spawn(function() -- line: 587
            -- upvalues: p24 (copy), p26 (copy)
            p24:onStartReload(p26)
        end)
    end
end

function self.releaseChargeInput(p27, p28, p29, p30) -- line: 592
    -- upvalues: Flamework (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ClientSyncEvents (copy), getItemMeta (copy)
    if not p27:canLaunch() then
        return nil
    end

    if p27.bufferPromise then
        p27.bufferPromise:cancel()
        p27.bufferPromise = nil
    end

    p27.mobileConfirmMaid:DoCleaning()
    p28:DoCleaning()

    if p27.projectileHandler then
        local v43 = p27:getHandItem()

        if not v43 then
            return nil
        end

        local v44 = p27:getProjectileSource(v43)
        local v45 = p27:getAmmoType(v43.itemType)

        if p27:onLaunch(p29) == false or not p29() then
            return nil
        end

        if ClientSyncEvents.ProjectileTargetingEnded:fire(v43, p30):isCancelled() then
            return false
        end

        local v46 = getItemMeta(v43.itemType)
        local sword = v46.sword

        if sword ~= nil then
            sword = sword.chargedAttack
        end

        if sword and DeviceUtil.isMobileControls() then
            KnitClient.Controllers.SwordChargeController:stopCharging(v43.itemType)
        end

        local sword2 = v46.sword

        if sword2 ~= nil then
            sword2 = sword2.chargedAttack
        end

        if sword2 and v46.projectileSource then
            p27:clearProjectileHandler()

            return nil
        end

        KnitClient.Controllers.ProjectileController:launchProjectile(v43.itemType, v45, p27.projectileHandler, v43.tool, v44)

        local fireDelaySec = v44.fireDelaySec
        local cooldown = ClientSyncEvents.ProjectileCooldownModifierCheck:fire(fireDelaySec).cooldown
        local v47 = p27:getProjectileOverrides()

        if v47 then
            local cooldownOverride = v47.cooldownOverride

            if cooldownOverride ~= 0 and cooldownOverride == cooldownOverride and cooldownOverride then
                cooldown = v47.cooldownOverride
            end
        end

        local v48 = p27:getCooldownId(v44, v43.itemType)
        local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController")
        local t10

        if v44.cooldownBar then
            t10 = {}

            local cooldownBar = v44.cooldownBar

            if cooldownBar ~= nil then
                cooldownBar = cooldownBar.colorGradient
            end

            t10.colorGradient = cooldownBar

            local cooldownBar2 = v44.cooldownBar

            if cooldownBar2 ~= nil then
                cooldownBar2 = cooldownBar2.title
            end

            t10.title = cooldownBar2
        end

        v49:setOnCooldown(v48, cooldown, {
            cooldownBar = t10
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(v48, "reloading_clear", function() -- line: 679
            -- upvalues: p27 (copy), v43 (copy)
            p27.reloadingWeaponSet[v43.itemType] = nil
        end)

        if v44.activeReload == true then
            p27.reloadingWeaponSet[v43.itemType] = true
        end

        task.spawn(function() -- line: 689
            -- upvalues: p27 (copy), p29 (copy)
            p27:onStartReload(p29)
        end)

        local reload = v44.reload

        if reload ~= nil then
            reload = reload.reloadSound
        end

        if reload then
            local v50 = AudioManager:playAudio(RandomUtil.fromList(unpack(reload)), {
                category = AudioCategory.GAMEPLAY
            })

            if v50 then
                p27.maid:GiveTask(v50)
            end
        end
    end

    KnitClient.Controllers.ProjectileController:disableTargeting()
    p27.projectileHandler = nil
end

function self.onDisable(p31) -- line: 709
    p31.maid:DoCleaning()
    p31.uiMaid:DoCleaning()
end

function self.onMaxCharge(_) -- line: 713
end

function self.canLaunch(_) -- line: 715
    return true
end

function self.getProjectileSource(_, p35) -- line: 718
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p35.itemType).projectileSource
end

function self.getAmmoType(_, p37) -- line: 721
    -- upvalues: ClientStore (copy), getItemMeta (copy)
    local projectileSource = getItemMeta(p37).projectileSource

    if projectileSource ~= nil then
        projectileSource = projectileSource.ammoItemTypes
    end

    if projectileSource then
        local hotbar = ClientStore:getState().Inventory.observedInventory.hotbar

        for _, v51 in projectileSource do
            ({})[1] = v51

            local v52

            for v53, v54 in hotbar do
                local _ = v53 - 1
                local item = v54.item

                if item ~= nil then
                    item = item.itemType
                end

                if item == v51 == true then
                    v52 = v54
                    break
                end

                v52 = nil
            end

            if v52 then
                return v51
            end
        end

        local inventory = ClientStore:getState().Inventory.observedInventory.inventory

        for _, v55 in projectileSource do
            local items = inventory.items;

            ({})[1] = v55

            local v56

            for v57, v58 in items do
                local _ = v57 - 1

                if v58.itemType == v55 == true then
                    v56 = v58
                    break
                end

                v56 = nil
            end

            if v56 then
                return v55
            end
        end
    end

    return nil
end

function self.displayMobileButton(p38, p39) -- line: 778
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), PressMode (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), FrostyStaffUtil (copy), BedwarsImageId (copy), ItemType (copy), Setting (copy), fadeCharacterForProjectileAim (copy)
    local v59 = p38:getHandItem()

    if not v59 then
        return nil
    end

    local v60 = p38:getCooldownId(p38:getProjectileSource(v59), v59.itemType)

    if KnitClient.Controllers.SettingsController:getSetting(Setting.MOBILE_PROJECTILE_BUTTON) and DeviceUtil.isMobileControls() then
        p38:setupYield(function() -- line: 787
            -- upvalues: p38 (copy), p39 (copy), v59 (copy), v60 (copy), Flamework (copy), default (copy), MobileButton (copy), PressMode (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), FrostyStaffUtil (copy), BedwarsImageId (copy), ItemType (copy), fadeCharacterForProjectileAim (copy)
            KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

            local v61 = Maid.new()
            local v62 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v62 then
                local v63 = nil

                local function v64(p40) -- line: 798
                    -- upvalues: v61 (copy), v63 (ref), p38 (copy)
                    if v63 ~= p40 then
                        return nil
                    end

                    v63 = nil
                    v61:DoCleaning()
                    p38.mobileConfirmMaid:DoCleaning()
                    p38.aimingMaid:DoCleaning()
                    p38:clearProjectileHandler()
                end

                local v67 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = BedwarsImageId.BOW_MOBILE,
                        Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("FireProjectile"),
                        Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("FireProjectile"),
                        PressMode = PressMode.FREE_MOVING_HOLD,
                        OnPressDown = function(p41) -- OnPressDown | line: 816
                            -- upvalues: v61 (copy), v63 (ref), p38 (copy), p39 (copy), v59 (copy), v60 (copy), Flamework (copy), KnitClient (copy), Players (copy), FrostyStaffUtil (copy), ItemType (copy), fadeCharacterForProjectileAim (copy)
                            if p38.projectileHandler then
                                return nil
                            end

                            v63 = p41

                            local function v65() -- line: 821
                                -- upvalues: p41 (copy), v61 (copy), v63 (ref), p38 (copy), p39 (copy), v59 (copy), KnitClient (copy), Players (copy), FrostyStaffUtil (copy), ItemType (copy), fadeCharacterForProjectileAim (copy)
                                if p38.projectileHandler
                                    or v63 ~= p41
                                    or p41.UserInputState == Enum.UserInputState.End
                                    or p41.UserInputState == Enum.UserInputState.Cancel
                                    or not p39()
                                    or not p38:canLaunch() then
                                    return nil
                                end

                                if FrostyStaffUtil:isFrostyStaff(v59.itemType) and KnitClient.Controllers.FrostyGunController:canSpray() then
                                    KnitClient.Controllers.FrostyGunController:beginSprayHolding(true)
                                end

                                if v59.itemType == ItemType.AQUA_47 then
                                    KnitClient.Controllers.RapidWaterGunController:beginHolding(true)
                                end

                                if not p38:beginHolding(v59, nil, p38.aimingMaid, true) then
                                    return nil
                                end

                                v61:DoCleaning()

                                local Character = Players.LocalPlayer.Character

                                if not Character then
                                    return
                                end

                                local v66 = fadeCharacterForProjectileAim(Character)

                                v61:GiveTask(v66)
                                p38.aimingMaid:GiveTask(v66)
                            end

                            if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(v60) then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(v60, "callback", function() -- line: 850
                                    -- upvalues: v65 (copy)
                                    v65()
                                end)

                                return nil
                            end

                            v65()
                        end,
                        OnPressUp = function(p42) -- OnPressUp | line: 857
                            -- upvalues: v61 (copy), v63 (ref), p38 (copy), p39 (copy)
                            if v63 ~= p42 then
                                return nil
                            end

                            v63 = nil
                            v61:DoCleaning()
                            p38:releaseChargeInput(p38.aimingMaid, p39, p42)
                        end,
                        OnPressCancel = v64
                    })
                }), v62)

                p38.uiMaid:GiveTask(v61)
                p38.uiMaid:GiveTask(function() -- line: 869
                    -- upvalues: v61 (copy), v63 (ref), v67 (copy), p38 (copy), src (copy)
                    if v63 and v63 == v63 then
                        v63 = nil
                        v61:DoCleaning()
                        p38.mobileConfirmMaid:DoCleaning()
                        p38.aimingMaid:DoCleaning()
                        p38:clearProjectileHandler()
                    end

                    src.unmount(v67)
                end)

                return function() -- line: 875
                    -- upvalues: v61 (copy), p38 (copy)
                    v61:DoCleaning()
                    p38.uiMaid:DoCleaning()
                end
            end

            default.Warn("[ProjectileSourceController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 793
                -- upvalues: v61 (copy)
                return v61:DoCleaning()
            end
        end)
    end
end

function self.getProjectileHandler(p43) -- line: 882
    return p43.projectileHandler
end

function self.clearProjectileHandler(p44) -- line: 885
    -- upvalues: KnitClient (copy)
    p44.aimingMaid:DoCleaning()

    local ProjectileController = KnitClient.Controllers.ProjectileController
    local projectileHandler = p44.projectileHandler

    if projectileHandler ~= nil then
        projectileHandler = projectileHandler.targetingId
    end

    ProjectileController:disableTargeting(projectileHandler)
    p44.projectileHandler = nil
end

function self.getCooldownId(_, p46, p47) -- line: 895
    return p46.cooldownId or p47 .. "-proj-source"
end

function self.getProjectileOverrides(_) -- line: 898
    return {}
end

return {
    ProjectileSourceController = self
}
