-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, MobileTouchType = out.DeviceUtil, out.GameQueryUtil, out.MobileTouchType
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
local canThrowTrap, getSelectedTrap, getTrapCount, isTrapSurfaceNormal = v2.canThrowTrap, v2.getSelectedTrap, v2.getTrapCount, v2.isTrapSurfaceNormal
local isTrapperTrap, trapPreviewPosition, trapSettleDuration, trapSurfaceCFrame = v2.isTrapperTrap, v2.trapPreviewPosition, v2.trapSettleDuration, v2.trapSurfaceCFrame
local trapSurfacePosition, trapThrowDuration = v2.trapSurfacePosition, v2.trapThrowDuration
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local TrapperStock = RuntimeLib.import(script, script.Parent, "ui", "trapper-stock").TrapperStock
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "TrapperController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.TRAPPER)
    p1.Name = "TrapperController"
    p1.active = false
    p1.activationId = 0
    p1.previewMaid = Maid.new()
end

function self.onKitLocalActivated(p2, p3) -- line: 68
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), src (copy), TrapperStock (copy)
    p2.active = true
    p2.activationId += 1

    local activationId = p2.activationId

    p3:GiveTask(function() -- line: 72
        -- upvalues: p2 (copy)
        p2.active = false
        p2.heldAbilityInput = nil
        p2.heldPointerInput = nil
        p2:cancelAim()
    end)
    p2:bindItemInput(p3)
    p2:setupAimCancellation(p3)
    p2:bindAbilityInput(p3)
    task.spawn(function() -- line: 81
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
                OnSelect = function(p4, p5) -- OnSelect | line: 112
                    -- upvalues: p2 (copy)
                    return p2:selectTrap(p4, p5)
                end
            }), v6)

            if not p2.active or p2.activationId ~= activationId then
                src.unmount(v7)
            else
                p3:GiveTask(function() -- line: 120
                    -- upvalues: v7 (copy), src (copy)
                    return src.unmount(v7)
                end)
            end
        else
            local v8 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(TrapperStock, {
                OnSelect = function(p6, p7) -- OnSelect | line: 85
                    -- upvalues: p2 (copy)
                    return p2:selectTrap(p6, p7)
                end
            }))

            if p2.active and p2.activationId == activationId then
                p3:GiveTask(function() -- line: 120
                    -- upvalues: src (copy), v8 (copy)
                    return src.unmount(v8)
                end)
            else
                src.unmount(v8)
            end
        end
    end)
end

function self.onInnateAbilityEnabled(p8, p9, _) -- line: 126
    -- upvalues: Flamework (copy), AbilityId (copy)
    local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(p9.abilityId)

    if not v9 then
        return nil
    end

    local triggerConfig = v9.triggerConfig

    if triggerConfig ~= nil then
        triggerConfig = triggerConfig.abilityButton
    end

    if p9.abilityId == AbilityId.TRAPPER_SWITCH and triggerConfig then
        triggerConfig.onActivated = function(p11) -- line: 137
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

    v9.getExtraData = function() -- line: 147
        -- upvalues: p8 (copy)
        local currentAim = p8.currentAim

        if currentAim ~= nil then
            currentAim = currentAim.released
        end

        return if currentAim then p8.currentAim.payload else nil
    end

    v9.maid:GiveTask(function() -- line: 154
        -- upvalues: p8 (copy)
        p8.heldAbilityInput = nil
        p8.heldPointerInput = nil
        p8:cancelAim()
    end)

    if triggerConfig then
        triggerConfig.onActivated = function(p12) -- line: 160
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

function self.onKitLocalDeactivated(p13) -- line: 187
    p13:cancelAim()
end

function self.onKitReplicationActivated(_, _) -- line: 190
end

function self.onKitReplicationDeactivated(_) -- line: 192
end

function self.onAbilityUsed(p17, p18, p19) -- line: 194
    -- upvalues: Players (copy), AbilityId (copy)
    if p18 == Players.LocalPlayer.Character and p19.ability == AbilityId.TRAPPER_SWITCH then
        p17:cancelAim()
    end
end

