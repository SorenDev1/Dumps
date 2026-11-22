-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ActionButton, ColorUtil, ConstantManager = out.AudioCategory, out.ActionButton, out.ColorUtil, out.ConstantManager
local DeviceUtil, GamepadAction, MobileButton, AudioManager = out.DeviceUtil, out.GamepadAction, out.MobileButton, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, TweenService = services.CollectionService, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local t1 = {
    AnimationType.HANG_GLIDER_ARM,
    AnimationType.HANG_GLIDER_BODY
}
local v1 = ConstantManager.registerConstants(script, {
    DragConstant = 6
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 48
        return "HangGliderController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 58
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "HangGliderController"
    p1.maid = Maid.new()
    p1.activeGliderMaid = Maid.new()
    p1.acceptedGlidingStates = {
        [Enum.HumanoidStateType.FallingDown] = true,
        [Enum.HumanoidStateType.Flying] = true,
        [Enum.HumanoidStateType.Jumping] = true,
        [Enum.HumanoidStateType.Freefall] = true
    }
    p1.hangGliderActive = false
    p1.hangGliderActivateTime = 0
    p1.activeForces = {}
end

function self.KnitStart(p2) -- line: 73
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), TweenService (copy), HandKnitController (copy), ItemType (copy), default2 (copy), GameSound (copy), t1 (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HANG_GLIDER, {
        animations = t1
    })
    default2.Client:OnEvent("HangGliderStateChanged", function(p3) -- line: 78
        -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), TweenService (copy), GameSound (copy)
        local player = p3.player
        local Character = player.Character

        if not p3.active or not Character then
            for _, v4 in (CollectionService:GetTagged(player.Name .. ":glider_loop_sound")) do
                v4:Stop()
                v4:Destroy()
            end
        else
            local v5 = AudioManager:playAudioPlayer(GameSound.GLIDER_GLIDE, {
                rollOffMaxDistance = 150,
                volumeMultiplier = 0,
                parent = Character.PrimaryPart,
                position = Character:GetPrimaryPartCFrame().Position,
                category = AudioCategory.COSMETICS
            })

            if v5 then
                v5.Looping = true
                CollectionService:AddTag(v5, player.Name .. ":glider_loop_sound")
                TweenService:Create(v5, TweenInfo.new(0.6), {
                    Volume = 2
                }):Play()
            end
        end
    end)

    local Character = Players.LocalPlayer.Character

    if Character then
        p2:registerCharacter(Character)
    end

    Players.LocalPlayer.CharacterAdded:Connect(function(p4) -- line: 108
        -- upvalues: p2 (copy)
        p2:registerCharacter(p4)
    end)
    default2.Client:OnEvent("HangGliderStateChanged", function(p5) -- line: 111
        -- upvalues: p2 (copy), Players (copy)
        if p5.active == false and p5.player.UserId == Players.LocalPlayer.UserId then
            p2:closeHangGlider()
        end
    end)
end

function self.registerCharacter(p6, p7) -- line: 117
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local v6 = p7:WaitForChild("Humanoid", 5)

    if not (if v6 == nil then v6 else v6:IsA("Humanoid")) then
        if Players.LocalPlayer.Character == p7 and p7:IsDescendantOf(Workspace) then
            default.Warn("[HangGliderController] Humanoid was not available for " .. p7.Name .. ".")
        end

        return nil
    end

    v6.StateChanged:Connect(function(_, p9) -- line: 131
        -- upvalues: p6 (copy), Workspace (copy)
        if p6.acceptedGlidingStates[p9] == nil and p6.hangGliderActive and Workspace:GetServerTimeNow() - p6.hangGliderActivateTime > 0.18 then
            p6:sendCloseHangGliderEvent()
        end
    end)
end

