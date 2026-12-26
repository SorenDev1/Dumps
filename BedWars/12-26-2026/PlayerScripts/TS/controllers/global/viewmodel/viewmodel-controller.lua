-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, DeviceUtil, GameCoreSharedSyncEvents, GameQueryUtil = out.ConstantManager, out.DeviceUtil, out.GameCoreSharedSyncEvents, out.GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, HttpService, Players = services.CollectionService, services.ContextActionService, services.HttpService, services.Players
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util")
local GameAnimationUtil, getAnimationFromAssetId = v1.GameAnimationUtil, v1.getAnimationFromAssetId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local ViewmodelMode = RuntimeLib.import(script, script.Parent, "viewmodel-mode").ViewmodelMode
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v2 = ConstantManager.registerConstants(script, {
    DEPTH_OFFSET = 0,
    VERTICAL_OFFSET = 0,
    HORIZONTAL_OFFSET = 0
})
local t1 = {
    Enum.HumanoidStateType.Jumping,
    Enum.HumanoidStateType.FallingDown,
    Enum.HumanoidStateType.Freefall,
    Enum.HumanoidStateType.Flying
}
local t2 = {
    [AnimationType.FP_USE_ITEM] = 16,
    [AnimationType.FP_SWING_SWORD] = 16,
    [AnimationType.FP_SHIELD_USE] = 1
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "ViewmodelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: Signal (copy), Maid (copy), KnitController (copy), LoggerProvider (copy), ViewmodelMode (copy)
    KnitController.constructor(p1)
    p1.Name = "ViewmodelController"
    p1.heldItemChangedSignal = Signal.new()
    p1.heldItemMaid = Maid.new()
    p1.actionTracks = {}
    p1.crosshair = false
    p1.crosshairMaid = Maid.new()
    p1.unlockCamera = false
    p1.viewmodelMode = ViewmodelMode.DEFAULT
    p1.viewmodelMaid = Maid.new()
    p1.disableKeys = {}
    p1.handItemVisibility = true
    p1.firstPersonActive = false
    p1.shiftlockActive = false
    p1.logger = LoggerProvider.getLogger("ViewmodelController")
end

function self.KnitStart(p2) -- line: 78
    -- upvalues: KnitClient (copy), ContextActionService (copy), RunService (copy), ClientSyncEvents (copy)
    p2:setupViewmodel()

    if p2.shiftlockActive then
        p2.crosshairMaid:DoCleaning()
        p2:setMouseIcon("rbxasset://textures/MouseLockedCursor.png")
    elseif p2.firstPersonActive then
        p2:showCrosshair()
    else
        p2:hideCrosshair()
    end

    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p3) -- line: 93
        -- upvalues: p2 (copy)
        p2.firstPersonActive = p3 == 0

        if p2.shiftlockActive then
            p2.crosshairMaid:DoCleaning()
            p2:setMouseIcon("rbxasset://textures/MouseLockedCursor.png")
        elseif p2.firstPersonActive then
            p2:showCrosshair()
        else
            p2:hideCrosshair()
        end
    end)
    ClientSyncEvents.ShiftLockToggle:connect(function(p4) -- line: 97
        -- upvalues: p2 (copy)
        p2.shiftlockActive = p4.enabled

        if p2.shiftlockActive then
            p2.crosshairMaid:DoCleaning()
            p2:setMouseIcon("rbxasset://textures/MouseLockedCursor.png")
        elseif p2.firstPersonActive then
            p2:showCrosshair()
        else
            p2:hideCrosshair()
        end
    end)

    if RunService:IsStudio() then
        ContextActionService:BindAction("camera-unlock", function(_, p6, _) -- line: 103
            -- upvalues: p2 (copy)
            if not p2.viewmodel then
                return nil
            end

            if p6 ~= Enum.UserInputState.Begin then
                return
            end

            p2.unlockCamera = not p2.unlockCamera

            if p2.unlockCamera then
                for _, descendant in p2.viewmodel:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant:SetAttribute("unlockcamera_transparency", descendant.Transparency)
                        descendant.Transparency = 0
                    end
                end
            else
                for _, descendant in p2.viewmodel:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant:GetAttribute("unlockcamera_transparency") ~= nil then
                        descendant.Transparency = descendant:GetAttribute("unlockcamera_transparency")
                    end
                end
            end
        end, false, Enum.KeyCode.LeftBracket)
    end
