-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, DeviceUtil, GameQueryUtil, MobileTouchType = out.AbilityState, out.DeviceUtil, out.GameQueryUtil, out.MobileTouchType
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local fadeCharacterForProjectileAim = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-aim-transparency").fadeCharacterForProjectileAim
local ProjectilePreviewBeam = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-preview-beam").ProjectilePreviewBeam
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants")
local TrapperBalance, TrapperTrapMeta = v1.TrapperBalance, v1.TrapperTrapMeta
local getTrapSkinConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-skin-util").getTrapSkinConfig
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util")
local canThrowTrap, getArmedTrapCount, getSelectedTrap, getTrapCount = v2.canThrowTrap, v2.getArmedTrapCount, v2.getSelectedTrap, v2.getTrapCount
local isTrapSurfaceNormal, isTrapperTrap, trapArmedAttribute, trapPreviewPosition = v2.isTrapSurfaceNormal, v2.isTrapperTrap, v2.trapArmedAttribute, v2.trapPreviewPosition
local trapSettleDuration, trapSurfaceCFrame, trapSurfacePosition, trapThrowDuration = v2.trapSettleDuration, v2.trapSurfaceCFrame, v2.trapSurfacePosition, v2.trapThrowDuration
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local TrapperStock = RuntimeLib.import(script, script.Parent, "ui", "trapper-stock").TrapperStock
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 54
        return "TrapperController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 60
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 64
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.TRAPPER)
    p1.Name = "TrapperController"
    p1.active = false
    p1.activationId = 0
    p1.previewMaid = Maid.new()
end

function self.onKitLocalActivated(p2, p3) -- line: 71
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), src (copy), TrapperStock (copy)
    p2.active = true
    p2.activationId += 1

    local activationId = p2.activationId

    p3:GiveTask(function() -- line: 75
        -- upvalues: p2 (copy)
        p2.active = false
        p2.heldAbilityInput = nil
        p2.heldPointerInput = nil
        p2:cancelAim()
    end)
    p2:bindItemInput(p3)
    p2:setupAimCancellation(p3)
    p2:bindAbilityInput(p3)
    task.spawn(function() -- line: 84
        -- upvalues: p2 (copy), p3 (copy), activationId (copy), Flamework (copy), DeviceUtil (copy), KnitClient (copy), src (copy), TrapperStock (copy)
        if not (DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls()) then
            local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController")

            if not v5.actionBarRef:getValue() then
                v5.actionBarMounted:Wait()
            end

            local v6 = v5.actionBarRef:getValue()

            if v6 ~= nil then
                v6 = v6:WaitForChild("AbilityButtons", 30)
            end

            if not (if v6 == nil then v6 else v6:IsA("Frame")) or not p2.active or p2.activationId ~= activationId then
                return nil
            end

            local v7 = src.mount(src.createElement(TrapperStock, {
                InAbilityBar = true,
                OnSelect = function(p4, p5) -- OnSelect | line: 115
                    -- upvalues: p2 (copy)
                    return p2:selectTrap(p4, p5)
                end
            }), v6)

            if not p2.active or p2.activationId ~= activationId then
                src.unmount(v7)
            else
                p3:GiveTask(function() -- line: 123
                    -- upvalues: v7 (copy), src (copy)
                    return src.unmount(v7)
                end)
            end
        else
            local v8 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(TrapperStock, {
                OnSelect = function(p6, p7) -- OnSelect | line: 88
                    -- upvalues: p2 (copy)
                    return p2:selectTrap(p6, p7)
                end
            }))

            if p2.active and p2.activationId == activationId then
                p3:GiveTask(function() -- line: 123
                    -- upvalues: src (copy), v8 (copy)
                    return src.unmount(v8)
                end)
            else
                src.unmount(v8)
            end
        end
    end)
end