function self.openHangGlider(p10) -- line: 143
    -- upvalues: Flamework (copy), default (copy), ActionButton (copy), DeviceUtil (copy), GamepadAction (copy), MobileButton (copy), KnitClient2 (copy), make (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), BedwarsUI (copy), GameAnimationUtil (copy), KnockbackUtil (copy), BedwarsImageId (copy), default2 (copy), t1 (copy), v1 (copy)
    local Character = Players.LocalPlayer.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    default2.Client:Get("HangGliderUse"):SendToServer({})

    local LookVector = Workspace.CurrentCamera.CFrame.LookVector
    local v7 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v7.Magnitude == 0 then
        v7 = Vector3.new(1, 0, 0)
    end

    local PrimaryPart = Character.PrimaryPart
    local AssemblyMass = Character.PrimaryPart.AssemblyMass
    local v8 = v7.Unit * 200

    KnockbackUtil.applyKnockbackDirection(PrimaryPart, AssemblyMass, v8 + Vector3.new(0, 200, 0), {
        vertical = 8,
        horizontal = 2
    })
    p10.hangGliderActivateTime = Workspace:GetServerTimeNow()
    p10.hangGliderActive = true
    task.delay(0.2, function() -- line: 170
        -- upvalues: p10 (copy)
        if not p10:canOpenHangGlider() and p10.hangGliderActive then
            p10:sendCloseHangGliderEvent()
        end
    end)

    local v9 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        constantSpeedMultiplier = 2.5
    })

    p10.activeGliderMaid:GiveTask(v9)
    KnitClient2.Controllers.MobileShiftLockController:enable(false)

    for _, v10 in t1 do
        local v11 = GameAnimationUtil:playAnimation(Players.LocalPlayer, v10, {
            looped = true
        })

        p10.activeGliderMaid:GiveTask(function() -- line: 188
            -- upvalues: v11 (copy)
            if v11 ~= nil then
                v11:Stop()
            end
        end)
    end

    local v12 = Character:WaitForChild("Humanoid", 5)
    local v13 = if v12 == nil then v12 else v12:IsA("Humanoid")
    local RootPart

    if v13 then
        RootPart = v12.RootPart

        if RootPart ~= nil then
            RootPart = RootPart:WaitForChild("RootRigAttachment", 3)
        end
    end

    local v14 = not (if v12 == nil then v12 else v12:IsA("Humanoid"))

    if not v14 then
        v14 = not (if RootPart == nil then RootPart else RootPart:IsA("Attachment"))
    end

    if v14 then
        if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
            default.Warn("[HangGliderController] Humanoid rig was not available after waiting for it.")
        end

        p10:sendCloseHangGliderEvent()

        return nil
    end

    local v15 = make("VectorForce", {
        Name = "LiftForce",
        Force = Vector3.new(0, 0, 0),
        ApplyAtCenterOfMass = true,
        Parent = v12.RootPart,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = RootPart
    })
    local v16 = make("AlignOrientation", {
        Name = "AlignmentForce",
        RigidityEnabled = true,
        Parent = v12.RootPart,
        Attachment0 = RootPart,
        Mode = Enum.OrientationAlignmentMode.OneAttachment
    })

    table.insert(p10.activeForces, v15)
    table.insert(p10.activeForces, v16)

    local n1 = 0

    local function v17(p11, p12, p13) -- line: 256
        return (p11 - p12[1]) * (p13[2] - p13[1]) / (p12[2] - p12[1]) + p13[1]
    end

    local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity

    Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0.5, 1)
    RunService:BindToRenderStep("HangGliderThrust", Enum.RenderPriority.Last.Value, function() -- line: 263
        -- upvalues: v12 (copy)
        v12:Move(Vector3.new(0, 0, -1), true)
    end)

    local connection = RunService.Stepped:Connect(function(p14) -- line: 266
        -- upvalues: Character (copy), v12 (copy), v15 (copy), v16 (copy), n1 (ref), Workspace (copy), v1 (copy)
        local PrimaryPart = Character.PrimaryPart
        local CurrentCamera = Workspace.CurrentCamera
        local AssemblyLinearVelocity = PrimaryPart.AssemblyLinearVelocity
        local RootPart = v12.RootPart

        if RootPart ~= nil then
            RootPart = RootPart.AssemblyMass
        end

        local v18, v19

        if RootPart == 0 then
            v19 = false
        elseif RootPart == RootPart and RootPart then
            v18 = RootPart
            v19 = true
        else
            v19 = false
        end

        if not v19 then
            v18 = 0
        end

        local v21 = math.clamp(math.sign(CurrentCamera.CFrame.LookVector.Y) * CurrentCamera.CFrame:ToOrientation(), 0.01, 1.5707963267948966)
        local v23 = math.clamp(1 - math.min(v21, 0.2617993877991494) / 1.5707963267948966, 0.01, 1)

        if v21 < 0.2617993877991494 then
            local PrimaryPartPosition, PrimaryPartPosition2 = PrimaryPart.Position, PrimaryPart.Position
            local LookVector = CurrentCamera.CFrame.LookVector

            PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition, PrimaryPartPosition2 + LookVector)
        else
            local LookVector = CurrentCamera.CFrame.LookVector
            local v24 = Vector3.new(LookVector.X, 0, LookVector.Z)

            if v24.Magnitude ~= 0 then
                local PrimaryPartPosition, PrimaryPartPosition2 = PrimaryPart.Position, PrimaryPart.Position

                PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition, PrimaryPartPosition2 + v24) * CFrame.Angles(math.sign(CurrentCamera.CFrame.LookVector.Y) * 0.2617993877991494, 0, 0)
            end
        end

        v16.CFrame = CurrentCamera.CFrame

        if n1 > 0.5 then
            local v26 = v23 / 0.2617993877991494 * 0.5

            if math.sign(CurrentCamera.CFrame.LookVector.Y) == 1 and v12.WalkSpeed > 0 then
                v12.WalkSpeed -= v26
            elseif v12.WalkSpeed < 37 then
                v12.WalkSpeed += v26
            end

            n1 -= 0.5
        end

        n1 += p14

        local v27 = 1 - v23
        local Y2 = CurrentCamera.CFrame.LookVector.Y
        local t5 = {
            -1, 1
        }
        local t6 = {
            0.7, 1.25
        }
        local v28 = (v27 * math.sign(Y2) - t5[1]) * (t6[2] - t6[1]) / (t5[2] - t5[1]) + t6[1]
        local t7 = {
            0, 35
        }
        local t8 = {
            -0.3, 0
        }
        local v29 = ((AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude - t7[1]) * (t8[2] - t8[1]) / (t7[2] - t7[1]) + t8[1]
        local v32 = v1.DragConstant * (math.pow(math.clamp(AssemblyLinearVelocity.Y, -100, 100), 2) / 2) * math.sign(Character.PrimaryPart.AssemblyLinearVelocity.Y) / 13

        v15.Force = Vector3.new(0, (Workspace.Gravity * math.max(0.7, v28 + v29) - v32) * v18, 0)
    end)

    p10.activeGliderMaid:GiveTask(function() -- line: 341
        -- upvalues: connection (copy)
        connection:Disconnect()
    end)

    if DeviceUtil.isMobileControls() then
        local v35 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v35 then
            default.Warn("[HangGliderController] PlayerGui was not available after 5 seconds.")

            return nil
        end

        local t9 = {
            ResetOnSpawn = false
        }
        local t10 = {}
        local v36 = #t10
        local t11 = {
            Image = BedwarsImageId.DOWN_MOBILE
        }

        t11.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)

        t11.OnClick = function() -- line: 364
            -- upvalues: p10 (copy)
            p10:sendCloseHangGliderEvent()
        end

        t10[v36 + 1] = src2.createElement(MobileButton, t11)

        local v37 = src2.mount(src2.createElement("ScreenGui", t9, t10), v35)

        p10.activeGliderMaid:GiveTask(function() -- line: 369
            -- upvalues: v37 (copy), src2 (copy)
            src2.unmount(v37)
        end)
    else
        local v39 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(ActionButton, {
            actionName = "HangGliderDismount",
            text = "Dismount Glider",
            interactionKey = Enum.KeyCode.X,
            gamepadInteractionKey = GamepadAction.CloseMenu,
            onActivated = function() -- onActivated | line: 378
                -- upvalues: p10 (copy)
                if p10.hangGliderActive then
                    p10:sendCloseHangGliderEvent()
                end
            end
        }))

        p10.activeGliderMaid:GiveTask(v39)
    end
