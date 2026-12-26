-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, MobileButton, getLegacyMobileLayoutDimensions = out.DeviceUtil, out.GameCoreClientSyncEvents, out.MobileButton, out.getLegacyMobileLayoutDimensions
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BaseWeaponBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "base-weapon", "base-weapon-balance").BaseWeaponBalance
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ping", "ping-type")
local PING_SLOTS, PingType, Pings, getPingFromSlot = v2.PING_SLOTS, v2.PingType, v2.Pings, v2.getPingFromSlot
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local SprintUI = RuntimeLib.import(script, script.Parent.Parent.Parent, "sprint", "ui", "sprint-ui").SprintUI
local MoveMountMobileUI = RuntimeLib.import(script, script.Parent, "move-mount-mobile-ui").MoveMountMobileUI
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v3(p1, p2) -- line: 35
    -- upvalues: Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), MobileButton (copy), getLegacyMobileLayoutDimensions (copy), KnitClient (copy), v1 (copy), Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), ClientStore (copy), EntityUtil (copy), BedwarsImageId (copy), BaseWeaponBalance (copy), getItemMeta (copy), PING_SLOTS (copy), PingType (copy), Pings (copy), getPingFromSlot (copy), Setting (copy), PlaceUtil (copy), SprintUI (copy), MoveMountMobileUI (copy), images (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v4, v5 = useState(PingType.GENERIC)
    local v6, v7 = useState(true)
    local v8 = useValue(Maid.new())
    local v9, v10 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().Ping else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("Ping"))
    local v11, v12 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().SwordSwing else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("SwordSwing"))
    local v13, v14 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().Interact else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("Interact"))
    local v15, v16 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().AutoBridge else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("AutoBridge"))
    local v17, v18 = useState(false)
    local v19, v20 = useState(false)
    local v21 = false
    local v22
    local n1 = 0

    useEffect(function() -- line: 51
        -- upvalues: p1 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy), v18 (copy), v20 (copy), Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy), Maid (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v23 = Maid.new()
        local v24 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")

        v18(Players.LocalPlayer:GetAttribute("TutorialHighlightedAutoBridge") == true)

        local v25 = KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():andThen(function() -- line: 58
            -- upvalues: v24 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy)
            v10(v24:getLayoutDimensions("Ping"))
            v12(v24:getLayoutDimensions("SwordSwing"))
            v14(v24:getLayoutDimensions("Interact"))
            v16(v24:getLayoutDimensions("AutoBridge"))
        end)

        v23:GiveTask(function() -- line: 64
            -- upvalues: v25 (copy)
            return v25:cancel()
        end)
        v23:GiveTask(GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 67
            -- upvalues: v24 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy)
            v10(v24:getLayoutDimensions("Ping"))
            v12(v24:getLayoutDimensions("SwordSwing"))
            v14(v24:getLayoutDimensions("Interact"))
            v16(v24:getLayoutDimensions("AutoBridge"))
        end))
        v23:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TutorialHighlightedAutoBridge"):Connect(function() -- line: 73
            -- upvalues: v18 (copy), Players (copy)
            v18(Players.LocalPlayer:GetAttribute("TutorialHighlightedAutoBridge") == true)
        end))
        v23:GiveTask(p1.isMoveMountEnabledSignal:Connect(function(p3) -- line: 76
            -- upvalues: v20 (copy)
            v20(p3)
        end))

        return function() -- line: 79
            -- upvalues: v23 (copy)
            return v23:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 83
        -- upvalues: v7 (copy), KnitClient (copy), ClientSyncEvents (copy), Setting (copy)
        KnitClient.Controllers.SettingsController:waitForSettingsAsync():andThen(function(p4) -- line: 85
            -- upvalues: v7 (copy), Setting (copy)
            v7(p4[Setting.MOBILE_SWORD_HOLD])
        end)
        ClientSyncEvents.SettingChanged:connect(function(p5) -- line: 90
            -- upvalues: v7 (copy), Setting (copy)
            if p5.setting == Setting.MOBILE_SWORD_HOLD then
                v7(p5.value)
            end
        end)
    end, {})

    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v26 = #t2
    local v27 = p1[src.Children]

    if v27 then
        for v28, v29 in v27 do
            if type(v28) == "number" then
                t2[v26 + v28] = v29
            else
                t2[v28] = v29
            end
        end
    end

    local v30 = #t2
    local v31 = PlaceUtil.isGameServer()
    local createElement, MobileButton2, t3, v32, v33

    if v31 then
        local v34 = not DeviceUtil.isHoarceKat()

        if v34 then
            createElement = src.createElement
            MobileButton2 = MobileButton
            t3 = {
                GenerateCircleBackground = true,
                Image = Pings[v4].image,
                ImageColor3 = Pings[v4].color,
                Size = v9.size
            }
            v32 = v9.position or UDim2.fromOffset(0, 0)
            t3.Position = v32

            function t3.OnPressDown() -- line: 118
                -- upvalues: v5 (copy), v21 (ref), v22 (ref), n1 (ref), Flamework (copy), KnitClient (copy), v1 (copy), src (copy), PING_SLOTS (copy), PingType (copy), getPingFromSlot (copy)
                v21 = false
                n1 = os.time()

                if v22 then
                    task.cancel(v22)
                end

                v22 = task.delay(0.5, function() -- line: 124
                    -- upvalues: v5 (copy), v21 (ref), Flamework (copy), KnitClient (copy), v1 (copy), src (copy), PING_SLOTS (copy), PingType (copy), getPingFromSlot (copy)
                    if v21 then
                        return
                    end

                    local v35 = Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController")

                    v35:setSelectedSlot(nil)
                    v5(PingType.GENERIC)

                    local t4 = {}
                    local n2 = 1
                    local v36 = false

                    while true do
                        local v37 = n2

                        if v36 then
                            n2 += 1
                            v37 = n2
                        else
                            v36 = true
                        end

                        if n2 <= PING_SLOTS then
                            local v38 = getPingFromSlot(n2)

                            t4[n2] = {
                                element = src.createElement("ImageLabel", {
                                    BackgroundTransparency = 1,
                                    Image = v38.data.image,
                                    ImageColor3 = v38.data.color,
                                    Size = UDim2.fromScale(0.9, 0.9)
                                }),
                                title = v38.data.title,
                                onSelect = function() -- onSelect | line: 153
                                    -- upvalues: v35 (copy), v37 (ref), v38 (copy), v5 (copy), KnitClient (copy)
                                    v35:setSelectedSlot(v37)
                                    v5(v38.pingType)
                                    KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                                end
                            }
                            n2 = v37
                            continue
                        end

                        break
                    end

                    KnitClient.Controllers.RadialWheelController:openRadialWheel(v1.values(t4), PING_SLOTS, nil, true, UDim2.fromScale(0.5, 0.5), UDim2.fromScale(0.6, 0.6), function() -- line: 163
                        -- upvalues: Flamework (copy)
                        Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):enableTouchPing()
                    end)
                end)
            end

            function t3.OnPressUp() -- line: 169
                -- upvalues: v21 (ref), n1 (ref), Flamework (copy)
                v21 = true

                if os.time() - n1 <= 0.5 then
                    Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):enableTouchPing()
                end
            end

            v33 = createElement(MobileButton2, t3)
        else
            v33 = v34
        end
    else
        v33 = v31
    end

    if v33 then
        t2[v30 + 1] = v33
    end

    local v40 = #t2

    t2[v40 + 1] = src.createElement(MobileButton, {
        Image = BedwarsImageId.ATTACK_MOBILE,
        Position = v11.position or UDim2.fromOffset(0, 0),
        Size = v11.size,
        OnPressDown = function(p6) -- OnPressDown | line: 184
            -- upvalues: v6 (copy), v8 (copy), KnitClient (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), ClientStore (copy), EntityUtil (copy), BaseWeaponBalance (copy), getItemMeta (copy)
            local IsCasting = Players.LocalPlayer:GetAttribute("IsCasting")

            if IsCasting ~= 0 and IsCasting == IsCasting and IsCasting ~= "" and IsCasting then
                return nil
            end

            if ClientStore:getState().Inventory.observedPlayer == Players.LocalPlayer then
                local v42 = EntityUtil:getLocalPlayerEntity()

                if not v42 then
                    return nil
                end

                local v43 = v42:getItemInHandClient()

                if v43 == nil or not getItemMeta(v43.Name).sword then
                    KnitClient.Controllers.SwordController:bufferMobileAttack(p6)
                    KnitClient.Controllers.HotbarController:selectHotbarItemGroup("sword")

                    return nil
                end
            end

            local SwordController, v44, sword, v45

            if ClientSyncEvents.MobileSwordButtonPressed:fire("down", p6):isCancelled() then
                v45 = true
            else
                SwordController = KnitClient.Controllers.SwordController
                SwordController:mobileSwingPressed(true)

                if v6 then
                    local v46 = EntityUtil:getLocalPlayerEntity()

                    if v46 then
                        local v47 = v46:getItemInHandClient()

                        if v47 then
                            v44 = SwordController.swordActionIdHandler:getNextId()
                            SwordController.activeSwordActionId = v44
                            sword = getItemMeta(v47.Name).sword

                            if sword ~= nil then
                                sword = sword.attackSpeed
                            end

                            v45 = false
                        else
                            v45 = true
                        end
                    else
                        v45 = true
                    end
                else
                    v45 = true
                end
            end

            if v45 then
                return
            end

            if sword == nil then
                sword = BaseWeaponBalance.SWORD_SWING_COOLDOWN
            end

            local v48 = sword * 0.5

            task.delay(v48, function() -- line: 232
                -- upvalues: SwordController (ref), v44 (ref), v48 (copy), v8 (copy), RunService (copy)
                if SwordController.activeSwordActionId ~= v44 or SwordController:getSwordSwingDisabled() or SwordController:isHoldAutoSwingDisabled() or SwordController:getRemainingCastingTime() > 0 then
                    return nil
                end

                v8.value:DoCleaning()

                local n3 = 0

                SwordController:mobileSwingPressed()
                v8.value:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 239
                    -- upvalues: n3 (ref), SwordController (ref), v44 (ref), v48 (copy), v8 (copy)
                    if SwordController.activeSwordActionId ~= v44 or SwordController:getSwordSwingDisabled() or SwordController:isHoldAutoSwingDisabled() or SwordController:getRemainingCastingTime() > 0 then
                        v8.value:DoCleaning()

                        return nil
                    end

                    if n3 > v48 then
                        SwordController:mobileSwingPressed()
                        n3 = 0
                    else
                        n3 += p7
                    end
                end))
            end)
        end,
        OnPressUp = function(p8) -- OnPressUp | line: 257
            -- upvalues: v8 (copy), KnitClient (copy), ClientSyncEvents (copy)
            KnitClient.Controllers.SwordController.activeSwordActionId = -1
            v8.value:DoCleaning()
            ClientSyncEvents.MobileSwordButtonPressed:fire("up", p8)
            ClientSyncEvents.SwordSwingUp:fire()
        end
    })

    local v49 = v13.position and src.createElement(MobileButton, {
        Image = BedwarsImageId.INTERACT_MOBILE,
        Position = v13.position,
        Size = v13.size,
        OnPressDown = function() -- OnPressDown | line: 268
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.MobileInteractController:abilityInteract()
        end,
        OnPressUp = function() -- OnPressUp | line: 271
        end
    })

    if v49 then
        t2[v40 + 2] = v49
    end

    local v50 = #t2

    t2[v50 + 1] = src.createElement(SprintUI, {
        OnClick = function() -- OnClick | line: 278
            -- upvalues: KnitClient (copy)
            if KnitClient.Controllers.SprintController:isSprinting() then
                KnitClient.Controllers.SprintController:stopSprinting(true)
            else
                KnitClient.Controllers.SprintController:startSprinting()
            end
        end
    })

    local position = v15.position

    if position then
        local t7 = {
            Image = BedwarsImageId.BUILD_MOBILE,
            Position = v15.position,
            Size = v15.size,
            OnPressDown = function() -- OnPressDown | line: 292
                -- upvalues: KnitClient (copy), Workspace (copy), PlaceUtil (copy)
                KnitClient.Controllers.HotbarController:selectHotbarItemGroup("block")

                if not PlaceUtil.isGameServer() then
                    return nil
                end

                local v51 = not (Workspace:GetServerTimeNow() - KnitClient.Controllers.KnockbackController:getLastKnockbackTime() < 0.2)
                local v52 = KnitClient.Controllers.BlockPlacementController:getBlockPlacer()

                if v52 ~= nil then
                    v52:autoBridge(v51)
                end
            end,
            OnPressUp = function() -- OnPressUp | line: 307
            end
        }
        local t8 = {}
        local v53 = #t8
        local v54 = v17 and src.createFragment({
            TutorialAutoBridgeArrow = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 20,
                Size = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, -0.35),
                Image = images.ui.common.ui_arrow,
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                ImageColor3 = Color3.fromRGB(255, 255, 255)
            })
        })

        if v54 then
            t8[v53 + 1] = v54
        end

        local v55 = #t8
        local v56 = v17 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        })

        if v56 then
            t8[v55 + 1] = v56
        end

        position = src.createElement(MobileButton, t7, t8)
    end

    if position then
        t2[v50 + 2] = position
    end

    local v57 = #t2
    local v58 = v19 and src.createElement(MoveMountMobileUI)

    if v58 then
        t2[v57 + 1] = v58
    end

    return src.createFragment({
        MobileUI = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    MobileUI = src2.new(src)(v3)
}
