-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ClickHold, AudioManager = out.AudioCategory, out.ClickHold, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, UserInputService = services.HttpService, services.Players, services.UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "SwordChargeController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), HandKnitController (copy), ChargeState (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SwordChargeController"
    p1.maid = Maid.new()
    p1.chargingMaid = Maid.new()
    p1.chargeStartTime = 0
    p1.chargeTime = 0
    p1.chargeState = ChargeState.Idle
    p1.chargingWeapons = {}
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: SyncEventPriority (copy), ClientSyncEvents (copy), HandKnitController (copy), default (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.SwordCharge:setPriority(SyncEventPriority.LOWEST):connect(function(p3) -- line: 54
        -- upvalues: default (copy)
        if p3:isCancelled() then
            return nil
        end

        task.spawn(function() -- line: 58
            -- upvalues: p3 (copy), default (copy)
            default.Client:Get("SwordChargeState"):SendToServer({
                itemType = p3.itemType,
                chargeState = p3.chargeState
            })
        end)
    end)
end

function self.onEnable(p4, p5) -- line: 66
    -- upvalues: Flamework (copy), ClickHold (copy), KnitClient (copy), KnitClient2 (copy), HttpService (copy), Players (copy), UserInputService (copy), ClientSyncEvents (copy), ChargeState (copy), getItemMeta (copy), SharedSyncEvents (copy)
    local v3 = getItemMeta(p5.itemType)
    local sword = v3.sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if not sword then
        return nil
    end

    local minChargeTime, maxChargeTime = ClientSyncEvents.SwordChargeTimeModifierCheck:fire(sword.maxChargeTimeSec, sword.minChargeTimeSec).minChargeTime, ClientSyncEvents.SwordChargeTimeModifierCheck:fire(sword.maxChargeTimeSec, sword.minChargeTimeSec).maxChargeTime
    local sword2 = v3.sword

    if sword2 ~= nil then
        sword2 = sword2.chargedAttack

        if sword2 ~= nil then
            sword2 = sword2.fireAtFullCharge
        end
    end

    local v4 = not not sword2

    p4.chargeStartTime = 0
    p4:updateChargeState(ChargeState.Idle, p5.itemType)

    local showHoldProgressAfterSec = sword.showHoldProgressAfterSec

    if showHoldProgressAfterSec == nil then
        showHoldProgressAfterSec = 0.1
    end

    p4.clickHold = ClickHold.new(maxChargeTime, false, showHoldProgressAfterSec)

    local function v5(p6) -- line: 96
        -- upvalues: p4 (copy), p5 (copy), minChargeTime (copy), maxChargeTime (copy), v4 (copy), KnitClient (copy), KnitClient2 (copy), ChargeState (copy)
        if p4:getChargeState() ~= ChargeState.Idle or KnitClient2.Controllers.SwordController:getSwordSwingDisabled() then
            return nil
        end

        local function v6() -- line: 107
            -- upvalues: p4 (copy), p5 (copy), minChargeTime (copy), maxChargeTime (copy), v4 (copy), KnitClient2 (copy), ChargeState (copy)
            p4:startCharging(p5.itemType)

            local chargeStartTime = p4.chargeStartTime
            local _task = task
            local v7 = minChargeTime

            if minChargeTime == nil then
                v7 = maxChargeTime

                if maxChargeTime == nil then
                    v7 = 0
                end
            end

            _task.delay(v7, function() -- line: 120
                -- upvalues: chargeStartTime (copy), p4 (copy), p5 (copy), v4 (copy), KnitClient2 (copy), ChargeState (copy)
                if not p4:isWeaponCharging(p5.itemType) then
                    p4:stopCharging(p5.itemType)
                    p4.chargingMaid:DoCleaning()

                    return nil
                end

                if p4.chargeStartTime == chargeStartTime and p4:getChargeState() == ChargeState.Charging then
                    p4:updateChargeState(ChargeState.Charged, p5.itemType)

                    if v4 then
                        local v8 = p4:stopCharging(p5.itemType)

                        KnitClient2.Controllers.SwordController:swingSwordAtMouse(v8)
                    end
                end
            end)
        end

        if not KnitClient.Controllers.SwordController:isOnChargeAttackCooldown(p5.itemType) then
            v6()

            return
        end

        local chargeStartTime = p4.chargeStartTime

        task.delay(math.max(KnitClient.Controllers.SwordController:getRemainingChargeCooldown(p5.itemType), KnitClient.Controllers.SwordController:getRemainingSwingCooldown(p5.itemType), KnitClient.Controllers.SwordController:getRemainingCastingTime()), function() -- line: 140
            -- upvalues: p6 (copy), v6 (copy), chargeStartTime (copy), p4 (copy)
            if p6.UserInputState ~= Enum.UserInputState.Begin or p4.chargeStartTime ~= chargeStartTime then
                return nil
            end

            v6()
        end)
    end

    local function v11(_) -- line: 153
        -- upvalues: p4 (copy), p5 (copy), minChargeTime (copy), KnitClient2 (copy), Players (copy), ChargeState (copy), getItemMeta (copy), SharedSyncEvents (copy)
        local v12 = p4:stopCharging(p5.itemType)

        if p4:getChargeState() ~= ChargeState.Idle then
            p4.chargingMaid:DoCleaning()

            return nil
        end

        if KnitClient2.Controllers.SwordController:getSwordSwingDisabled() then
            return nil
        end

        local v13 = p4:getHandItem()

        if v13 ~= nil then
            v13 = v13.tool
        end

        local v14

        if v13 then
            local sword = getItemMeta(v13.Name).sword

            if sword ~= nil then
                sword = sword.chargedAttack
            end

            v14 = sword
        else
            v14 = v13
        end

        local v15 = v14 and v14.skipSwingDamage

        if v15 then
            local v16 = minChargeTime

            if minChargeTime == nil then
                v16 = 0
            end

            v15 = v16 < v12
        end

        if not v13 or not v15 then
            KnitClient2.Controllers.SwordController:swingSwordAtMouse(v12)
        end

        SharedSyncEvents.SwordChargedSwing:fire(Players.LocalPlayer, v13, {
            chargeTime = v12
        })
    end

    if UserInputService.TouchEnabled then
        p4.maid:GiveTask(ClientSyncEvents.MobileSwordButtonPressed:connect(function(p8) -- line: 197
            -- upvalues: v5 (copy), v11 (copy)
            if p8.state == "down" then
                p8:setCancelled(true)
                v5(p8.input)
            elseif p8.state == "up" then
                v11(p8.input)
            end
        end))
        p4.maid:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p9) -- line: 207
            -- upvalues: v5 (copy), getItemMeta (copy)
            local sword = getItemMeta(p9.handItem.itemType).sword

            if sword ~= nil then
                sword = sword.chargedAttack
            end

            if not sword then
                return nil
            end

            if p9.inputObject then
                v5(p9.inputObject)
            end
        end))
        p4.maid:GiveTask(ClientSyncEvents.ProjectileTargetingEnded:connect(function(p10) -- line: 220
            -- upvalues: v11 (copy), getItemMeta (copy)
            local sword = getItemMeta(p10.handItem.itemType).sword

            if sword ~= nil then
                sword = sword.chargedAttack
            end

            if not sword then
                return nil
            end

            if p10.inputObject then
                v11(p10.inputObject)
            end
        end))
    end

    local v17 = "charge-sword:" .. HttpService:GenerateGUID(false)
    local v19 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v17,
        boundFunction = function(_, p12, p13) -- boundFunction | line: 239
            -- upvalues: p4 (copy), p5 (copy), v5 (copy), v11 (copy)
            if p13.UserInputType == Enum.UserInputType.Touch then
                return print("Early cancel")
            end

            if p12 == Enum.UserInputState.Begin then
                v5(p13)

                return Enum.ContextActionResult.Sink
            end

            if p12 == Enum.UserInputState.End then
                v11(p13)

                return Enum.ContextActionResult.Pass
            end

            if p12 == Enum.UserInputState.Cancel then
                p4:cancelCharging(p5.itemType)

                return Enum.ContextActionResult.Pass
            end
        end,
        priority = Enum.ContextActionPriority.High.Value
    })

    p4.maid:GiveTask(v19)
    p4.maid:GiveTask(p4.chargingMaid)
    p4.maid:GiveTask(function() -- line: 259
        -- upvalues: p4 (copy), p5 (copy)
        p4:cancelCharging(p5.itemType)

        local clickHold = p4.clickHold

        if clickHold ~= nil then
            clickHold:disable()
        end

        p4.clickHold = nil
    end)