end

function self.closeHangGlider(p15) -- line: 388
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), RunService (copy), Workspace (copy), ClientStore (copy)
    p15.hangGliderActive = false

    for _, v40 in p15.activeForces do
        v40:Destroy()
    end

    table.clear(p15.activeForces)
    RunService:UnbindFromRenderStep("HangGliderThrust")

    local Character = Players.LocalPlayer.Character
    local v41 = if Character == nil then Character else Character:WaitForChild("Humanoid", 5)
    local v42

    if Character then
        local v43 = not (if v41 == nil then v41 else v41:IsA("Humanoid"))

        v42 = v43 and Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace)
    else
        v42 = Character
    end

    if v42 then
        default.Warn("[HangGliderController] Local character Humanoid was not available while closing the glider.")
    end

    if if v41 == nil then v41 else v41:IsA("Humanoid") then
        v41.WalkSpeed = 14
    end

    if not DeviceUtil.isMobileControls() or not ClientStore:getState().Settings.mobileShiftLock then
        KnitClient2.Controllers.MobileShiftLockController:disable()
    end

    p15.activeGliderMaid:DoCleaning()
end

function self.sendCloseHangGliderEvent(_) -- line: 429
    -- upvalues: default2 (copy)
    default2.Client:Get("HangGliderClose"):SendToServer({})
