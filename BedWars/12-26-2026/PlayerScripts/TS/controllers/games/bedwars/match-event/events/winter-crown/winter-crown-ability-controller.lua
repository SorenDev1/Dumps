-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local CircularProgress = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").CircularProgress
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownAbilityOrder, WinterCrownBlizzardButton, WinterCrownTransfer = v1.WinterCrownAbilityOrder, v1.WinterCrownBlizzardButton, v1.WinterCrownTransfer
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types")
local WinterCrownAttribute, WinterCrownState = v2.WinterCrownAttribute, v2.WinterCrownState
local WinterCrownUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-util").WinterCrownUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WinterCrownAnchorWatch = RuntimeLib.import(script, script.Parent, "winter-crown-anchor-watch").WinterCrownAnchorWatch
local t1 = {
    SEND_DEBOUNCE = 1,
    RING_TRANSPARENCY = 0.3,
    RING_Z_INDEX = 8,
    RING_NAME = "WinterCrownDropHold",
    RING_COLOR = Color3.fromRGB(255, 255, 255)
}
local t2 = {
    fallbackAbilityType = "ItemSecondary",
    label = "Ice Wall",
    abilityId = AbilityId.WINTER_CROWN_ICE_WALL,
    cooldownId = CooldownId.WINTER_CROWN_ICE_WALL,
    readyAtAttribute = WinterCrownAttribute.WINTER_CROWN_ICE_WALL_READY_AT,
    fallbackIcon = images.blocks.ice.icon,
    fallbackLayoutOrder = WinterCrownAbilityOrder.ICE_WALL
}
local t3 = {
    t2
}
local t4 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true
}
local t5 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true
}

local function isGamepadInput(p1) -- line: 63
    -- upvalues: t4 (copy)
    return t4[p1.UserInputType] ~= nil
end

local function isHeldState(p2) -- line: 67
    if p2.UserInputState == Enum.UserInputState.Begin then
        return true
    end

    return p2.UserInputState == Enum.UserInputState.Change
end

local function isButtonPress(p3) -- line: 70
    -- upvalues: t4 (copy)
    if p3.UserInputType == Enum.UserInputType.MouseButton1 or p3.UserInputType == Enum.UserInputType.Touch then
        return true
    end

    return t4[p3.UserInputType] ~= nil and p3.KeyCode == Enum.KeyCode.ButtonA
end

local function isSameRelease(p4, p5) -- line: 77
    -- upvalues: t4 (copy)
    if p4.UserInputType == Enum.UserInputType.Touch then
        return p5 == p4
    end

    if p4.UserInputType ~= Enum.UserInputType.Keyboard and t4[p4.UserInputType] == nil then
        return p5.UserInputType == p4.UserInputType
    end

    if p5.UserInputType == p4.UserInputType then
        return p5.KeyCode == p4.KeyCode
    end

    return false
end

local function isPressHeld(p6) -- line: 87
    -- upvalues: UserInputService (copy), t4 (copy), t5 (copy)
    local UserInputType = p6.UserInputType

    if UserInputType == Enum.UserInputType.Keyboard then
        return UserInputService:IsKeyDown(p6.KeyCode)
    end

    if t4[UserInputType] ~= nil then
        return UserInputService:IsGamepadButtonDown(UserInputType, p6.KeyCode)
    end

    if t5[UserInputType] ~= nil then
        return UserInputService:IsMouseButtonPressed(UserInputType)
    end

    if p6.UserInputState == Enum.UserInputState.Begin then
        return true
    end

    return p6.UserInputState == Enum.UserInputState.Change
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 104
        return "WinterCrownAbilityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 110
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p7) -- line: 114
    -- upvalues: Maid (copy), KnitController (copy), WinterCrownAnchorWatch (copy)
    KnitController.constructor(p7)
    p7.Name = "WinterCrownAbilityController"
    p7.anchorWatch = WinterCrownAnchorWatch.new(function(p8, p9) -- line: 117
        -- upvalues: p7 (copy)
        return p7:bindAnchor(p8, p9)
    end, function() -- line: 119
        -- upvalues: p7 (copy)
        return p7:setMounted(false)
    end)
    p7.abilityMaid = Maid.new()
    p7.holdMaid = Maid.new()
    p7.mounted = false
    p7.mountGeneration = 0
    p7.lastDropSentAt = (-1e999)