function self.bindItemInput(p20, p21) -- line: 199
    -- upvalues: Flamework (copy), MobileTouchType (copy), ClientStore (copy)
    local v10 = ClientStore.changed:connect(function(p22, p23) -- line: 200
        -- upvalues: p20 (copy)
        local currentAim = p20.currentAim

        if currentAim ~= nil then
            currentAim = currentAim.source
        end

        local v11 = currentAim == "item"

        if v11 then
            local hand = p22.Inventory.observedInventory.inventory.hand

            if hand ~= nil then
                hand = hand.tool
            end

            local hand2 = p23.Inventory.observedInventory.inventory.hand

            if hand2 ~= nil then
                hand2 = hand2.tool
            end

            v11 = hand ~= hand2
        end

        if v11 then
            p20:cancelAim()
        end
    end)

    p21:GiveTask(function() -- line: 221
        -- upvalues: v10 (copy)
        return v10:disconnect()
    end)
    p21:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "trapper-throw-held-item",
        boundFunction = function(_, p25, p26) -- boundFunction | line: 227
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
                local v13 = p20:getHeldTrap()

                if p20.active and v13 and not p20:isKitAbilityInput(p26) then
                    if p25 == Enum.UserInputState.Begin then
                        p20:startAim("item", p26, v13)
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

function self.setupAimCancellation(p27, p28) -- line: 259
    -- upvalues: Players (copy), UserInputService (copy), ClientSyncEvents (copy), getSelectedTrap (copy), MatchState (copy)
    p28:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function() -- line: 260
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TrapperSelectedTrap"):Connect(function() -- line: 263
        -- upvalues: p27 (copy), Players (copy), getSelectedTrap (copy)
        if p27.currentAim and p27.currentAim.trapType ~= getSelectedTrap(Players.LocalPlayer) then
            p27:cancelAim()
        end
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Eliminated"):Connect(function() -- line: 268
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TrapperEliminated"):Connect(function() -- line: 271
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.WindowFocusReleased:Connect(function() -- line: 274
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.WindowFocused:Connect(function() -- line: 277
        -- upvalues: p27 (copy), UserInputService (copy)
        if not p27:getHeldActionInput() then
            p27.heldAbilityInput = nil
        end

        local heldPointerInput = p27.heldPointerInput

        if heldPointerInput ~= nil then
            heldPointerInput = heldPointerInput.UserInputState
        end

        local v14 = heldPointerInput == Enum.UserInputState.End
        local v15

        if v14 then
            v15 = v14
        else
            local heldPointerInput = p27.heldPointerInput

            if heldPointerInput ~= nil then
                heldPointerInput = heldPointerInput.UserInputState
            end

            local v16 = heldPointerInput == Enum.UserInputState.Cancel

            if v16 then
                v15 = v16
            else
                local heldPointerInput = p27.heldPointerInput

                if heldPointerInput ~= nil then
                    heldPointerInput = heldPointerInput.UserInputType
                end

                v15 = heldPointerInput == Enum.UserInputType.MouseButton1 and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            end
        end

        if v15 then
            p27.heldPointerInput = nil
        end
    end))
    p28:GiveTask(UserInputService.TextBoxFocused:Connect(function() -- line: 308
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.GamepadConnected:Connect(function() -- line: 311
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.GamepadDisconnected:Connect(function() -- line: 314
        -- upvalues: p27 (copy)
        return p27:cancelAim()
    end))
    p28:GiveTask(UserInputService.LastInputTypeChanged:Connect(function(p29) -- line: 317
        -- upvalues: p27 (copy)
        local v17 = p27:getAimDevice(p29)

        if v17 and p27.currentAim and v17 ~= p27.currentAim.device then
            p27:cancelAim()
        end
    end))
    p28:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p30) -- line: 323
        -- upvalues: p27 (copy), MatchState (copy)
        if p30.matchState ~= MatchState.RUNNING then
            p27:cancelAim()
        end
    end))
end