function self.onInnateAbilityEnabled(p8, p9, _) -- line: 129
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), getArmedTrapCount (copy), trapArmedAttribute (copy), ItemType (copy)
    local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(p9.abilityId)

    if not v9 then
        return nil
    end

    if p9.abilityId == AbilityId.TRAPPER_DETONATE then
        local function v10() -- line: 135
            -- upvalues: v9 (copy), Flamework (copy), AbilityState (copy), Players (copy), getArmedTrapCount (copy), ItemType (copy)
            local cooldown = v9.abilityMeta.cooldown
            local v11 = if getArmedTrapCount(Players.LocalPlayer, ItemType.EXPLOSIVE_TRAP) == 0 then AbilityState.DISABLED elseif not (cooldown and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(cooldown.id)) then AbilityState.READY else AbilityState.ON_COOLDOWN

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v9, v11)
        end

        v9.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(trapArmedAttribute(ItemType.EXPLOSIVE_TRAP)):Connect(v10))
        v10()

        return nil
    end

    local triggerConfig = v9.triggerConfig

    if triggerConfig ~= nil then
        triggerConfig = triggerConfig.abilityButton
    end

    if p9.abilityId == AbilityId.TRAPPER_SWITCH and triggerConfig then
        triggerConfig.onActivated = function(p11) -- line: 150
            -- upvalues: p8 (copy)
            if p8:isPointer(p11) and p11.UserInputState == Enum.UserInputState.Begin then
                p8:cancelAim()
            end
        end

        return nil
    end

    if p9.abilityId ~= AbilityId.TRAPPER_THROW then
        return nil
    end

    v9.getExtraData = function() -- line: 160
        -- upvalues: p8 (copy)
        local currentAim = p8.currentAim

        if currentAim ~= nil then
            currentAim = currentAim.released
        end

        return if currentAim then p8.currentAim.payload else nil
    end

    v9.maid:GiveTask(function() -- line: 167
        -- upvalues: p8 (copy)
        p8.heldAbilityInput = nil
        p8.heldPointerInput = nil
        p8:cancelAim()
    end)

    if triggerConfig then
        triggerConfig.onActivated = function(p12) -- line: 173
            -- upvalues: p8 (copy)
            if not p8:isPointer(p12) then
                return nil
            end

            if p12.UserInputState == Enum.UserInputState.Begin then
                if p8.heldPointerInput then
                    return nil
                end

                p8.heldPointerInput = p12

                local currentAim = p8.currentAim

                if currentAim ~= nil then
                    currentAim = currentAim.source
                end

                if currentAim == "item" and p8:isSameInput(p8.currentAim.input, p12) then
                    p8:cancelAim()
                end

                p8:startAim("pointer", p12)
            elseif p12.UserInputState == Enum.UserInputState.End or p12.UserInputState == Enum.UserInputState.Cancel then
                p8:releaseDirectInput(p12)
            end
        end
    end
end

function self.onKitLocalDeactivated(p13) -- line: 200
    p13:cancelAim()
end

function self.onKitReplicationActivated(_, _) -- line: 203
end

function self.onKitReplicationDeactivated(_) -- line: 205
end

function self.onAbilityUsed(p17, p18, p19) -- line: 207
    -- upvalues: Players (copy), AbilityId (copy)
    if p18 == Players.LocalPlayer.Character and p19.ability == AbilityId.TRAPPER_SWITCH then
        p17:cancelAim()
    end
end

function self.bindItemInput(p20, p21) -- line: 212
    -- upvalues: Flamework (copy), MobileTouchType (copy), ClientStore (copy)
    local v12 = ClientStore.changed:connect(function(p22, p23) -- line: 213
        -- upvalues: p20 (copy)
        local currentAim = p20.currentAim

        if currentAim ~= nil then
            currentAim = currentAim.source
        end

        local v13 = currentAim == "item"

        if v13 then
            local hand = p22.Inventory.observedInventory.inventory.hand

            if hand ~= nil then
                hand = hand.tool
            end

            local hand2 = p23.Inventory.observedInventory.inventory.hand

            if hand2 ~= nil then
                hand2 = hand2.tool
            end

            v13 = hand ~= hand2
        end

        if v13 then
            p20:cancelAim()
        end
    end)

    p21:GiveTask(function() -- line: 234
        -- upvalues: v12 (copy)
        return v12:disconnect()
    end)
    p21:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "trapper-throw-held-item",
        boundFunction = function(_, p25, p26) -- boundFunction | line: 240
            -- upvalues: p20 (copy)
            if p25 == Enum.UserInputState.Cancel then
                local currentAim = p20.currentAim

                if currentAim ~= nil then
                    currentAim = currentAim.source
                end

                if currentAim == "item" and p20:isSameInput(p20.currentAim.input, p26) then
                    p20:cancelAim()
                end
            else
                local v15 = p20:getHeldTrap()

                if p20.active and v15 and not p20:isKitAbilityInput(p26) then
                    if p25 == Enum.UserInputState.Begin then
                        p20:startAim("item", p26, v15)
                    elseif p25 == Enum.UserInputState.End then
                        p20:releaseDirectInput(p26)
                    end

                    return Enum.ContextActionResult.Sink
                end
            end

            return Enum.ContextActionResult.Pass
        end,
        mobile = {
            touchType = MobileTouchType.TouchBeginEnd
        },
        priority = Enum.ContextActionPriority.Medium.Value
    }))