end

function self.KnitStart(p10) -- line: 128
    -- upvalues: default (copy), Workspace (copy), KnitController (copy), WinterCrownBlizzardButton (copy), default2 (copy)
    KnitController.KnitStart(p10)
    task.spawn(function() -- line: 131
        -- upvalues: p10 (copy), default (copy), Workspace (copy), WinterCrownBlizzardButton (copy)
        if not Workspace:WaitForChild("ClientFlameReady", WinterCrownBlizzardButton.FLAMEWORK_READY_TIMEOUT) then
            default.Warn("[WinterCrown] Workspace.ClientFlameReady never appeared; the crown buttons are off.")

            return nil
        end

        p10.anchorWatch:start()
    end)
    p10.dropRemote = default2.Client:Get("WinterCrownDrop")
end

function self.isLocalKing(p11) -- line: 140
    return p11.mounted
end

function self.bindAnchor(p12, p13, p14) -- line: 143
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), WinterCrownAttribute (copy), t3 (copy)
    local function v6() -- line: 144
        -- upvalues: p12 (copy)
        return p12:refresh()
    end

    p14:GiveTask(p13:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_HOLDER):Connect(v6))
    p14:GiveTask(p13:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_STATE):Connect(v6))

    for _, v7 in t3 do
        p14:GiveTask(p13:GetAttributeChangedSignal(v7.readyAtAttribute):Connect(function() -- line: 150
            -- upvalues: p12 (copy), v7 (copy)
            return p12:resyncSweep(v7, false)
        end))
    end

    p14:GiveTask(p13:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_KING_LAST_HIT_AT):Connect(function() -- line: 154
        -- upvalues: p12 (copy)
        return p12:resyncDropSweep()
    end))
    p14:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(v6))
    p14:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p15) -- line: 158
        -- upvalues: p12 (copy), Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character == nil or p15.entityInstance ~= Character then
            return nil
        end

        p12.deadCharacter = Character
        p12:setMounted(false)
    end))
    p14:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p16) -- line: 167
        -- upvalues: p12 (copy), Workspace (copy), AbilityId (copy), t3 (copy)
        if p16.ability == AbilityId.WINTER_CROWN_DROP then
            p16:setCancelled(true)

            return nil
        end

        local v8

        for v9, v10 in t3 do
            local _ = v9 - 1

            if v10.abilityId == p16.ability == true then
                v8 = v10
                break
            end

            v8 = nil
        end

        if v8 == nil then
            return nil
        end

        if not p12.mounted or Workspace:GetServerTimeNow() < p12:getReadyAt(v8) then
            p16:setCancelled(true)
        end
    end))
    p14:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p17) -- line: 194
        -- upvalues: Flamework (copy), t3 (copy)
        if p17.duration > 0 then
            return nil
        end

        local v11 = false

        for v12, v13 in t3 do
            local _ = v12 - 1

            if v13.cooldownId == p17.cooldownId then
                v11 = true
                break
            end
        end

        if not v11 then
            return nil
        end

        local v14 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(p17.cooldownId)

        if v14 == nil then
            return
        end

        local t9 = {}

        for v15, v16 in v14.cooldownConfig do
            t9[v15] = v16
        end

        t9.playSounds = false
        v14.cooldownConfig = t9
    end))
    p14:GiveTask(ClientSyncEvents.AbilityInputStateChanged:connect(function(p18) -- line: 224
        -- upvalues: p12 (copy), AbilityId (copy)
        if p18.ability.abilityId ~= AbilityId.WINTER_CROWN_DROP or p18.inputState ~= Enum.UserInputState.Begin or not p12.mounted then
            return nil
        end

        local v17 = p12:findHeldDropKey()

        if v17 ~= nil then
            p12:startDropHold(v17, "key")
        end
    end))
    p12:refresh()
end