end

function self.setupViewmodel(p8, p9) -- line: 127
    -- upvalues: GameQueryUtil (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ViewmodelMode (copy), v2 (copy)
    p8.viewmodelMaid:DoCleaning()

    if p8.viewmodelMode == ViewmodelMode.SHOW_ARMS then
        p8.viewmodelMaid:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(_) -- line: 130
            -- upvalues: p8 (copy)
            p8:setupViewmodel()
        end))
    end

    local v5 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v5 then
        default.Warn("[ViewmodelController] Missing ReplicatedStorage.Assets")

        return false
    end

    local v6 = v5:WaitForChild("Viewmodel", 3)

    if not v6 then
        default.Warn("[ViewmodelController] Missing ReplicatedStorage.Assets.Viewmodel")

        return false
    end

    local clone = v6:Clone()
    local v7

    if p9 then
        v7 = p9
    elseif p8.viewmodelMode == ViewmodelMode.SHOW_ARMS then
        local Character = Players.LocalPlayer.Character

        if not Character then
            return false
        end

        Character.Archivable = true

        local v8 = Character:WaitForChild("Humanoid", 5)

        if not v8 then
            if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                default.Warn("[ViewmodelController] Missing Humanoid on local character")
            end

            clone:Destroy()

            return false
        end

        if not v8:WaitForChild("Animator", 5) then
            if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                default.Warn("[ViewmodelController] Missing Animator on local character")
            end

            clone:Destroy()

            return false
        end

        v7 = Character:Clone()
        CollectionService:RemoveTag(v7, "entity")
    else
        v7 = clone
    end

    p8.viewmodel = v7
    p8.viewmodelMaid:GiveTask(p8.viewmodel)

    for _, descendant in p8.viewmodel:GetDescendants() do
        local VisibleInViewmodel = descendant:GetAttribute("VisibleInViewmodel")

        if descendant:IsA("BasePart") then
            descendant.CollisionGroup = "Players"
            descendant.CastShadow = false
            descendant:SetAttribute("ViewmodelPart", true)

            local v9 = true

            if p8.viewmodelMode == ViewmodelMode.SHOW_ARMS then
                for _, v10 in { "Left", "Right" } do
                    local t6 = {
                        v10 .. "UpperArm",
                        v10 .. "LowerArm",
                        v10 .. "Hand"
                    }
                    local Name = descendant.Name

                    if table.find(t6, Name) ~= nil then
                        v9 = false
                        break
                    end

                    v9 = true
                end
            end

            if v9 and VisibleInViewmodel ~= true then
                descendant.Transparency = 1
            end
        end
    end

    task.spawn(function() -- line: 203
        -- upvalues: p8 (copy), GameQueryUtil (copy), default (copy), Workspace (copy)
        if not Workspace:WaitForChild("ClientFlameReady", 10) then
            default.Warn("[ViewmodelController] Missing Workspace.ClientFlameReady")

            return nil
        end

        local viewmodel = p8.viewmodel

        if viewmodel ~= nil then
            viewmodel = viewmodel:GetDescendants()
        end

        if viewmodel == nil then
            viewmodel = {}
        end

        for _, v11 in viewmodel do
            if v11:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v11, true)
            end
        end
    end)

    local v12 = p8.viewmodel:WaitForChild("Humanoid", 5)

    if v12 then
        local v13 = v12:WaitForChild("Animator", 5)

        if v13 then
            p8.animator = v13
            p8.viewmodelMaid:GiveTask(p8.animator)

            if p8.viewmodelMode == ViewmodelMode.SHOW_ARMS then
                p8.viewmodelMaid:GiveTask(p8:setupFirstPersonHandAnimations())
            end

            local Head = clone:FindFirstChild("Head")
            local v14 = clone.PrimaryPart.CFrame - Head.CFrame.Position

            p8.viewmodelMaid:GiveTask(RunService.RenderStepped:Connect(function(_) -- line: 247
                -- upvalues: p8 (copy), v14 (copy), Workspace (copy), ViewmodelMode (copy), v2 (copy)
                if p8.unlockCamera then
                    return nil
                end

                if p8.viewmodel then
                    if p8.viewmodel.Parent ~= Workspace.CurrentCamera then
                        p8.logger:Debug("View Model's Parent is Incorrect!")
                    end

                    local CurrentCamera = Workspace.CurrentCamera
                    local v15, v16

                    if p8.firstPersonActive and not p8:isDisabled() then
                        v15 = CurrentCamera.CFrame * v14 * CFrame.new((Vector3.new(v2.HORIZONTAL_OFFSET, v2.VERTICAL_OFFSET, v2.DEPTH_OFFSET)))
                        v16 = if p8.viewmodelMode == ViewmodelMode.SHOW_ARMS then -0.8 else 0

                        local itemMeta = p8.itemMeta

                        if itemMeta ~= nil then
                            itemMeta = itemMeta.block
                        end

                        if itemMeta then
                            v16 = -0.5
                        else
                            local itemMeta = p8.itemMeta

                            if itemMeta ~= nil then
                                itemMeta = itemMeta.firstPerson

                                if itemMeta ~= nil then
                                    itemMeta = itemMeta.verticalOffset
                                end
                            end

                            if itemMeta ~= nil then
                                v16 = p8.itemMeta.firstPerson.verticalOffset
                            end
                        end

                        local itemMeta2 = p8.itemMeta

                        if itemMeta2 ~= nil then
                            itemMeta2 = itemMeta2.firstPerson

                            if itemMeta2 ~= nil then
                                itemMeta2 = itemMeta2.horizontalOffset
                            end
                        end

                        local v18 = if itemMeta2 == nil then 0 else p8.itemMeta.firstPerson.horizontalOffset

                        if v16 ~= 0 or v18 ~= 0 then
                            v15 *= CFrame.new((Vector3.new(v18, v16, 0)))
                        end

                        p8.viewmodel:PivotTo(v15)

                        return
                    end

                    p8.viewmodel:PivotTo(CFrame.new((Vector3.new(-9999, 0, -9999))))

                    return
                end

                p8.logger:Debug("View Model Not Found!")

                return nil
            end))
            p8.viewmodel.Parent = Workspace.CurrentCamera

            if p8.viewmodel.PrimaryPart then
                p8.viewmodel.PrimaryPart.Anchored = true
            end

            return true
        end

        default.Warn("[ViewmodelController] Missing Animator on active viewmodel")
    else
        default.Warn("[ViewmodelController] Missing Humanoid on active viewmodel")
    end

    p8.viewmodelMaid:DoCleaning()
    p8.viewmodel = nil

    return false