end

function self.setupAimCancellation(p27, p28) -- line: 272
    -- upvalues: Players (copy), UserInputService (copy), ClientSyncEvents (copy), getSelectedTrap (copy), MatchState (copy)
    p28:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function() -- line: 273
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TrapperSelectedTrap"):Connect(function() -- line: 276
        -- upvalues: p27 (copy), Players (copy), getSelectedTrap (copy)
        if p27.currentAim and p27.currentAim.trapType ~= getSelectedTrap(Players.LocalPlayer) then
            p27:cancelAim()
        end
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Eliminated"):Connect(function() -- line: 281
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TrapperEliminated"):Connect(function() -- line: 284
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.WindowFocusReleased:Connect(function() -- line: 287
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.WindowFocused:Connect(function() -- line: 290
        -- upvalues: p27 (copy), UserInputService (copy)
        if not p27:getHeldActionInput() then
            p27.heldAbilityInput = nil
        end

        local heldPointerInput = p27.heldPointerInput

        if heldPointerInput ~= nil then
            heldPointerInput = heldPointerInput.UserInputState
        end

        local v16 = heldPointerInput == Enum.UserInputState.End
        local v17

        if v16 then
            v17 = v16
        else
            local heldPointerInput = p27.heldPointerInput

            if heldPointerInput ~= nil then
                heldPointerInput = heldPointerInput.UserInputState
            end

            local v18 = heldPointerInput == Enum.UserInputState.Cancel

            if v18 then
                v17 = v18
            else
                local heldPointerInput = p27.heldPointerInput

                if heldPointerInput ~= nil then
                    heldPointerInput = heldPointerInput.UserInputType
                end

                v17 = heldPointerInput == Enum.UserInputType.MouseButton1 and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            end
        end

        if v17 then
            p27.heldPointerInput = nil
        end
    end))
    p28:GiveTask(UserInputService.TextBoxFocused:Connect(function() -- line: 321
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.GamepadConnected:Connect(function() -- line: 324
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.GamepadDisconnected:Connect(function() -- line: 327
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.LastInputTypeChanged:Connect(function(p29) -- line: 330
        -- upvalues: p27 (copy)
        local v19 = p27:getAimDevice(p29)

        if v19 and p27.currentAim and v19 ~= p27.currentAim.device then
            p27:cancelAim()
        end
    end))
    p28:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p30) -- line: 336
        -- upvalues: p27 (copy), MatchState (copy)
        if p30.matchState ~= MatchState.RUNNING then
            p27:cancelAim()
        end
    end))
end