function self.refresh(p19) -- line: 238
    -- upvalues: Players (copy), WinterCrownAttribute (copy), WinterCrownState (copy)
    local v18 = p19.anchorWatch:getAnchor()

    if v18 == nil then
        return nil
    end

    local Attribute = v18:GetAttribute(WinterCrownAttribute.WINTER_CROWN_STATE)

    if Attribute == WinterCrownState.ENDED then
        p19.anchorWatch:release()

        return nil
    end

    local Character = Players.LocalPlayer.Character

    p19:setMounted(v18:GetAttribute(WinterCrownAttribute.WINTER_CROWN_HOLDER) == Players.LocalPlayer.UserId and Attribute == WinterCrownState.HELD and Character ~= nil and Character ~= p19.deadCharacter)
end

function self.setMounted(p20, p21) -- line: 252
    -- upvalues: Flamework (copy), default (copy), AbilityId (copy), WinterCrownBlizzardButton (copy), t2 (copy), t3 (copy)
    if p21 == p20.mounted then
        return nil
    end

    p20.mounted = p21
    p20.mountGeneration += 1

    local mountGeneration = p20.mountGeneration

    p20.holdMaid:DoCleaning()
    p20.abilityMaid:DoCleaning()

    local v19 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")

    for _, v20 in t3 do
        v19:disableAbility(v20.abilityId)
    end

    v19:disableAbility(AbilityId.WINTER_CROWN_DROP)

    if not p21 then
        return nil
    end

    v19:enableAbility(AbilityId.WINTER_CROWN_DROP, p20:createDropTriggerConfig()):andThen(function(p22) -- line: 273
        -- upvalues: p20 (copy), mountGeneration (copy), Flamework (copy), WinterCrownBlizzardButton (copy)
        if mountGeneration ~= p20.mountGeneration then
            return nil
        end

        p20.abilityMaid:GiveTask(function() -- line: 277
            -- upvalues: p22 (copy)
            return p22.Destroy()
        end)

        local v21 = p20:getDropCooldownId()

        if v21 ~= nil then
            p20.abilityMaid:GiveTask(function() -- line: 282
                -- upvalues: v21 (copy), Flamework (copy)
                return Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(v21)
            end)
        end

        p20:resyncDropSweep()
        p20.abilityMaid:GiveTask(task.delay(WinterCrownBlizzardButton.SWEEP_REAPPLY_DELAY, function() -- line: 287
            -- upvalues: p20 (copy), mountGeneration (copy)
            if mountGeneration == p20.mountGeneration then
                p20:resyncDropSweep()
            end
        end))
    end):catch(function(p23) -- line: 293
        -- upvalues: default (copy)
        default.Warn("[WinterCrown] Could not enable the Drop Crown button: " .. tostring(p23))
    end)
    p20:enableCrownClocked(t2, mountGeneration)
end