function self.bindAbilityInput(p31, p32) -- line: 329
    -- upvalues: UserInputService (copy), ClientSyncEvents (copy), AbilityId (copy)
    p32:GiveTask(UserInputService.InputEnded:Connect(function(p33) -- line: 330
        -- upvalues: p31 (copy)
        p31:releaseDirectInput(p33)

        local heldAbilityInput = p31.heldAbilityInput

        if heldAbilityInput and p31:isSameInput(heldAbilityInput, p33) then
            task.defer(function() -- line: 335
                -- upvalues: heldAbilityInput (copy), p31 (copy)
                if p31.heldAbilityInput == heldAbilityInput then
                    p31.heldAbilityInput = nil
                end
            end)
        end
    end))
    p32:GiveTask(ClientSyncEvents.AbilityInputStateChanged:connect(function(p34) -- line: 342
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

            local v18 = p31:getHeldActionInput()

            if not v18 then
                return nil
            end

            p31.heldAbilityInput = v18
            p31:startAim("binding", v18)
        elseif p34.inputState == Enum.UserInputState.End then
            p31.heldAbilityInput = nil

            local currentAim = p31.currentAim

            if not currentAim or currentAim.source ~= "binding" or currentAim.released then
                return nil
            end

            p31:prepareRelease(currentAim)
            task.defer(function() -- line: 368
                -- upvalues: currentAim (copy), p31 (copy)
                if p31.currentAim == currentAim then
                    p31:cancelAim()
                end
            end)
        else
            local v19 = p34.inputState == Enum.UserInputState.Cancel

            if v19 then
                local currentAim = p31.currentAim

                if currentAim ~= nil then
                    currentAim = currentAim.source
                end

                v19 = currentAim == "binding"
            end

            if v19 then
                p31:cancelAim()
            end
        end
    end))
    p32:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p35) -- line: 387
        -- upvalues: p31 (copy), AbilityId (copy)
        local abilities = p31.kitMeta.abilities

        if abilities ~= nil then
            local v20 = false

            for v21, v22 in abilities do
                local _ = v21 - 1

                if v22.abilityId == p35.ability then
                    v20 = true
                    break
                end
            end

            abilities = v20
        end

        if abilities then
            if p31:canUseAbilities() then
                if p35.ability == AbilityId.TRAPPER_THROW then
                    local currentAim = p31.currentAim

                    if not (if currentAim == nil then currentAim else currentAim.released) or not currentAim.payload or not p31:isAimValid(currentAim) then
                        p35:setCancelled(true)
                    end
                end

                return
            end

            p35:setCancelled(true)
        end

        return nil
    end))
end

function self.selectTrap(p36, p37, p38) -- line: 428
    -- upvalues: Flamework (copy), AbilityId (copy)
    if not p36:canUseAbilities() then
        return nil
    end

    p36:cancelAim()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.TRAPPER_SWITCH, p38, {
        trapType = p37
    })
end

function self.canUseAbilities(p39) -- line: 437
    -- upvalues: KnitClient (copy), Players (copy), EntityUtil (copy), MatchState (copy)
    local active = p39.active and Players.LocalPlayer:GetAttribute("Eliminated") ~= true and Players.LocalPlayer:GetAttribute("TrapperEliminated") ~= true and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING

    if not active then
        return active
    end

    local v23 = EntityUtil:getLocalPlayerEntity()

    if v23 ~= nil then
        v23 = v23:isAlive()
    end

    return v23 == true
end

function self.isAimValid(p40, p41) -- line: 448
    -- upvalues: Players (copy), getSelectedTrap (copy), getTrapCount (copy)
    local v24 = p40:canUseAbilities()
    local v25, v26

    if v24 then
        if Players.LocalPlayer.Character == p41.character then
            v25 = if p41.source == "item" then p40:getHeldTrap() else getSelectedTrap(Players.LocalPlayer)
            v26 = v25 == p41.trapType and getTrapCount(Players.LocalPlayer, p41.trapType) > 0
        else
            v26 = false
        end
    else
        v26 = v24
    end

    return v26
end