function self.bindAbilityInput(p31, p32) -- line: 342
    -- upvalues: Players (copy), UserInputService (copy), ClientSyncEvents (copy), AbilityId (copy), getArmedTrapCount (copy), ItemType (copy)
    p32:GiveTask(UserInputService.InputEnded:Connect(function(p33) -- line: 343
        -- upvalues: p31 (copy)
        p31:releaseDirectInput(p33)

        local heldAbilityInput = p31.heldAbilityInput

        if heldAbilityInput and p31:isSameInput(heldAbilityInput, p33) then
            task.defer(function() -- line: 348
                -- upvalues: heldAbilityInput (copy), p31 (copy)
                if p31.heldAbilityInput == heldAbilityInput then
                    p31.heldAbilityInput = nil
                end
            end)
        end
    end))
    p32:GiveTask(ClientSyncEvents.AbilityInputStateChanged:connect(function(p34) -- line: 355
        -- upvalues: p31 (copy), AbilityId (copy)
        if p34.ability.abilityId == AbilityId.TRAPPER_SWITCH and p34.inputState == Enum.UserInputState.Begin and p31:getHeldActionInput(AbilityId.TRAPPER_SWITCH) then
            p31:cancelAim()
        end

        if p34.ability.abilityId ~= AbilityId.TRAPPER_THROW then
            return nil
        end

        if p34.inputState == Enum.UserInputState.Begin then
            if p31.heldAbilityInput or p31.currentAim then
                return nil
            end

            local v20 = p31:getHeldActionInput()

            if not v20 then
                return nil
            end

            p31.heldAbilityInput = v20
            p31:startAim("binding", v20)
        elseif p34.inputState == Enum.UserInputState.End then
            p31.heldAbilityInput = nil

            local currentAim = p31.currentAim

            if not currentAim or currentAim.source ~= "binding" or currentAim.released then
                return nil
            end

            p31:prepareRelease(currentAim)
            task.defer(function() -- line: 381
                -- upvalues: currentAim (copy), p31 (copy)
                if p31.currentAim == currentAim then
                    p31:cancelAim()
                end
            end)
        else
            local v21 = p34.inputState == Enum.UserInputState.Cancel

            if v21 then
                local currentAim = p31.currentAim

                if currentAim ~= nil then
                    currentAim = currentAim.source
                end

                v21 = currentAim == "binding"
            end

            if v21 then
                p31:cancelAim()
            end
        end
    end))
    p32:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p35) -- line: 400
        -- upvalues: p31 (copy), Players (copy), AbilityId (copy), getArmedTrapCount (copy), ItemType (copy)
        local abilities = p31.kitMeta.abilities

        if abilities ~= nil then
            local v22 = false

            for v23, v24 in abilities do
                local _ = v23 - 1

                if v24.abilityId == p35.ability then
                    v22 = true
                    break
                end
            end

            abilities = v22
        end

        if abilities then
            if p31:canUseAbilities() then
                if p35.ability == AbilityId.TRAPPER_THROW then
                    local currentAim = p31.currentAim

                    if not (if currentAim == nil then currentAim else currentAim.released) or not currentAim.payload or not p31:isAimValid(currentAim) then
                        p35:setCancelled(true)

                        return
                    end
                elseif p35.ability == AbilityId.TRAPPER_DETONATE and getArmedTrapCount(Players.LocalPlayer, ItemType.EXPLOSIVE_TRAP) == 0 then
                    p35:setCancelled(true)
                end

                return
            end

            p35:setCancelled(true)
        end

        return nil
    end))
end

function self.selectTrap(p36, p37, p38) -- line: 443
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p36:canUseAbilities() then
        return nil
    end

    p36:cancelAim()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.TRAPPER_SWITCH, p38, {
        trapType = p37
    })
end

function self.canUseAbilities(p39) -- line: 452
    -- upvalues: KnitClient (copy), Players (copy), EntityUtil (copy), MatchState (copy)
    local active = p39.active and Players.LocalPlayer:GetAttribute("Eliminated") ~= true and Players.LocalPlayer:GetAttribute("TrapperEliminated") ~= true and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING

    if not active then
        return active
    end

    local v25 = EntityUtil:getLocalPlayerEntity()

    if v25 ~= nil then
        v25 = v25:isAlive()
    end

    return v25 == true
end

function self.isAimValid(p40, p41) -- line: 463
    -- upvalues: Players (copy), getSelectedTrap (copy), getTrapCount (copy)
    local v26 = p40:canUseAbilities()
    local v27, v28

    if v26 then
        if Players.LocalPlayer.Character == p41.character then
            v27 = if p41.source == "item" then p40:getHeldTrap() else getSelectedTrap(Players.LocalPlayer)
            v28 = v27 == p41.trapType and getTrapCount(Players.LocalPlayer, p41.trapType) > 0
        else
            v28 = false
        end
    else
        v28 = v26
    end

    return v28
end

function self.getHeldTrap(_) -- line: 466
    -- upvalues: EntityUtil (copy), isTrapperTrap (copy)
    local v29 = EntityUtil:getLocalPlayerEntity()

    if v29 ~= nil then
        v29 = v29:getItemInHand()
    end

    return if v29 and v29:GetAttribute("Amount") > 0 and isTrapperTrap(v29.Name) then v29.Name else nil
end

function self.getAimDevice(_, p44) -- line: 474
    if p44 == Enum.UserInputType.Touch then
        return "touch"
    end

    if string.sub(p44.Name, 1, 7) == "Gamepad" then
        return "gamepad"
    end

    local v30 = p44 == Enum.UserInputType.Keyboard
    local v31 = if not v30 then string.sub(p44.Name, 1, 5) == "Mouse" else nil

    return if v30 or v31 then "desktop" else nil
end