function self.enableCrownClocked(p24, p25, p26) -- line: 298
    -- upvalues: Flamework (copy), default (copy), WinterCrownBlizzardButton (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(p25.abilityId, p24:createTriggerConfig(p25)):andThen(function(p27) -- line: 300
        -- upvalues: p24 (copy), p25 (copy), p26 (copy), Flamework (copy), WinterCrownBlizzardButton (copy)
        if p26 ~= p24.mountGeneration then
            return nil
        end

        p24.abilityMaid:GiveTask(function() -- line: 304
            -- upvalues: p27 (copy)
            return p27.Destroy()
        end)
        p24.abilityMaid:GiveTask(function() -- line: 308
            -- upvalues: p25 (copy), Flamework (copy)
            return Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(p25.cooldownId)
        end)
        p24:resyncSweep(p25, true)
        p24.abilityMaid:GiveTask(task.delay(WinterCrownBlizzardButton.SWEEP_REAPPLY_DELAY, function() -- line: 313
            -- upvalues: p24 (copy), p25 (copy), p26 (copy)
            if p26 == p24.mountGeneration then
                p24:resyncSweep(p25, true)
            end
        end))
    end):catch(function(p28) -- line: 319
        -- upvalues: p25 (copy), default (copy)
        default.Warn("[WinterCrown] Could not enable the " .. p25.label .. " button: " .. tostring(p28))
    end)
end

function self.createTriggerConfig(_, p30) -- line: 323
    -- upvalues: AbilityMeta (copy)
    local triggerConfig = AbilityMeta[p30.abilityId].triggerConfig
    local v22 = if triggerConfig == nil then triggerConfig else triggerConfig.abilityButton

    if triggerConfig ~= nil then
        triggerConfig = triggerConfig.abilityType
    end

    if triggerConfig == nil then
        triggerConfig = p30.fallbackAbilityType
    end

    local t10 = {
        abilityType = triggerConfig
    }
    local v23 = if v22 == nil then v22 else v22.icon

    if v23 == nil then
        v23 = p30.fallbackIcon
    end

    local t11 = {
        icon = v23
    }
    local v24 = if v22 == nil then v22 else v22.stateColors
    local t12

    if v24 ~= nil then
        t12 = {}

        for v25, v26 in v22.stateColors do
            t12[v25] = v26
        end
    end

    t11.stateColors = t12

    if v22 ~= nil then
        v22 = v22.layoutOrder
    end

    t11.layoutOrder = if v22 == nil then p30.fallbackLayoutOrder else v22
    t10.abilityButton = t11

    return t10
end

function self.getReadyAt(p31, p32) -- line: 382
    local v27 = p31.anchorWatch:getAnchor()

    if v27 ~= nil then
        v27 = v27:GetAttribute(p32.readyAtAttribute)
    end

    if type(v27) == "number" then
        return v27
    end

    return 0
end

function self.resyncSweep(p33, p34, p35) -- line: 390
    -- upvalues: Flamework (copy), Workspace (copy), AbilityMeta (copy), WinterCrownBlizzardButton (copy)
    if not p33.mounted then
        return nil
    end

    local v28 = p33:getReadyAt(p34) - Workspace:GetServerTimeNow()

    if v28 <= 0 then
        return nil
    end

    local v29 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController")
    local v30 = v29:getRemainingCooldown(p34.cooldownId)
    local v31 = if not p35 then math.abs(v30 - v28) <= WinterCrownBlizzardButton.SWEEP_RESYNC_TOLERANCE else nil

    if not p35 and v31 then
        return nil
    end

    local cooldownId = p34.cooldownId
    local t13 = {}
    local cooldown = AbilityMeta[p34.abilityId].cooldown

    if cooldown ~= nil then
        cooldown = cooldown.config
    end

    if type(cooldown) == "table" then
        for v33, v34 in cooldown do
            t13[v33] = v34
        end
    end

    t13.forceOverwrite = true
    v29:setOnCooldown(cooldownId, v28, t13)
end

function self.createDropTriggerConfig(p36) -- line: 418
    -- upvalues: AbilityId (copy), AbilityMeta (copy), BedwarsImageId (copy), WinterCrownAbilityOrder (copy)
    local triggerConfig = AbilityMeta[AbilityId.WINTER_CROWN_DROP].triggerConfig
    local v35 = if triggerConfig == nil then triggerConfig else triggerConfig.abilityButton
    local v36 = if triggerConfig == nil then triggerConfig else triggerConfig.abilityType

    if v36 == nil then
        v36 = "MiscPrimary"
    end

    local t14 = {
        abilityType = v36
    }

    if triggerConfig ~= nil then
        triggerConfig = triggerConfig.inputStateToActivateAbilityOverride
    end

    t14.inputStateToActivateAbilityOverride = if triggerConfig == nil then Enum.UserInputState.None else triggerConfig

    local v37 = if v35 == nil then v35 else v35.icon

    if v37 == nil then
        v37 = BedwarsImageId.CROWN_SOLID
    end

    local t15 = {
        icon = v37
    }
    local v38 = if v35 == nil then v35 else v35.stateColors
    local t16

    if v38 ~= nil then
        t16 = {}

        for v39, v40 in v35.stateColors do
            t16[v39] = v40
        end
    end

    t15.stateColors = t16

    if v35 ~= nil then
        v35 = v35.layoutOrder
    end

    t15.layoutOrder = if v35 == nil then WinterCrownAbilityOrder.DROP_CROWN else v35

    t15.onActivated = function(p37) -- line: 484
        -- upvalues: p36 (copy)
        return p36:onDropButtonInput(p37)
    end

    t14.abilityButton = t15

    return t14
end

function self.onDropButtonInput(p38, p39) -- line: 490
    -- upvalues: t4 (copy), isSameRelease (copy)
    local UserInputState = p39.UserInputState

    if UserInputState == Enum.UserInputState.Begin then
        if p39.UserInputType == Enum.UserInputType.MouseButton1 or p39.UserInputType == Enum.UserInputType.Touch or t4[p39.UserInputType] ~= nil and p39.KeyCode == Enum.KeyCode.ButtonA then
            p38:startDropHold(p39, "button")
        end

        return nil
    end

    if UserInputState ~= Enum.UserInputState.End and UserInputState ~= Enum.UserInputState.Cancel then
        return nil
    end

    local holdPress = p38.holdPress

    if holdPress ~= nil and isSameRelease(holdPress, p39) then
        p38.holdMaid:DoCleaning()
    end
end

function self.findHeldDropKey(_) -- line: 506
    -- upvalues: Flamework (copy), KnitClient (copy), UserInputService (copy), AbilityId (copy)
    local v42 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.WINTER_CROWN_DROP)

    if v42 ~= nil then
        v42 = v42.triggerConfig

        if v42 ~= nil then
            v42 = v42.abilityType
        end
    end

    if v42 ~= nil then
        local t17 = {}
        local v43 = #t17
        local v44 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes(v42) or {}

        table.move(v44, 1, #v44, v43 + 1, t17)

        local v45 = KnitClient.Controllers.KeybindLoadController:getKeybinds()

        if v45 ~= nil then
            v45 = v45.keyboard

            if v45 ~= nil then
                v45 = v45.abilityActions[v42]
            end
        end

        if v45 ~= nil and table.find(t17, v45) == nil then
            table.insert(t17, v45)
        end

        if #t17 ~= 0 then
            local t18 = {}
            local v46 = #t18
            local KeysPressed = UserInputService:GetKeysPressed()
            local v47 = #KeysPressed

            table.move(KeysPressed, 1, v47, v46 + 1, t18)

            local v48 = v46 + v47
            local MouseButtonsPressed = UserInputService:GetMouseButtonsPressed()

            table.move(MouseButtonsPressed, 1, #MouseButtonsPressed, v48 + 1, t18)

            for _, v49 in UserInputService:GetConnectedGamepads() do
                for _, v50 in UserInputService:GetGamepadState(v49) do
                    table.insert(t18, v50)
                end
            end

            for v51, v52 in t18 do
                local _ = v51 - 1
                local KeyCode = v52.KeyCode
                local v53 = table.find(t17, KeyCode) ~= nil

                if not v53 then
                    local UserInputType = v52.UserInputType

                    v53 = table.find(t17, UserInputType) ~= nil
                end

                if v53 then
                    v53 = v52.UserInputState == Enum.UserInputState.Begin or v52.UserInputState == Enum.UserInputState.Change
                end

                if v53 == true then
                    return v52
                end
            end
        end
    end

    return nil
end

function self.startDropHold(p41, p42, p43) -- line: 577
    -- upvalues: Flamework (copy), RunService (copy), UserInputService (copy), WinterCrownTransfer (copy), WinterCrownAttribute (copy), t4 (copy), isSameRelease (copy), isPressHeld (copy)
    local v54 = p41.anchorWatch:getAnchor()

    if not p41.mounted or v54 == nil or p41.holdPress ~= nil or p41:getDropBlockedFor() > 0 then
        return nil
    end

    local mountGeneration, holdMaid = p41.mountGeneration, p41.holdMaid

    local function v55() -- line: 587
        -- upvalues: holdMaid (copy)
        return holdMaid:DoCleaning()
    end

    local elapsed = os.clock()

    p41.holdPress = p42
    holdMaid:GiveTask(function() -- line: 592
        -- upvalues: p41 (copy), p42 (copy)
        if p41.holdPress == p42 then
            p41.holdPress = nil
        end
    end)
    holdMaid:GiveTask(UserInputService.InputEnded:Connect(function(p44) -- line: 597
        -- upvalues: p42 (copy), holdMaid (copy), isSameRelease (copy)
        if isSameRelease(p42, p44) then
            holdMaid:DoCleaning()
        end
    end))
    holdMaid:GiveTask(v54:GetAttributeChangedSignal(WinterCrownAttribute.WINTER_CROWN_KING_LAST_HIT_AT):Connect(v55))

    if p43 == "key" and t4[p42.UserInputType] ~= nil then
        holdMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getUseAbilityConnection():Connect(function(p45) -- line: 605
            -- upvalues: holdMaid (copy)
            if not p45 then
                holdMaid:DoCleaning()
            end
        end))
    end

    local v57 = p41:mountDropHoldRing()

    if v57 ~= nil then
        holdMaid:GiveTask(v57)
    end

    holdMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 615
        -- upvalues: p41 (copy), p42 (copy), mountGeneration (copy), holdMaid (copy), elapsed (copy), WinterCrownTransfer (copy), isPressHeld (copy)
        if not p41.mounted or mountGeneration ~= p41.mountGeneration or not isPressHeld(p42) then
            holdMaid:DoCleaning()

            return nil
        end

        if os.clock() - elapsed < WinterCrownTransfer.DROP_HOLD_TIME then
            return nil
        end

        holdMaid:DoCleaning()
        p41:requestDrop()
    end))