function self.getHeldTrap(_) -- line: 451
    -- upvalues: EntityUtil (copy), isTrapperTrap (copy)
    local v27 = EntityUtil:getLocalPlayerEntity()

    if v27 ~= nil then
        v27 = v27:getItemInHand()
    end

    return if v27 and v27:GetAttribute("Amount") > 0 and isTrapperTrap(v27.Name) then v27.Name else nil
end

function self.getAimDevice(_, p44) -- line: 459
    if p44 == Enum.UserInputType.Touch then
        return "touch"
    end

    if string.sub(p44.Name, 1, 7) == "Gamepad" then
        return "gamepad"
    end

    local v28 = p44 == Enum.UserInputType.Keyboard
    local v29 = if not v28 then string.sub(p44.Name, 1, 5) == "Mouse" else nil

    return if v28 or v29 then "desktop" else nil
end

function self.getHeldActionInput(_, p46) -- line: 471
    -- upvalues: Flamework (copy), UserInputService (copy), AbilityId (copy)
    local v30 = if p46 == nil then AbilityId.TRAPPER_THROW else p46
    local v31 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v30)

    if v31 ~= nil then
        v31 = v31.triggerConfig

        if v31 ~= nil then
            v31 = v31.abilityType
        end
    end

    if v31 then
        local v32 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes(v31)

        if v32 then
            local t5 = {}
            local v33 = #t5
            local KeysPressed = UserInputService:GetKeysPressed()
            local v34 = #KeysPressed

            table.move(KeysPressed, 1, v34, v33 + 1, t5)

            local v35 = v33 + v34
            local MouseButtonsPressed = UserInputService:GetMouseButtonsPressed()

            table.move(MouseButtonsPressed, 1, #MouseButtonsPressed, v35 + 1, t5)

            for _, v36 in UserInputService:GetConnectedGamepads() do
                for _, v37 in UserInputService:GetGamepadState(v36) do
                    table.insert(t5, v37)
                end
            end

            local function v38(p47) -- line: 504
                -- upvalues: v32 (copy)
                local KeyCode = p47.KeyCode
                local v39 = table.find(v32, KeyCode) ~= nil

                if not v39 then
                    local UserInputType = p47.UserInputType

                    v39 = table.find(v32, UserInputType) ~= nil
                end

                if not v39 then
                    return v39
                end

                if p47.UserInputState == Enum.UserInputState.Begin then
                    return true
                end

                return p47.UserInputState == Enum.UserInputState.Change
            end

            for v40, v41 in t5 do
                if v38(v41, v40 - 1, t5) == true then
                    return v41
                end
            end
        end
    end

    return nil
end

function self.isPointer(_, p49) -- line: 528
    if p49.UserInputType == Enum.UserInputType.Touch then
        return true
    end

    return p49.UserInputType == Enum.UserInputType.MouseButton1
end

function self.isSameInput(_, p51, p52) -- line: 531
    if p51.UserInputType == Enum.UserInputType.Touch then
        return p51 == p52
    end

    if p51.UserInputType == p52.UserInputType then
        return p51.KeyCode == p52.KeyCode
    end

    return false
end

function self.isKitAbilityInput(p53, p54) -- line: 537
    -- upvalues: Flamework (copy)
    if p53:getAimDevice(p54.UserInputType) == "gamepad" then
        return false
    end

    local abilities = p53.kitMeta.abilities

    if abilities ~= nil then
        local function v42(p55) -- line: 543
            -- upvalues: p54 (copy), Flamework (copy)
            local abilityId = p55.abilityId
            local v43 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(abilityId)

            if v43 ~= nil then
                v43 = v43.triggerConfig

                if v43 ~= nil then
                    v43 = v43.abilityType
                end
            end

            local v44 = if v43 then Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes(v43) else nil

            if v44 ~= nil then
                local v45 = false

                for v46, v47 in v44 do
                    local _ = v46 - 1

                    if v47 == p54.KeyCode or v47 == p54.UserInputType then
                        v45 = true
                        break
                    end
                end

                v44 = v45
            end

            if v44 == nil then
                v44 = false
            end

            return v44
        end

        local v48 = false

        for v49, v50 in abilities do
            if v42(v50, v49 - 1, abilities) then
                v48 = true
                break
            end
        end

        abilities = v48
    end

    if abilities == nil then
        abilities = false
    end

    return abilities
end

function self.startAim(p56, p57, p58, p59) -- line: 593
    -- upvalues: Flamework (copy), DeviceUtil (copy), Players (copy), fadeCharacterForProjectileAim (copy), AbilityId (copy), getSelectedTrap (copy), getTrapCount (copy)
    local v51 = if p59 == nil then getSelectedTrap(Players.LocalPlayer) else p59
    local Character, v52, v53

    if p56.currentAim then
        v53 = true
    elseif not p56:canUseAbilities() or Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):isAbilityBlocked(AbilityId.TRAPPER_THROW) then
        v53 = true
    else
        Character = Players.LocalPlayer.Character
        v52 = if Character ~= nil then Character.PrimaryPart else Character
        v53 = false
    end

    if v53 or not v52 or getTrapCount(Players.LocalPlayer, v51) <= 0 then
        return nil
    end

    local t6 = {
        released = false,
        character = Character,
        trapType = v51,
        source = p57,
        input = p58
    }
    local v54 = p56:getAimDevice(p58.UserInputType)

    if not v54 then
        v54 = if DeviceUtil.isMobileControls() then "touch" else "desktop"
    end

    t6.device = v54
    p56.currentAim = t6

    if p58.UserInputType == Enum.UserInputType.Touch then
        p56.previewMaid:GiveTask(fadeCharacterForProjectileAim(Character))
    end

    if p57 ~= "binding" then
        p56.previewMaid:GiveTask(p58:GetPropertyChangedSignal("UserInputState"):Connect(function() -- line: 624
            -- upvalues: p56 (copy), p58 (copy)
            if p58.UserInputState == Enum.UserInputState.Cancel then
                p56:releaseDirectInput(p58)
            end
        end))
    end

    p56:showPreview()