function self.getHeldActionInput(_, p46) -- line: 486
    -- upvalues: Flamework (copy), UserInputService (copy), AbilityId (copy)
    local v32 = if p46 == nil then AbilityId.TRAPPER_THROW else p46
    local v33 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v32)

    if v33 ~= nil then
        v33 = v33.triggerConfig

        if v33 ~= nil then
            v33 = v33.abilityType
        end
    end

    if v33 then
        local v34 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes(v33)

        if v34 then
            local t5 = {}
            local v35 = #t5
            local KeysPressed = UserInputService:GetKeysPressed()
            local v36 = #KeysPressed

            table.move(KeysPressed, 1, v36, v35 + 1, t5)

            local v37 = v35 + v36
            local MouseButtonsPressed = UserInputService:GetMouseButtonsPressed()

            table.move(MouseButtonsPressed, 1, #MouseButtonsPressed, v37 + 1, t5)

            for _, v38 in UserInputService:GetConnectedGamepads() do
                for _, v39 in UserInputService:GetGamepadState(v38) do
                    table.insert(t5, v39)
                end
            end

            local function v40(p47) -- line: 519
                -- upvalues: v34 (copy)
                local KeyCode = p47.KeyCode
                local v41 = table.find(v34, KeyCode) ~= nil

                if not v41 then
                    local UserInputType = p47.UserInputType

                    v41 = table.find(v34, UserInputType) ~= nil
                end

                if not v41 then
                    return v41
                end

                if p47.UserInputState == Enum.UserInputState.Begin then
                    return true
                end

                return p47.UserInputState == Enum.UserInputState.Change
            end

            for v42, v43 in t5 do
                if v40(v43, v42 - 1, t5) == true then
                    return v43
                end
            end
        end
    end

    return nil
end

function self.isPointer(_, p49) -- line: 543
    if p49.UserInputType == Enum.UserInputType.Touch then
        return true
    end

    return p49.UserInputType == Enum.UserInputType.MouseButton1
end

function self.isSameInput(_, p51, p52) -- line: 546
    if p51.UserInputType == Enum.UserInputType.Touch then
        return p51 == p52
    end

    if p51.UserInputType == p52.UserInputType then
        return p51.KeyCode == p52.KeyCode
    end

    return false
end

function self.isKitAbilityInput(p53, p54) -- line: 552
    -- upvalues: Flamework (copy)
    if p53:getAimDevice(p54.UserInputType) == "gamepad" then
        return false
    end

    local abilities = p53.kitMeta.abilities

    if abilities ~= nil then
        local function v44(p55) -- line: 558
            -- upvalues: p54 (copy), Flamework (copy)
            local abilityId = p55.abilityId
            local v45 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(abilityId)

            if v45 ~= nil then
                v45 = v45.triggerConfig

                if v45 ~= nil then
                    v45 = v45.abilityType
                end
            end

            local v46 = if v45 then Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes(v45) else nil

            if v46 ~= nil then
                local v47 = false

                for v48, v49 in v46 do
                    local _ = v48 - 1

                    if v49 == p54.KeyCode or v49 == p54.UserInputType then
                        v47 = true
                        break
                    end
                end

                v46 = v47
            end

            if v46 == nil then
                v46 = false
            end

            return v46
        end

        local v50 = false

        for v51, v52 in abilities do
            if v44(v52, v51 - 1, abilities) then
                v50 = true
                break
            end
        end

        abilities = v50
    end

    if abilities == nil then
        abilities = false
    end

    return abilities
end

function self.startAim(p56, p57, p58, p59) -- line: 608
    -- upvalues: Flamework (copy), DeviceUtil (copy), Players (copy), fadeCharacterForProjectileAim (copy), AbilityId (copy), getSelectedTrap (copy), getTrapCount (copy)
    local v53 = if p59 == nil then getSelectedTrap(Players.LocalPlayer) else p59
    local Character, v54, v55

    if p56.currentAim then
        v55 = true
    elseif not p56:canUseAbilities() or Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):isAbilityBlocked(AbilityId.TRAPPER_THROW) then
        v55 = true
    else
        Character = Players.LocalPlayer.Character
        v54 = if Character ~= nil then Character.PrimaryPart else Character
        v55 = false
    end

    if v55 or not v54 or getTrapCount(Players.LocalPlayer, v53) <= 0 then
        return nil
    end

    local t6 = {
        released = false,
        character = Character,
        trapType = v53,
        source = p57,
        input = p58
    }
    local v56 = p56:getAimDevice(p58.UserInputType)

    if not v56 then
        v56 = if DeviceUtil.isMobileControls() then "touch" else "desktop"
    end

    t6.device = v56
    p56.currentAim = t6

    if p58.UserInputType == Enum.UserInputType.Touch then
        p56.previewMaid:GiveTask(fadeCharacterForProjectileAim(Character))
    end

    if p57 ~= "binding" then
        p56.previewMaid:GiveTask(p58:GetPropertyChangedSignal("UserInputState"):Connect(function() -- line: 639
            -- upvalues: p56 (copy), p58 (copy)
            if p58.UserInputState == Enum.UserInputState.Cancel then
                p56:releaseDirectInput(p58)
            end
        end))
    end

    p56:showPreview()