end

function self.mountDropHoldRing(_) -- line: 627
    -- upvalues: CircularProgress (copy), src (copy), Players (copy), AbilityId (copy), WinterCrownTransfer (copy), t1 (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild(AbilityId.WINTER_CROWN_DROP, true)
    end

    if PlayerGui == nil or not PlayerGui:IsA("GuiButton") then
        return nil
    end

    local v58 = src.mount(src.createElement(CircularProgress, {
        Progress = 0,
        Duration = WinterCrownTransfer.DROP_HOLD_TIME,
        Transparency = t1.RING_TRANSPARENCY,
        Color = t1.RING_COLOR,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = t1.RING_Z_INDEX
    }), PlayerGui, t1.RING_NAME)

    return function() -- line: 647
        -- upvalues: v58 (copy), src (copy)
        return src.unmount(v58)
    end
end

function self.requestDrop(p47) -- line: 651
    -- upvalues: default (copy), Players (copy), WinterCrownUtil (copy), t1 (copy)
    local elapsed = os.clock()

    if elapsed - p47.lastDropSentAt < t1.SEND_DEBOUNCE or WinterCrownUtil.getKingUserId() ~= Players.LocalPlayer.UserId then
        return nil
    end

    p47.lastDropSentAt = elapsed
    default.Info("[WinterCrown] Drop Crown held: asking the server to drop the crown.")

    local dropRemote = p47.dropRemote

    if dropRemote ~= nil then
        dropRemote:SendToServer()
    end
end

function self.getDropBlockedFor(p48) -- line: 666
    -- upvalues: Workspace (copy), WinterCrownTransfer (copy), WinterCrownAttribute (copy)
    local v59 = p48.anchorWatch:getAnchor()

    if v59 ~= nil then
        v59 = v59:GetAttribute(WinterCrownAttribute.WINTER_CROWN_KING_LAST_HIT_AT)
    end

    if type(v59) ~= "number" then
        v59 = 0
    end

    if v59 <= 0 then
        return 0
    end

    return (math.max(0, v59 + WinterCrownTransfer.DROP_BLOCKED_AFTER_HIT - Workspace:GetServerTimeNow()))
end

function self.getDropCooldownId(_) -- line: 678
    -- upvalues: AbilityId (copy), AbilityMeta (copy)
    local cooldown = AbilityMeta[AbilityId.WINTER_CROWN_DROP].cooldown

    if cooldown ~= nil then
        cooldown = cooldown.id
    end

    return cooldown
end

function self.resyncDropSweep(p50) -- line: 685
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    if not p50.mounted then
        return nil
    end

    local v61 = p50:getDropCooldownId()
    local v62 = p50:getDropBlockedFor()

    if v61 == nil or v62 <= 0 then
        return nil
    end

    local v63 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController")
    local t19 = {}
    local cooldown = AbilityMeta[AbilityId.WINTER_CROWN_DROP].cooldown

    if cooldown ~= nil then
        cooldown = cooldown.config
    end

    if type(cooldown) == "table" then
        for v64, v65 in cooldown do
            t19[v64] = v65
        end
    end

    t19.forceOverwrite = true
    v63:setOnCooldown(v61, v62, t19)
end

KnitClient.CreateController(self.new())

return nil