end

function self.getChargeStartTime(p14) -- line: 268
    return p14.chargeStartTime
end

function self.getChargeState(p15) -- line: 271
    return p15.chargeState
end

function self.isWeaponCharging(p16, p17) -- line: 274
    local v20 = p16.chargingWeapons[p17]

    if v20 == nil then
        v20 = false
    end

    return v20
end

function self.startCharging(p18, p19) -- line: 283
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), ChargeState (copy), EntityUtil (copy), InventoryUtil (copy), getItemMeta (copy)
    if p18.chargeState ~= ChargeState.Idle then
        return nil
    end

    local v21 = getItemMeta(p19)
    local sword = v21.sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if not sword then
        return nil
    end

    local sword2 = v21.sword

    if sword2 ~= nil then
        sword2 = sword2.chargedAttack

        if sword2 ~= nil then
            sword2 = sword2.enableCondition
        end
    end

    if sword2 then
        local v22 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, p19)

        if v22 and not v21.sword.chargedAttack.enableCondition(v22) then
            return nil
        end
    end

    local maxChargeTime = ClientSyncEvents.SwordChargeTimeModifierCheck:fire(sword.maxChargeTimeSec, sword.minChargeTimeSec).maxChargeTime
    local v23 = EntityUtil:getEntity(Players.LocalPlayer)

    if v23 ~= nil then
        v23 = v23:getHandItemInstanceFromCharacter()
    end

    if not v23 or v23.Name ~= p19 or KnitClient.Controllers.SwordController:isOnChargeAttackCooldown(p19) then
        return nil
    end

    p18.chargeStartTime = tick()

    local v24 = p18:updateChargeState(ChargeState.Charging, p19)
    local chargingEffects, showHoldProgressAfterSec

    if not v24 or v24:isCancelled() then
        return nil
    else
        Players.LocalPlayer:SetAttribute("IsCharging", true)
        p18.chargingWeapons[p19] = true
        chargingEffects = sword.chargingEffects
        showHoldProgressAfterSec = sword.showHoldProgressAfterSec

        if showHoldProgressAfterSec == nil then
            showHoldProgressAfterSec = 0.1
        end
    end

    task.delay(showHoldProgressAfterSec, function() -- line: 340
        -- upvalues: p18 (copy), p19 (copy), maxChargeTime (copy), chargingEffects (ref), AudioCategory (copy), AudioManager (copy)
        if not p18:isWeaponCharging(p19) then
            return nil
        end

        local v26 = chargingEffects

        if chargingEffects ~= nil then
            v26 = chargingEffects.thirdPersonAnim
        end

        local v27, v28

        if v26 == 0 then
            v28 = false
        elseif v26 == v26 and v26 then
            v27 = v26
            v28 = true
        else
            v28 = false
        end

        if not v28 then
            v27 = chargingEffects

            if chargingEffects ~= nil then
                v27 = chargingEffects.firstPersonAnim
            end
        end

        if v27 ~= 0 and v27 == v27 and v27 then
            local v30 = p18:playAnimation(chargingEffects.thirdPersonAnim, chargingEffects.firstPersonAnim, {
                dynamicUpdateOnPerspectiveChange = true
            })
            local v31 = v30[1]
            local v29 = v30[2]

            if v31 then
                v31:AdjustSpeed(v31.Length / maxChargeTime)
            end

            if v29 then
                p18.chargingMaid:GiveTask(v29)
            end
        end

        local v32 = chargingEffects

        if chargingEffects ~= nil then
            v32 = chargingEffects.sound
        end

        if v32 ~= "" and v32 then
            local v33 = AudioManager:playAudio(chargingEffects.sound, {
                category = AudioCategory.GAMEPLAY
            })

            if v33 then
                p18.chargingMaid:GiveTask(function() -- line: 382
                    -- upvalues: v33 (copy)
                    v33:Destroy()
                end)
            end
        end
    end)

    local _task = task
    local walkSpeedModifier = sword.walkSpeedModifier

    if walkSpeedModifier ~= nil then
        walkSpeedModifier = walkSpeedModifier.delay
    end

    if walkSpeedModifier == nil then
        walkSpeedModifier = 0
    end

    _task.delay(walkSpeedModifier, function() -- line: 398
        -- upvalues: p18 (copy), sword (ref), KnitClient2 (copy), Players (copy)
        local IsCharging = Players.LocalPlayer:GetAttribute("IsCharging")
        local chargingMaid, v34, t5, walkSpeedModifier, v35

        if IsCharging == 0 then
            v35 = true
        elseif IsCharging ~= IsCharging or IsCharging == "" then
            v35 = true
        elseif IsCharging then
            chargingMaid = p18.chargingMaid
            v34 = KnitClient2.Controllers.SprintController:getMovementStatusModifier()
            t5 = {}
            walkSpeedModifier = sword.walkSpeedModifier

            if walkSpeedModifier ~= nil then
                walkSpeedModifier = walkSpeedModifier.multiplier
            end

            v35 = false
        else
            v35 = true
        end

        if v35 then
            return nil
        end

        t5.moveSpeedMultiplier = walkSpeedModifier
        chargingMaid:GiveTask(v34:addModifier(t5))
    end)

    local clickHold = p18.clickHold

    if clickHold ~= nil then
        clickHold:startClick()
    end