end

function self.getAimTarget(_, p61) -- line: 647
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), CollectionService (copy), UserInputService (copy), Workspace (copy), EntityUtil (copy), TrapperBalance (copy), canThrowTrap (copy), isTrapSurfaceNormal (copy)
    local PrimaryPart = p61.character.PrimaryPart
    local CurrentCamera = Workspace.CurrentCamera

    if not (PrimaryPart and CurrentCamera) then
        return nil
    end

    local MouseLocation = UserInputService:GetMouseLocation()
    local v57 = if p61.device == "desktop" then CurrentCamera:ScreenPointToRay(MouseLocation.X, MouseLocation.Y) else CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2)
    local v58 = RaycastParams.new()

    v58.FilterType = Enum.RaycastFilterType.Exclude

    local t7 = {
        CurrentCamera
    }
    local v59 = #t7
    local v60 = EntityUtil:getAllEntityInstances()
    local v61 = #v60

    table.move(v60, 1, v61, v59 + 1, t7)

    local v62 = v59 + v61
    local trapper_trap = CollectionService:GetTagged("trapper_trap")
    local v63 = #trapper_trap

    table.move(trapper_trap, 1, v63, v62 + 1, t7)

    local v64 = v62 + v63
    local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

    table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v64 + 1, t7)
    v58.FilterDescendantsInstances = t7

    local v65 = PrimaryPart.Position + Vector3.new(0, 1, 0)
    local v66 = GameQueryUtil:raycast(v57.Origin, v57.Direction * (TrapperBalance.PreviewRange + (v57.Origin - v65).Magnitude), v58)

    if not v66 then
        return nil
    end

    local v70 = Vector3.new(math.round(v66.Normal.X), math.round(v66.Normal.Y), (math.round(v66.Normal.Z)))
    local v71 = BlockEngine:getWorldPosition(BlockEngine:getBlockPosition(v66.Position + v70 * 0.15))
    local t8 = {
        origin = v65,
        target = v71,
        normal = v70
    }
    local v72 = isTrapSurfaceNormal(v70) and v66.Normal:Dot(v70) > 0.99 and canThrowTrap(v65, v71, function(p62, p63) -- line: 691
        -- upvalues: v58 (copy), GameQueryUtil (copy)
        return GameQueryUtil:raycast(p62, p63, v58)
    end, v70)

    t8.valid = v72

    return t8
end

function self.prepareRelease(p64, p65) -- line: 696
    local v73 = p64:getAimTarget(p65)

    p65.released = true

    local v74 = if v73 == nil then v73 else v73.valid
    local t9

    if v74 and p64:isAimValid(p65) then
        t9 = {
            trapType = p65.trapType,
            target = v73.target,
            normal = v73.normal
        }

        if p65.source == "item" then
            t9.fromItem = true
        else
            t9.fromItem = nil
        end
    end

    p65.payload = t9
    p64.previewMaid:DoCleaning()
end

function self.releaseDirectInput(p66, p67) -- line: 715
    -- upvalues: Flamework (copy), AbilityId (copy)
    if p67.UserInputState ~= Enum.UserInputState.End and p67.UserInputState ~= Enum.UserInputState.Cancel then
        return nil
    end

    if p66.heldPointerInput and p66:isSameInput(p66.heldPointerInput, p67) then
        p66.heldPointerInput = nil
    end

    local currentAim = p66.currentAim

    if not currentAim or currentAim.source == "binding" or currentAim.released or not p66:isSameInput(currentAim.input, p67) then
        return nil
    end

    if p67.UserInputState == Enum.UserInputState.Cancel then
        p66:cancelAim()

        return nil
    end

    p66:prepareRelease(currentAim)

    if currentAim.payload then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.TRAPPER_THROW, p67, currentAim.payload)
    end

    if p66.currentAim == currentAim then
        p66:cancelAim()
    end