end

function self.setViewModelMode(p12, p13) -- line: 313
    -- upvalues: KnitClient (copy), AnimationType (copy), ViewmodelMode (copy)
    if p13 == p12.viewmodelMode then
        return nil
    end

    p12.viewmodelMode = p13
    task.spawn(function() -- line: 318
        -- upvalues: p12 (copy), p13 (copy), KnitClient (copy), AnimationType (copy), ViewmodelMode (copy)
        if p13 == ViewmodelMode.SHOW_ARMS then
            KnitClient.Controllers.PreloadController:runPreload({
                animations = {
                    AnimationType.FP_HANDS_RUNNING_HEAD,
                    AnimationType.FP_HANDS_RUNNING_LEFT_ARM,
                    AnimationType.FP_HANDS_RUNNING_RIGHT_ARM
                }
            })
        end

        p12:setupViewmodel()
    end)
end

function self.setupFirstPersonHandAnimations(p14) -- line: 327
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), AnimationType (copy), getItemMeta (copy)
    local v19 = Maid.new()
    local v20 = false
    local v21 = Maid.new()

    v19:GiveTask(v21)

    local v22 = true

    v19:GiveTask(function() -- line: 337
        -- upvalues: v22 (ref)
        v22 = false
    end)
    task.spawn(function() -- line: 340
        -- upvalues: p14 (copy), v19 (copy), v20 (ref), v21 (copy), v22 (ref), KnitClient (copy), Players (copy), AnimationType (copy), getItemMeta (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:WaitForChild("Humanoid", 15)
        end

        if not (Character and v22) then
            return nil
        end

        v19:GiveTask(Character.Died:Connect(function() -- line: 349
            -- upvalues: v19 (copy)
            v19:DoCleaning()
        end))
        v19:GiveTask(Character:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 352
            -- upvalues: Character (ref), p14 (copy), v20 (ref), v21 (copy), KnitClient (copy), AnimationType (copy), getItemMeta (copy)
            if Character.MoveDirection.Magnitude == 0 ~= v20 then
                return nil
            end

            v20 = Character.MoveDirection.Magnitude > 0

            if v20 then
                local v23 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HANDS_RUNNING_LEFT_ARM, {
                    looped = true,
                    fadeTime = 0.2,
                    keepEnabledOnUnequipItem = true,
                    priority = Enum.AnimationPriority.Movement
                })
                local v24 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HANDS_RUNNING_RIGHT_ARM, {
                    looped = true,
                    fadeTime = 0.2,
                    keepEnabledOnUnequipItem = true,
                    priority = Enum.AnimationPriority.Movement
                })
                local v25 = v24

                if not (v23 and v24) then
                    return nil
                end

                local t7 = {}

                t7[v23] = true
                v23.Destroying:Once(function() -- line: 380
                    -- upvalues: v23 (copy), t7 (copy)
                    local v26 = t7[v23] ~= nil

                    t7[v23] = nil

                    return v26
                end)
                t7[v24] = true
                v24.Destroying:Once(function() -- line: 380
                    -- upvalues: v24 (copy), t7 (copy)
                    local v27 = t7[v24] ~= nil

                    t7[v24] = nil

                    return v27
                end)
                v21:GiveTask(function() -- line: 391
                    -- upvalues: t7 (copy)
                    local function v28(p15) -- line: 392
                        return p15:Stop(0.4)
                    end

                    for v29 in t7 do
                        v29:Stop(0.4)
                    end

                    return nil
                end)

                local connection = p14.heldItemChangedSignal:Connect(function(p16) -- line: 400
                    -- upvalues: v23 (copy), v25 (ref), t7 (copy), p14 (copy), KnitClient (copy), AnimationType (copy), getItemMeta (copy)
                    if p14.heldItem then
                        local v30 = v25

                        if v30 ~= nil then
                            v30:Stop(0.4)
                        end
                    else
                        local v31 = if p16 then getItemMeta(p16.Name) else nil

                        if v31 ~= nil then
                            v31 = v31.disableFirstPersonHoldAnimation
                        end

                        if v31 == true then
                            return nil
                        end

                        v25 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HANDS_RUNNING_RIGHT_ARM, {
                            looped = true,
                            fadeTime = 0.2,
                            keepEnabledOnUnequipItem = true,
                            priority = Enum.AnimationPriority.Movement
                        })

                        if v25 then
                            local v32 = v25

                            t7[v32] = true
                            v32.Destroying:Once(function() -- line: 380
                                -- upvalues: v32 (copy), t7 (copy)
                                local v33 = t7[v32] ~= nil

                                t7[v32] = nil

                                return v33
                            end)
                            v25.TimePosition = v23.TimePosition
                            v25:AdjustSpeed(v23.Speed)
                        end
                    end
                end)

                if p14.heldItem then
                    v25:Stop(0.4)
                end

                v21:GiveTask(function() -- line: 431
                    -- upvalues: connection (copy)
                    return connection:Disconnect()
                end)

                local function handleWalkSpeed(p17) -- line: 434
                    -- upvalues: t7 (copy)
                    for v36 in t7 do
                        v36:AdjustSpeed(p17 / 24)
                    end
                end

                handleWalkSpeed(Character.WalkSpeed)
                v21:GiveTask(Character:GetPropertyChangedSignal("WalkSpeed"):Connect(function() -- line: 443
                    -- upvalues: handleWalkSpeed (copy), Character (ref)
                    handleWalkSpeed(Character.WalkSpeed)
                end))

                return
            end

            v21:DoCleaning()

            return nil
        end))
    end)

    return v19