end

function self.canOpenHangGlider(p17) -- line: 433
    -- upvalues: Players (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v44 = EntityUtil:getLocalPlayerEntity()

    if not v44 or StatusEffectUtil:hasAnyActive(v44:getInstance(), {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED
    }) then
        return false
    end

    local Humanoid = Players.LocalPlayer.Character:FindFirstChild("Humanoid")

    return p17.acceptedGlidingStates[Humanoid:GetState()] ~= nil
end

function self.isRelevantItem(_, p19) -- line: 452
    -- upvalues: ItemType (copy)
    return p19.itemType == ItemType.HANG_GLIDER
end

function self.onEnable(p20, p21) -- line: 455
    -- upvalues: Flamework (copy), default (copy), ColorUtil (copy), DeviceUtil (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), ClientStore (copy), BedwarsImageId (copy)
    local myTeam = ClientStore:getState().Game.myTeam

    if myTeam ~= nil then
        myTeam = myTeam.color
    end

    if myTeam == nil then
        myTeam = Color3.fromRGB(255, 255, 255)
    end

    p20:onHandItemModel(p21, function(p22) -- line: 467
        -- upvalues: myTeam (ref), ColorUtil (copy)
        p22.Handle.LightStripe.Color = myTeam
        p22.Handle.DarkStripe.Color = ColorUtil.darken(myTeam, 0.5)
    end)

    local v46 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "open-glider",
        boundFunction = function(_, p24, _) -- boundFunction | line: 476
            -- upvalues: p20 (copy)
            if p24 == Enum.UserInputState.Begin then
                if p20.hangGliderActive or not p20:canOpenHangGlider() then
                    return nil
                end

                p20:openHangGlider()
            end
        end
    })

    p20.maid:GiveTask(v46)

    if DeviceUtil.isMobileControls() then
        p20:setupYield(function() -- line: 490
            -- upvalues: p20 (copy), default (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
            local v47 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v47 then
                local v48 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = BedwarsImageId.UP_MOBILE,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 504
                            -- upvalues: p20 (copy)
                            if p20.hangGliderActive then
                                p20:sendCloseHangGliderEvent()

                                return nil
                            end

                            if not p20:canOpenHangGlider() then
                                return nil
                            end

                            p20:openHangGlider()
                        end
                    })
                }), v47)

                return function() -- line: 516
                    -- upvalues: v48 (copy), src2 (copy)
                    src2.unmount(v48)
                end
            end

            default.Warn("[HangGliderController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 494
                return nil
            end
        end)
    end
end

function self.onDisable(p26) -- line: 522
    p26.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