end

function self.getPreviewColor(_, p69) -- line: 738
    -- upvalues: Players (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), getPlayerKitSkin (copy)
    local color = TrapperTrapMeta[p69.trapType].color
    local v75 = getTrapSkinConfig(p69.trapType, getPlayerKitSkin(Players.LocalPlayer))

    if v75 ~= nil then
        v75 = v75.burstEffect
    end

    if v75 == nil then
        v75 = TrapperTrapMeta[p69.trapType].burstEffect
    end

    local BurstColor = v75:GetAttribute("BurstColor")

    if typeof(BurstColor) == "Color3" then
        return BurstColor
    end

    return color
end

function self.showPreview(p70) -- line: 753
    -- upvalues: KnitClient (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ProjectilePreviewBeam (copy), TrapperBalance (copy), trapPreviewPosition (copy), trapSettleDuration (copy), trapSurfaceCFrame (copy), trapSurfacePosition (copy), trapThrowDuration (copy), ItemType (copy)
    local currentAim = p70.currentAim

    if not currentAim then
        return nil
    end

    local v76 = p70:getPreviewColor(currentAim)
    local v77 = make("Part", {
        Name = "TrapperLandingPreview",
        Size = Vector3.new(0.05, 2.7, 2.7),
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        CastShadow = false,
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Material = Enum.Material.Neon,
        Parent = Workspace
    })

    p70.previewMaid:GiveTask(v77)

    local v78 = if currentAim.trapType == ItemType.SNAP_TRAP then TrapperBalance.TriggerRadius elseif currentAim.trapType == ItemType.VENOM_TRAP then TrapperBalance.VenomTriggerRadius else TrapperBalance.ExplosionRadius

    local function v79(p71, p72) -- line: 774
        -- upvalues: p70 (copy), ReplicatedStorage (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Effects.CircleRing:Clone()

        clone.Name = p71
        clone.Anchored = true
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone.CastShadow = false
        clone.Transparency = 1
        clone.Size = Vector3.new(p72 * 2, 0.1, p72 * 2)

        local t10 = {}

        for v82, descendant in (clone:GetDescendants()) do
            local _ = v82 - 1

            if descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = 1

                if descendant.Name ~= "SolidCircle" then
                    table.insert(t10, descendant)
                end
            elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
                descendant.Enabled = false
            end
        end

        clone.Parent = Workspace
        p70.previewMaid:GiveTask(clone)

        return {
            ring = clone,
            images = t10
        }
    end

    local v83 = v79("TrapperRadiusPreview", v78)
    local v84 = if currentAim.trapType == ItemType.VENOM_TRAP then v79("TrapperVenomEffectPreview", TrapperBalance.VenomRadius) else nil

    local function v85(p73, p74, p75) -- line: 809
        for _, v86 in p73 do
            v86.ImageColor3 = p74
            v86.ImageTransparency = p75
        end
    end

    local target = nil
    local normal = nil
    local t11 = {}
    local n1 = 0
    local v87 = false

    while true do
        if v87 then
            n1 += 1
        else
            v87 = true
        end

        if n1 < 3 then
            local v88 = ProjectilePreviewBeam.new(Workspace)

            v88.beam.Enabled = false
            table.insert(t11, v88)
            p70.previewMaid:GiveTask(v88)
            continue
        end

        break
    end

    RunService:BindToRenderStep("trapper-aim-preview", Enum.RenderPriority.Camera.Value + 1, function() -- line: 837
        -- upvalues: p70 (copy), v76 (copy), v77 (copy), v83 (copy), target (ref), normal (ref), t11 (copy), v84 (copy), KnitClient (copy), Workspace (copy), TrapperBalance (copy), trapPreviewPosition (copy), trapSettleDuration (copy), trapSurfaceCFrame (copy), trapSurfacePosition (copy), trapThrowDuration (copy), ItemType (copy)
        local currentAim = p70.currentAim

        if not (currentAim and p70:isAimValid(currentAim)) then
            p70:cancelAim()

            return nil
        end

        local v90 = p70:getAimTarget(currentAim)
        local CurrentCamera = Workspace.CurrentCamera

        if not v90 or not CurrentCamera or (v90.target - v90.origin).Magnitude > TrapperBalance.PreviewRange then
            v77.Transparency = 1

            for _, v91 in v83.images do
                v91.ImageColor3 = v76
                v91.ImageTransparency = 1
            end

            if v84 then
                for _, v92 in v84.images do
                    v92.ImageColor3 = v76
                    v92.ImageTransparency = 1
                end
            end

            for _, v93 in t11 do
                v93.beam.Enabled = false
            end

            return nil
        end

        v77.Transparency = 0.35

        local v94 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
        local v95 = if v94 then CurrentCamera.CFrame:PointToWorldSpace((Vector3.new(0.8, -0.6, -1))) - trapSurfacePosition(v90.origin, v90.normal) else Vector3.new(0, 0, 0)

        local function v96(p76) -- line: 873
            -- upvalues: v90 (copy), v95 (copy), trapPreviewPosition (copy)
            return trapPreviewPosition(v90.origin, v90.target, v90.normal, p76, v95)
        end

        local v97 = if v90.valid then v76 else Color3.fromRGB(255, 73, 73)

        v77.Color = v97
        v77.CFrame = trapSurfaceCFrame(trapSurfacePosition(v90.target, v90.normal), v90.normal) * CFrame.Angles(0, 0, 1.5707963267948966)

        local v100 = not target or not normal

        if not v100 then
            local v101 = (target - v90.target).Magnitude > 0.001

            if not v101 then
                v101 = (normal - v90.normal).Magnitude > 0.001
            end

            v100 = v101
        end

        if v100 then
            local v104 = trapSurfaceCFrame(trapSurfacePosition(v90.target, v90.normal) + v90.normal * 0.03, v90.normal)

            v83.ring:PivotTo(v104)

            if v84 ~= nil then
                v84.ring:PivotTo(v104)
            end

            target = v90.target
            normal = v90.normal
        end

        local v105 = if not v90.valid then v97 elseif currentAim.trapType == ItemType.EXPLOSIVE_TRAP then v76 else Color3.fromRGB(255, 255, 255)

        for _, v106 in v83.images do
            v106.ImageColor3 = v105
            v106.ImageTransparency = 0.2
        end

        if v84 then
            for _, v107 in v84.images do
                v107.ImageColor3 = v97
                v107.ImageTransparency = 0.35
            end
        end

        local v108 = trapThrowDuration(v90.origin, v90.target)
        local v109 = trapSettleDuration(v90.normal)
        local v110 = v108 + v109
        local t12 = {
            0,
            v108 / v110,
            (v108 + v109 * TrapperBalance.LandingBounceFraction) / v110,
            1
        }
        local v111 = false
        local n2 = 0

        while true do
            if v111 then
                n2 += 1
            else
                v111 = true
            end

            if n2 < #t11 then
                local v112 = t12[n2 + 1]
                local v113 = t12[n2 + 1 + 1]
                local v114 = t11[n2 + 1]
                local v115 = trapPreviewPosition(v90.origin, v90.target, v90.normal, v112, v95)
                local v116 = (v112 + v113) / 2

                v114:update(v115, trapPreviewPosition(v90.origin, v90.target, v90.normal, v116, v95), v96(v113))

                local beam = t11[n2 + 1].beam

                beam.Color = ColorSequence.new(v97)

                if v94 then
                    local t13 = {}
                    local n3 = 0
                    local v117 = false

                    while true do
                        if v117 then
                            n3 += 1
                        else
                            v117 = true
                        end

                        if n3 <= 16 then
                            local v118 = n3 / 16
                            local v119 = v112 + (v113 - v112) * v118
                            local v120 = trapPreviewPosition(v90.origin, v90.target, v90.normal, v119, v95)
                            local v121 = -CurrentCamera.CFrame:PointToObjectSpace(v120).Z

                            table.insert(t13, (NumberSequenceKeypoint.new(v118, 1 - math.clamp((v121 - 0.25) / 0.75, 0, 1) * 0.65)))
                            continue
                        end

                        break
                    end

                    beam.Transparency = NumberSequence.new(t13)
                else
                    beam.Transparency = NumberSequence.new(0.35)
                end

                continue
            end

            break
        end
    end)
    p70.previewMaid:GiveTask(function() -- line: 958
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("trapper-aim-preview")
    end)
end

function self.cancelAim(p77) -- line: 962
    p77.currentAim = nil
    p77.previewMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