end

function self.getAimTarget(_, p61) -- line: 632
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), CollectionService (copy), UserInputService (copy), Workspace (copy), EntityUtil (copy), TrapperBalance (copy), canThrowTrap (copy), isTrapSurfaceNormal (copy)
    local PrimaryPart = p61.character.PrimaryPart
    local CurrentCamera = Workspace.CurrentCamera

    if not (PrimaryPart and CurrentCamera) then
        return nil
    end

    local MouseLocation = UserInputService:GetMouseLocation()
    local v55 = if p61.device == "desktop" then CurrentCamera:ScreenPointToRay(MouseLocation.X, MouseLocation.Y) else CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2)
    local v56 = RaycastParams.new()

    v56.FilterType = Enum.RaycastFilterType.Exclude

    local t7 = {
        CurrentCamera
    }
    local v57 = #t7
    local v58 = EntityUtil:getAllEntityInstances()
    local v59 = #v58

    table.move(v58, 1, v59, v57 + 1, t7)

    local v60 = v57 + v59
    local trapper_trap = CollectionService:GetTagged("trapper_trap")
    local v61 = #trapper_trap

    table.move(trapper_trap, 1, v61, v60 + 1, t7)

    local v62 = v60 + v61
    local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

    table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v62 + 1, t7)
    v56.FilterDescendantsInstances = t7

    local v63 = PrimaryPart.Position + Vector3.new(0, 1, 0)
    local v64 = GameQueryUtil:raycast(v55.Origin, v55.Direction * (TrapperBalance.PreviewRange + (v55.Origin - v63).Magnitude), v56)

    if not v64 then
        return nil
    end

    local v68 = Vector3.new(math.round(v64.Normal.X), math.round(v64.Normal.Y), (math.round(v64.Normal.Z)))
    local v69 = BlockEngine:getWorldPosition(BlockEngine:getBlockPosition(v64.Position + v68 * 0.15))
    local t8 = {
        origin = v63,
        target = v69,
        normal = v68
    }
    local v70 = isTrapSurfaceNormal(v68) and v64.Normal:Dot(v68) > 0.99 and canThrowTrap(v63, v69, function(p62, p63) -- line: 676
        -- upvalues: v56 (copy), GameQueryUtil (copy)
        return GameQueryUtil:raycast(p62, p63, v56)
    end, v68)

    t8.valid = v70

    return t8