end

function self.stopCharging(p20, p21) -- line: 419
    -- upvalues: Players (copy), EntityUtil (copy)
    local chargeStartTime = p20.chargeStartTime
    local v36 = if chargeStartTime ~= 0 and chargeStartTime == chargeStartTime and chargeStartTime then tick() - p20.chargeStartTime else 0
    local v37 = EntityUtil:getEntity(Players.LocalPlayer)

    if v37 ~= nil then
        v37 = v37:getHandItemInstanceFromCharacter()
    end

    if not v37 or v37.Name ~= p21 then
        return v36
    end

    local clickHold = p20.clickHold

    if clickHold ~= nil then
        clickHold:endClick()
    end

    p20:cleanupCharging(p21)

    return v36
end

function self.cancelCharging(p22, p23) -- line: 437
    local clickHold = p22.clickHold

    if clickHold ~= nil then
        clickHold:cancelClick()
    end

    p22:cleanupCharging(p23)
end

function self.cleanupCharging(p24, p25) -- line: 444
    -- upvalues: Players (copy), ChargeState (copy)
    p24.chargingMaid:DoCleaning()
    p24.chargingWeapons[p25] = nil
    Players.LocalPlayer:SetAttribute("IsCharging", false)
    p24.chargeStartTime = 0
    p24:updateChargeState(ChargeState.Idle, p25)