end

function self.showCrosshair(p18) -- line: 450
    -- upvalues: DeviceUtil (copy), default (copy), src2 (copy), Players (copy), images (copy)
    p18.crosshair = true

    if DeviceUtil.isMobileControls() then
        local v37 = src2.createElement("ScreenGui", {
            IgnoreGuiInset = true
        }, {
            src2.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.04, 0.04),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = images.ui.mobile_controls.mobile_crosshairs,
                ResampleMode = Enum.ResamplerMode.Pixelated
            })
        })
        local v38 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v38 then
            local v39 = src2.mount(v37, v38)

            p18.crosshairMaid:GiveTask(function() -- line: 473
                -- upvalues: v39 (copy), src2 (copy)
                src2.unmount(v39)
            end)

            return
        end

        default.Warn("[ViewmodelController] Missing local PlayerGui for mobile crosshair")
        p18.crosshair = false

        return nil
    end

    p18:setMouseIcon(images.ui.hud.viewmodel_crosshair)
    p18.crosshairMaid:GiveTask(function() -- line: 478
        -- upvalues: p18 (copy)
        p18:clearMouseIcon()
    end)
end

function self.hideCrosshair(p19) -- line: 483
    p19.crosshair = false
    p19.crosshairMaid:DoCleaning()
    p19:clearMouseIcon()