end

function self.prepareRelease(p64, p65) -- line: 681
    local v71 = p64:getAimTarget(p65)

    p65.released = true

    local v72 = if v71 == nil then v71 else v71.valid
    local t9

    if v72 and p64:isAimValid(p65) then
        t9 = {
            trapType = p65.trapType,
            target = v71.target,
            normal = v71.normal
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

function self.releaseDirectInput(p66, p67) -- line: 700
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

function self.getPreviewColor(_, p69) -- line: 723
    -- upvalues: Players (copy), TrapperTrapMeta (copy), getTrapSkinConfig (copy), getPlayerKitSkin (copy)
    local color = TrapperTrapMeta[p69.trapType].color
    local v73 = getTrapSkinConfig(p69.trapType, getPlayerKitSkin(Players.LocalPlayer))

    if v73 ~= nil then
        v73 = v73.burstEffect
    end

    if v73 == nil then
        v73 = TrapperTrapMeta[p69.trapType].burstEffect
    end

    local BurstColor = v73:GetAttribute("BurstColor")

    if typeof(BurstColor) == "Color3" then
        return BurstColor
    end

    return color
end

function self.showPreview(p70) -- line: 738
    -- upvalues: KnitClient (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ProjectilePreviewBeam (copy), TrapperBalance (copy), trapPreviewPosition (copy), trapSettleDuration (copy), trapSurfaceCFrame (copy), trapSurfacePosition (copy), trapThrowDuration (copy), ItemType (copy)
    local currentAim = p70.currentAim

    if not currentAim then
        return nil
    end

    local v74 = p70:getPreviewColor(currentAim)
    local v75 = make("Part", {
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

    p70.previewMaid:GiveTask(v75)

    local v76 = if currentAim.trapType == ItemType.SNAP_TRAP then TrapperBalance.TriggerRadius elseif currentAim.trapType == ItemType.VENOM_TRAP then TrapperBalance.VenomTriggerRadius else TrapperBalance.ExplosionRadius

    local function v77(p71, p72) -- line: 759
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

        for v80, descendant in (clone:GetDescendants()) do
            local _ = v80 - 1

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

    local v81 = v77("TrapperRadiusPreview", v76)
    local v82 = if currentAim.trapType == ItemType.VENOM_TRAP then v77("TrapperVenomEffectPreview", TrapperBalance.VenomRadius) else nil

    local function v83(p73, p74, p75) -- line: 794
        for _, v84 in p73 do
            v84.ImageColor3 = p74
            v84.ImageTransparency = p75
        end
    end

    local target = nil
    local normal = nil
    local t11 = {}
    local n1 = 0
    local v85 = false

    while true do
        if v85 then
            n1 += 1
        else
            v85 = true
        end

        if n1 < 3 then
            local v86 = ProjectilePreviewBeam.new(Workspace)

            v86.beam.Enabled = false
            table.insert(t11, v86)
            p70.previewMaid:GiveTask(v86)
            continue
        end

        break
    end

    RunService:BindToRenderStep("trapper-aim-preview", Enum.RenderPriority.Camera.Value + 1, function() -- line: 822
        -- upvalues: p70 (copy), v74 (copy), v75 (copy), v81 (copy), target (ref), normal (ref), t11 (copy), v82 (copy), KnitClient (copy), Workspace (copy), TrapperBalance (copy), trapPreviewPosition (copy), trapSettleDuration (copy), trapSurfaceCFrame (copy), trapSurfacePosition (copy), trapThrowDuration (copy), ItemType (copy)
        local currentAim = p70.currentAim

        if not (currentAim and p70:isAimValid(currentAim)) then
            p70:cancelAim()

            return nil
        end

        local v88 = p70:getAimTarget(currentAim)
        local CurrentCamera = Workspace.CurrentCamera

        if not v88 or not CurrentCamera or (v88.target - v88.origin).Magnitude > TrapperBalance.PreviewRange then
            v75.Transparency = 1

            for _, v89 in v81.images do
                v89.ImageColor3 = v74
                v89.ImageTransparency = 1
            end

            if v82 then
                for _, v90 in v82.images do
                    v90.ImageColor3 = v74
                    v90.ImageTransparency = 1
                end
            end

            for _, v91 in t11 do
                v91.beam.Enabled = false
            end

            return nil
        end

        v75.Transparency = 0.35

        local v92 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
        local v93 = if v92 then CurrentCamera.CFrame:PointToWorldSpace((Vector3.new(0.8, -0.6, -1))) - trapSurfacePosition(v88.origin, v88.normal) else Vector3.new(0, 0, 0)

        local function v94(p76) -- line: 858
            -- upvalues: v88 (copy), v93 (copy), trapPreviewPosition (copy)
            return trapPreviewPosition(v88.origin, v88.target, v88.normal, p76, v93)
        end

        local v95 = if v88.valid then v74 else Color3.fromRGB(255, 73, 73)

        v75.Color = v95
        v75.CFrame = trapSurfaceCFrame(trapSurfacePosition(v88.target, v88.normal), v88.normal) * CFrame.Angles(0, 0, 1.5707963267948966)

        local v98 = not target or not normal

        if not v98 then
            local v99 = (target - v88.target).Magnitude > 0.001

            if not v99 then
                v99 = (normal - v88.normal).Magnitude > 0.001
            end

            v98 = v99
        end

        if v98 then
            local v102 = trapSurfaceCFrame(trapSurfacePosition(v88.target, v88.normal) + v88.normal * 0.03, v88.normal)

            v81.ring:PivotTo(v102)

            if v82 ~= nil then
                v82.ring:PivotTo(v102)
            end

            target = v88.target
            normal = v88.normal
        end

        local v103 = if not v88.valid then v95 elseif currentAim.trapType == ItemType.EXPLOSIVE_TRAP then v74 else Color3.fromRGB(255, 255, 255)

        for _, v104 in v81.images do
            v104.ImageColor3 = v103
            v104.ImageTransparency = 0.2
        end

        if v82 then
            for _, v105 in v82.images do
                v105.ImageColor3 = v95
                v105.ImageTransparency = 0.35
            end
        end

        local v106 = trapThrowDuration(v88.origin, v88.target)
        local v107 = trapSettleDuration(v88.normal)
        local v108 = v106 + v107
        local t12 = {
            0,
            v106 / v108,
            (v106 + v107 * TrapperBalance.LandingBounceFraction) / v108,
            1
        }
        local v109 = false
        local n2 = 0

        while true do
            if v109 then
                n2 += 1
            else
                v109 = true
            end

            if n2 < #t11 then
                local v110 = t12[n2 + 1]
                local v111 = t12[n2 + 1 + 1]
                local v112 = t11[n2 + 1]
                local v113 = trapPreviewPosition(v88.origin, v88.target, v88.normal, v110, v93)
                local v114 = (v110 + v111) / 2

                v112:update(v113, trapPreviewPosition(v88.origin, v88.target, v88.normal, v114, v93), v94(v111))

                local beam = t11[n2 + 1].beam

                beam.Color = ColorSequence.new(v95)

                if v92 then
                    local t13 = {}
                    local n3 = 0
                    local v115 = false

                    while true do
                        if v115 then
                            n3 += 1
                        else
                            v115 = true
                        end

                        if n3 <= 16 then
                            local v116 = n3 / 16
                            local v117 = v110 + (v111 - v110) * v116
                            local v118 = trapPreviewPosition(v88.origin, v88.target, v88.normal, v117, v93)
                            local v119 = -CurrentCamera.CFrame:PointToObjectSpace(v118).Z

                            table.insert(t13, (NumberSequenceKeypoint.new(v116, 1 - math.clamp((v119 - 0.25) / 0.75, 0, 1) * 0.65)))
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
    p70.previewMaid:GiveTask(function() -- line: 943
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("trapper-aim-preview")
    end)
end

function self.cancelAim(p77) -- line: 947
    p77.currentAim = nil
    p77.previewMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