end

function self.updateChargeState(p26, p27, p28) -- line: 454
    -- upvalues: ClientSyncEvents (copy)
    if p26.chargeState == p27 then
        return nil
    end

    local v38 = ClientSyncEvents.SwordCharge:fire(p27, p28)

    if not v38:isCancelled() then
        p26.chargeState = v38.chargeState
    end

    return v38
end

function self.playAnimation(p29, p30, p31, p32) -- line: 465
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), GameAnimationUtil (copy)
    local v39 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
    local v40 = if v39 then p31 else p30

    if v40 == nil then
        return { nil, nil }
    end

    local v41 = Maid.new()
    local v42, v43

    if v39 then
        v42 = KnitClient.Controllers.ViewmodelController:playAnimation(v40)
        v43 = v42
    else
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Humanoid")

            if Character ~= nil then
                Character = Character:FindFirstChild("Animator")
            end
        end

        if not Character then
            return { nil, nil }
        end

        v42 = Character:LoadAnimation(GameAnimationUtil:getAnimation(v40))
        v43 = v42
        v42:Play()
    end

    if v42 then
        v41:GiveTask(if v42 == nil then v42 else v42:GetMarkerReachedSignal("end"):Connect(function() -- line: 497
            -- upvalues: v43 (ref)
            local v45 = v43

            if v45 ~= nil then
                v45:AdjustSpeed(0)
            end
        end))
        v41:GiveTask(function() -- line: 505
            -- upvalues: v43 (ref)
            local v46 = v43

            if v46 ~= nil then
                v46:Stop(0.2)
            end

            if v46 ~= nil then
                v46:Destroy()
            end
        end)
    end

    if if p32 == nil then p32 else p32.dynamicUpdateOnPerspectiveChange then
        v41:GiveTask(KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 522
            -- upvalues: p29 (copy), p30 (copy), p31 (copy), p32 (copy), v41 (copy)
            v41:DoCleaning()

            local v47 = p29:playAnimation(p30, p31, p32)[2]

            if v47 then
                v41:GiveTask(v47)
            end
        end))
    end

    return { v43, v41 }
end

function self.isRelevantItem(_, p35) -- line: 534
    -- upvalues: getItemMeta (copy)
    local sword = getItemMeta(p35.itemType).sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    return sword ~= nil
end

function self.onDisable(p36) -- line: 542
    p36.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