end

function self.isDisabled(p20) -- line: 488
    local n1 = 0

    for _ in p20.disableKeys do
        n1 += 1
    end

    return n1 > 0
end

function self.addDisabler(p21) -- line: 497
    -- upvalues: HttpService (copy)
    local v40 = HttpService:GenerateGUID(false)

    p21.disableKeys[v40] = true

    return v40
end

function self.removeDisabler(p22, p23) -- line: 502
    p22.disableKeys[p23] = nil
end

function self.setHeldItem(p24, p25) -- line: 507
    -- upvalues: GameQueryUtil (copy), Maid (copy), scaleModel (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), getItemMeta (copy), EffectUtil (copy), WeldUtil (copy), t1 (copy)
    if p24.heldItem then
        p24.heldItemMaid:DoCleaning()
        p24.heldItem:Destroy()
        p24.heldItem = nil
        p24.itemMeta = nil
        p24.heldItemChangedSignal:Fire(nil)
    end

    if not p24.viewmodel then
        return nil
    end

    if not p25 then
        return
    end

    local v41 = getItemMeta(p25.Name)
    local Model = Instance.new("Model")

    p25.Parent = Model

    local Handle = p25:FindFirstChild("Handle")

    if not Handle then
        return nil
    end

    Model.PrimaryPart = Handle

    local firstPerson = v41.firstPerson

    if firstPerson ~= nil then
        firstPerson = firstPerson.scale
    end

    if firstPerson == nil then
        firstPerson = 1
    end

    scaleModel(Model, firstPerson)
    EffectUtil:scaleEffect({
        Model
    }, firstPerson)

    local Descendants = p25:GetDescendants()

    local function v42(p26) -- line: 546
        -- upvalues: GameQueryUtil (copy)
        if p26:IsA("BasePart") then
            p26.CanCollide = false
            GameQueryUtil:setQueryIgnored(p26, true)
        end
    end

    for v43, v44 in Descendants do
        local _ = v43 - 1

        if v44:IsA("BasePart") then
            v44.CanCollide = false
            GameQueryUtil:setQueryIgnored(v44, true)
        end
    end

    p24.heldItem = p25
    p24.itemMeta = v41
    p24.heldItemChangedSignal:Fire(p25)
    p24.viewmodel:FindFirstChild("Humanoid"):AddAccessory(p25)
    WeldUtil:weldCharacterAccessories(p24.viewmodel)

    local v45 = Maid.new()

    p24.heldItemMaid:GiveTask(v45)
    ClientSyncEvents.ViewModelItemAdded:fire(p25, v45)

    local firstPerson2 = v41.firstPerson

    if firstPerson2 ~= nil then
        firstPerson2 = firstPerson2.holdAnimation
    end

    local v46, v47

    if firstPerson2 == 0 then
        v47 = false
    elseif firstPerson2 == firstPerson2 and firstPerson2 then
        v46 = firstPerson2
        v47 = true
    else
        v47 = false
    end

    if not v47 then
        v46 = AnimationType.FP_HOLD
    end

    p24:playAnimation(v46, {
        looped = true,
        priority = Enum.AnimationPriority.Idle
    })

    local v48 = if not v41.disableFirstPersonWalkAnimation then p24:playAnimation(AnimationType.FP_WALK, {
        looped = true,
        reuseAfterStop = true,
        priority = Enum.AnimationPriority.Movement
    }) else nil
    local v49 = true

    p24.heldItemMaid:GiveTask(function() -- line: 589
        -- upvalues: v49 (ref)
        v49 = false
    end)
    task.spawn(function() -- line: 592
        -- upvalues: v48 (copy), v49 (ref), Players (copy), t1 (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("Humanoid")
        end

        local n2 = 0

        while true do
            local v50 = task.wait(0.1)

            if v50 ~= 0 and v50 == v50 then
                v50 = v50 and v49
            end

            if v50 ~= 0 and v50 == v50 and v50 then
                if not Character then
                    break
                end

                local v52 = math.clamp(Character.Velocity.Magnitude / 14, 0, 2) * 1.2

                if Character2 then
                    local State = Character2:GetState()

                    if table.find(t1, State) ~= nil then
                        v52 = 0
                    end
                end

                local TimePosition = n2

                if v52 <= 0.01 then
                    local v53 = v48

                    if v53 ~= nil then
                        v53 = v53.IsPlaying
                    end

                    if v53 then
                        TimePosition = v48.TimePosition

                        if v48 ~= nil then
                            v48:Stop(0.3)
                        end
                    end
                else
                    local v54 = v48

                    if v54 ~= nil then
                        v54 = v54.IsPlaying
                    end

                    if not v54 then
                        if v48 ~= nil then
                            v48:AdjustSpeed(n2)
                        end

                        if v48 ~= nil then
                            v48:Play(0.3)
                        end
                    end
                end

                if v52 ~= nil and v48 ~= nil then
                    v48:AdjustSpeed(v52)
                end

                n2 = TimePosition
                continue
            end

            return
        end

        return nil
    end)
end

function self.startWalkingAnimation(p27) -- line: 665
    -- upvalues: AnimationType (copy)
    p27:playAnimation(AnimationType.FP_WALK, {
        looped = true,
        priority = Enum.AnimationPriority.Movement
    })
end

function self.playAnimation(p28, p29, p30) -- line: 671
    -- upvalues: GameCoreSharedSyncEvents (copy), Players (copy), GameAnimationUtil (copy), getAnimationFromAssetId (copy), t2 (copy)
    if not p28.animator then
        return nil
    end

    local v55 = GameCoreSharedSyncEvents.BeforeAnimationPlayEvent:fire(Players.LocalPlayer, GameAnimationUtil:getAssetId(p29))

    if v55:isCancelled() then
        return nil
    end

    local v56 = GameAnimationUtil:getAssetId(p29)
    local animationAssetIdOverride = v55.animationAssetIdOverride

    if animationAssetIdOverride ~= "" and animationAssetIdOverride then
        v56 = v55.animationAssetIdOverride
    end

    local v57 = t2[p29]
    local v58, v59

    if v57 ~= nil then
        local v60 = p28.actionTracks[v56]

        if v60 == nil then
            v60 = {}
        end

        v59 = v60
        v58 = v60
        p28.actionTracks[v56] = v60

        if v57 <= #v60 then
            local v61 = table.remove(v60, 1)

            if v61 ~= nil then
                v61:Stop(0)
            end
        end
    end

    local v62 = getAnimationFromAssetId(v56)
    local track = p28.animator:LoadAnimation(v62)
    local v63 = if p30 == nil then p30 else p30.looped

    track.Looped = v63 ~= nil and v63

    local v64 = if p30 == nil then p30 else p30.priority

    track.Priority = if v64 == nil then Enum.AnimationPriority.Action else v64

    if v59 ~= nil then
        table.insert(v59, track)
    end

    local heldItemMaid = p28.heldItemMaid
    local v65
    local v66 = false

    local function v67() -- line: 733
        -- upvalues: p30 (copy), track (copy), v65 (ref), v66 (ref)
        v65 = nil

        if v66 then
            return nil
        end

        local v68 = p30

        if p30 ~= nil then
            v68 = p30.fadeTime
        end

        track:Stop(v68)

        local v69 = p30

        if p30 ~= nil then
            v69 = p30.reuseAfterStop
        end

        if v69 then
            track:Destroy()
        end
    end

    track.Destroying:Once(function() -- line: 752
        -- upvalues: v58 (ref), v62 (copy), track (copy), heldItemMaid (copy), v65 (ref), v66 (ref)
        local v70 = v58

        if v70 ~= nil then
            v70 = (table.find(v70, track) or 0) - 1
        end

        if v70 == nil then
            v70 = -1
        end

        if v70 ~= -1 then
            local v71 = v58

            if v71 ~= nil then
                table.remove(v71, v70 + 1)
            end
        end

        v66 = true

        if v65 ~= nil then
            heldItemMaid[v65] = nil
        end

        v62:Destroy()
    end)

    if not (if p30 == nil then p30 else p30.reuseAfterStop) then
        track.Ended:Once(function() -- line: 779
            -- upvalues: track (copy), v66 (ref)
            if not v66 then
                track:Destroy()
            end
        end)
    end

    track:Play()

    if not (if p30 == nil then p30 else p30.keepEnabledOnUnequipItem) then
        v65 = heldItemMaid:GiveTask(v67)
    end

    return track
end

function self.addAccessory(p31, p32) -- line: 795
    -- upvalues: WeldUtil (copy)
    if not p31.viewmodel then
        warn("No viewmodel found.")

        return nil
    end

    local Humanoid = p31.viewmodel:FindFirstChild("Humanoid")

    if Humanoid then
        Humanoid:AddAccessory(p32)
        WeldUtil:weldCharacterAccessories(p31.viewmodel)

        if p31.handItemVisibility == false then
            p31:setHandItemVisibility(p31.handItemVisibility)
        end

        return
    end

    warn("No humanoid found for viewmodel.")

    return nil
end

function self.isVisible(p33) -- line: 811
    return p33.firstPersonActive
end

function self.getViewModel(p34) -- line: 814
    return p34.viewmodel
end

function self.setHandItemVisibilityMode(p35, p36) -- line: 817
    p35.handItemVisibility = p36
    p35:setHandItemVisibility(p36)
end

function self.setHandItemVisibility(p37, p38) -- line: 821
    -- upvalues: CollectionService (copy)
    if not p37.heldItem then
        return nil
    end

    if p38 then
        CollectionService:RemoveTag(p37.heldItem, "FirstPersonHidden")

        local Descendants = p37.heldItem:GetDescendants()

        local function v72(p39) -- line: 828
            -- upvalues: CollectionService (copy)
            CollectionService:RemoveTag(p39, "FirstPersonHidden")
        end

        for v73, v74 in Descendants do
            local _ = v73 - 1

            CollectionService:RemoveTag(v74, "FirstPersonHidden")
        end
    else
        CollectionService:AddTag(p37.heldItem, "FirstPersonHidden")

        local Descendants = p37.heldItem:GetDescendants()

        local function v75(p40) -- line: 837
            -- upvalues: CollectionService (copy)
            CollectionService:AddTag(p40, "FirstPersonHidden")
        end

        for v76, v77 in Descendants do
            local _ = v76 - 1

            CollectionService:AddTag(v77, "FirstPersonHidden")
        end
    end
end

function self.setMouseIcon(_, p42) -- line: 845
    -- upvalues: Players (copy)
    Players.LocalPlayer:GetMouse().Icon = p42
end

function self.clearMouseIcon(p43) -- line: 848
    p43:setMouseIcon("")
end

function self.getFirstPersonHandItem(p44) -- line: 851
    return p44.heldItem
end

return {
    ViewmodelController = KnitClient.CreateController(self.new())
}
