-- https://lua.expert

local t1 = {}

t1.__index = t1

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Workspace = game:GetService("Workspace")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local VRService = game:GetService("VRService")

script.Parent:WaitForChild("CommonUtils")

local Keyboard = require(script:WaitForChild("Keyboard"))
local Gamepad = require(script:WaitForChild("Gamepad"))
local DynamicThumbstick = require(script:WaitForChild("DynamicThumbstick"))

local function v1() -- line: 34
    return UserSettings():IsUserFeatureEnabled("UserDynamicThumbstickSafeAreaUpdate")
end

local ok, result = pcall(v1)
local v2 = ok and result
local TouchThumbstick = require(script:WaitForChild("TouchThumbstick"))
local ClickToMoveController = require(script:WaitForChild("ClickToMoveController"))
local TouchJump = require(script:WaitForChild("TouchJump"))
local VehicleController = require(script:WaitForChild("VehicleController"))
local Value = Enum.ContextActionPriority.Medium.Value
local t2 = {
    [Enum.TouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.DevTouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.TouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevTouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.TouchMovementMode.Default] = DynamicThumbstick,
    [Enum.ComputerMovementMode.Default] = Keyboard,
    [Enum.ComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.Scriptable] = nil,
    [Enum.ComputerMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevComputerMovementMode.ClickToMove] = ClickToMoveController
}
local t3 = {
    [Enum.UserInputType.Keyboard] = Keyboard,
    [Enum.UserInputType.MouseButton1] = Keyboard,
    [Enum.UserInputType.MouseButton2] = Keyboard,
    [Enum.UserInputType.MouseButton3] = Keyboard,
    [Enum.UserInputType.MouseWheel] = Keyboard,
    [Enum.UserInputType.MouseMovement] = Keyboard,
    [Enum.UserInputType.Gamepad1] = Gamepad,
    [Enum.UserInputType.Gamepad2] = Gamepad,
    [Enum.UserInputType.Gamepad3] = Gamepad,
    [Enum.UserInputType.Gamepad4] = Gamepad
}
local v3 = nil

function t1.new() -- line: 93
    -- upvalues: t1 (copy), Players (copy), RunService (copy), UserInputService (copy), GuiService (copy), UserGameSettings (copy), VehicleController (copy), Value (copy)
    local self = setmetatable({}, t1)

    self.controllers = {}
    self.activeControlModule = nil
    self.activeController = nil
    self.touchJumpController = nil
    self.moveFunction = Players.LocalPlayer.Move
    self.humanoid = nil
    self.lastInputType = Enum.UserInputType.None
    self.controlsEnabled = true
    self.humanoidSeatedConn = nil
    self.vehicleController = nil
    self.touchControlFrame = nil
    self.currentTorsoAngle = 0
    self.inputMoveVector = Vector3.new(0, 0, 0)
    self.vehicleController = VehicleController.new(Value)
    Players.LocalPlayer.CharacterAdded:Connect(function(p1) -- line: 119
        -- upvalues: self (copy)
        self:OnCharacterAdded(p1)
    end)
    Players.LocalPlayer.CharacterRemoving:Connect(function(p2) -- line: 120
        -- upvalues: self (copy)
        self:OnCharacterRemoving(p2)
    end)

    if Players.LocalPlayer.Character then
        self:OnCharacterAdded(Players.LocalPlayer.Character)
    end

    RunService:BindToRenderStep("ControlScriptRenderstep", Enum.RenderPriority.Input.Value, function(p3) -- line: 125
        -- upvalues: self (copy)
        self:OnRenderStepped(p3)
    end)
    UserInputService.LastInputTypeChanged:Connect(function(p4) -- line: 129
        -- upvalues: self (copy)
        self:OnLastInputTypeChanged(p4)
    end)
    UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() -- line: 134
        -- upvalues: self (copy)
        self:OnTouchMovementModeChange()
    end)
    Players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() -- line: 137
        -- upvalues: self (copy)
        self:OnTouchMovementModeChange()
    end)
    UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function() -- line: 141
        -- upvalues: self (copy)
        self:OnComputerMovementModeChange()
    end)
    Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- line: 144
        -- upvalues: self (copy)
        self:OnComputerMovementModeChange()
    end)
    self.playerGui = nil
    self.touchGui = nil
    self.playerGuiAddedConn = nil
    GuiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function() -- line: 153
        -- upvalues: self (copy)
        self:UpdateTouchGuiVisibility()
        self:UpdateActiveControlModuleEnabled()
    end)

    if UserInputService.TouchEnabled then
        self.playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if self.playerGui then
            self:CreateTouchGuiContainer()
            self:OnLastInputTypeChanged(UserInputService:GetLastInputType())
        else
            self.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(p5) -- line: 164
                -- upvalues: self (copy), UserInputService (copy)
                if not p5:IsA("PlayerGui") then
                    return
                end

                self.playerGui = p5
                self:CreateTouchGuiContainer()
                self.playerGuiAddedConn:Disconnect()
                self.playerGuiAddedConn = nil
                self:OnLastInputTypeChanged(UserInputService:GetLastInputType())
            end)
        end
    else
        self:OnLastInputTypeChanged(UserInputService:GetLastInputType())
    end

    return self
end

function t1:GetMoveVector() -- line: 184
    if self.activeController then
        return self.activeController:GetMoveVector()
    end

    return (Vector3.new(0, 0, 0))
end

local function NormalizeAngle(p7) -- line: 191
    local v5 = (p7 + 12.566370614359172) % 6.283185307179586

    if v5 > 3.141592653589793 then
        v5 -= 6.283185307179586
    end

    return v5
end

local function AverageAngle(p8, p9) -- line: 199
    local v6 = (p9 - p8 + 12.566370614359172) % 6.283185307179586

    if v6 > 3.141592653589793 then
        v6 -= 6.283185307179586
    end

    local v7 = (p8 + v6 / 2 + 12.566370614359172) % 6.283185307179586

    if v7 > 3.141592653589793 then
        v7 -= 6.283185307179586
    end

    return v7
end

function t1:GetEstimatedVRTorsoFrame() -- line: 204
    -- upvalues: VRService (copy)
    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local _, v8 = UserCFrame:ToEulerAnglesYXZ()
    local v9 = -v8

    if not VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        self.currentTorsoAngle = v9

        return CFrame.new(UserCFrame.Position) * CFrame.fromEulerAnglesYXZ(0, -self.currentTorsoAngle, 0)
    end

    local UserCFrame2 = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand)
    local UserCFrame3 = VRService:GetUserCFrame(Enum.UserCFrame.RightHand)
    local v10 = UserCFrame.Position - UserCFrame2.Position
    local v11 = UserCFrame.Position - UserCFrame3.Position
    local v12 = -math.atan2(v10.X, v10.Z)
    local v13 = (-math.atan2(v11.X, v11.Z) - v12 + 12.566370614359172) % 6.283185307179586

    if v13 > 3.141592653589793 then
        v13 -= 6.283185307179586
    end

    local v14 = (v12 + v13 / 2 + 12.566370614359172) % 6.283185307179586

    if v14 > 3.141592653589793 then
        v14 -= 6.283185307179586
    end

    local v15 = (v9 - self.currentTorsoAngle + 12.566370614359172) % 6.283185307179586

    if v15 > 3.141592653589793 then
        v15 -= 6.283185307179586
    end

    local v16 = (v14 - self.currentTorsoAngle + 12.566370614359172) % 6.283185307179586

    if v16 > 3.141592653589793 then
        v16 -= 6.283185307179586
    end

    if not (v16 > -1.5707963267948966 and v16 < 1.5707963267948966) then
        v16 = v15
    end

    local v17 = math.min(v16, v15)
    local v18 = math.max(v16, v15)

    if not (v17 > 0) then
        v17 = if v18 < 0 then v18 else 0
    end

    self.currentTorsoAngle = v17 + self.currentTorsoAngle

    return CFrame.new(UserCFrame.Position) * CFrame.fromEulerAnglesYXZ(0, -self.currentTorsoAngle, 0)
end

function t1:GetActiveController() -- line: 248
    return self.activeController
end

function t1:UpdateActiveControlModuleEnabled() -- line: 253
    -- upvalues: Players (copy), UserInputService (copy), GuiService (copy), DynamicThumbstick (copy), TouchThumbstick (copy), ClickToMoveController (copy), TouchJump (copy)
    local function v19() -- line: 266
        -- upvalues: self (copy), Players (copy), DynamicThumbstick (copy), TouchThumbstick (copy), ClickToMoveController (copy), TouchJump (copy)
        if self.touchControlFrame and (self.activeControlModule == ClickToMoveController or self.activeControlModule == TouchThumbstick or self.activeControlModule == DynamicThumbstick) then
            if not self.controllers[TouchJump] then
                self.controllers[TouchJump] = TouchJump.new()
            end

            self.touchJumpController = self.controllers[TouchJump]
            self.touchJumpController:Enable(true, self.touchControlFrame)
        elseif self.touchJumpController then
            self.touchJumpController:Enable(false)
        end

        if self.activeControlModule == ClickToMoveController then
            self.activeController:Enable(true, Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, self.touchJumpController)
        elseif self.touchControlFrame then
            self.activeController:Enable(true, self.touchControlFrame)
        else
            self.activeController:Enable(true)
        end
    end

    if self.activeController then
        if not self.controlsEnabled or not GuiService.TouchControlsEnabled and UserInputService.TouchEnabled and (self.activeControlModule == ClickToMoveController or self.activeControlModule == TouchThumbstick or self.activeControlModule == DynamicThumbstick) then
            self.activeController:Enable(false)

            if self.touchJumpController then
                self.touchJumpController:Enable(false)
            end

            if self.moveFunction then
                self.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true)
            end
        else
            v19()
        end
    end
end

function t1:Enable(p14) -- line: 325
    local v20 = p14 == nil or p14

    if self.controlsEnabled ~= v20 then
        self.controlsEnabled = v20

        if self.activeController then
            self:UpdateActiveControlModuleEnabled()
        end
    end
end

function t1.Disable(p15) -- line: 340
    p15:Enable(false)
end

function t1.SelectComputerMovementModule(_) -- line: 346
    -- upvalues: Players (copy), UserInputService (copy), UserGameSettings (copy), Keyboard (copy), ClickToMoveController (copy), t2 (copy), t3 (copy), v3 (ref)
    if not UserInputService.KeyboardEnabled and not UserInputService.GamepadEnabled then
        return nil, false
    end

    local DevComputerMovementMode = Players.LocalPlayer.DevComputerMovementMode
    local v21

    if DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice then
        v21 = t3[v3]

        if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove and v21 == Keyboard then
            v21 = ClickToMoveController
        end
    else
        v21 = t2[DevComputerMovementMode]

        if not v21 and DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
            warn("No character control module is associated with DevComputerMovementMode ", DevComputerMovementMode)
        end
    end

    if v21 then
        return v21, true
    end

    if DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
        return nil, true
    end

    return nil, false
end

function t1.SelectTouchModule(_) -- line: 384
    -- upvalues: Players (copy), UserInputService (copy), UserGameSettings (copy), t2 (copy)
    if not UserInputService.TouchEnabled then
        return nil, false
    end

    local DevTouchMovementMode = Players.LocalPlayer.DevTouchMovementMode
    local v22

    if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        v22 = t2[UserGameSettings.TouchMovementMode]
    else
        if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
            return nil, true
        end

        v22 = t2[DevTouchMovementMode]
    end

    return v22, true
end

local function getGamepadRightThumbstickPosition() -- line: 400
    -- upvalues: UserInputService (copy)
    local GamepadState = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)

    for _, v23 in pairs(GamepadState) do
        if v23.KeyCode == Enum.KeyCode.Thumbstick2 then
            return v23.Position
        end
    end

    return (Vector3.new(0, 0, 0))
end

function t1:calculateRawMoveVector(p19, p20) -- line: 410
    -- upvalues: Workspace (copy), VRService (copy), getGamepadRightThumbstickPosition (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return p20
    end

    local _CFrame = CurrentCamera.CFrame

    if VRService.VREnabled and p19.RootPart then
        VRService:GetUserCFrame(Enum.UserCFrame.Head)

        local EstimatedVRTorsoFrame = self:GetEstimatedVRTorsoFrame()

        if (CurrentCamera.Focus.Position - _CFrame.Position).Magnitude < 3 then
            _CFrame *= EstimatedVRTorsoFrame
        else
            _CFrame = CurrentCamera.CFrame * (EstimatedVRTorsoFrame.Rotation + EstimatedVRTorsoFrame.Position * CurrentCamera.HeadScale)
        end
    end

    if p19:GetState() == Enum.HumanoidStateType.Swimming then
        if not VRService.VREnabled then
            return _CFrame:VectorToWorldSpace(p20)
        end

        local v24 = Vector3.new(p20.X, 0, p20.Z)

        if v24.Magnitude < 0.01 then
            return (Vector3.new(0, 0, 0))
        end

        local v25 = -getGamepadRightThumbstickPosition().Y * 1.3962634015954636
        local v28 = math.atan2(-v24.X, -v24.Z)
        local _, v29 = _CFrame:ToEulerAnglesYXZ()
        local v30 = v28 + v29

        return CFrame.fromEulerAnglesYXZ(v25, v30, 0).LookVector
    end

    local _, _, _, Components, Components2, Components3, _, _, Components4, _, _, Components5 = _CFrame:GetComponents()

    if not (Components4 < 1 and Components4 > -1) then
        Components3 = -Components2 * math.sign(Components4)
    else
        Components = Components5
    end

    local v32 = math.sqrt(Components * Components + Components3 * Components3)

    return (Vector3.new((Components * p20.X + Components3 * p20.Z) / v32, 0, (Components * p20.Z - Components3 * p20.X) / v32))
end

function t1:OnRenderStepped(p22) -- line: 469
    -- upvalues: Players (copy), VRService (copy), Gamepad (copy)
    if self.activeController and self.activeController.enabled and self.humanoid then
        local MoveVector = self.activeController:GetMoveVector()
        local v35 = self.activeController:IsMoveVectorCameraRelative()
        local ClickToMoveController = self:GetClickToMoveController()

        if self.activeController == ClickToMoveController then
            ClickToMoveController:OnRenderStepped(p22)
        elseif MoveVector.magnitude > 0 then
            ClickToMoveController:CleanupPath()
        else
            ClickToMoveController:OnRenderStepped(p22)
            MoveVector = ClickToMoveController:GetMoveVector()
            v35 = ClickToMoveController:IsMoveVectorCameraRelative()
        end

        local v36 = if self.vehicleController then self.vehicleController:Update(MoveVector, v35, self.activeControlModule == Gamepad) else MoveVector

        if v35 then
            v36 = self:calculateRawMoveVector(self.humanoid, v36)
        end

        self.inputMoveVector = v36

        if VRService.VREnabled then
            v36 = self:updateVRMoveVector(v36)
        end

        self.moveFunction(Players.LocalPlayer, v36, false)
        self.humanoid.Jump = self.activeController:GetIsJumping() or self.touchJumpController and self.touchJumpController:GetIsJumping()
    end
end

function t1:updateVRMoveVector(p24) -- line: 518
    -- upvalues: VRService (copy)
    local CurrentCamera = workspace.CurrentCamera
    local v37 = (CurrentCamera.Focus.Position - CurrentCamera.CFrame.Position).Magnitude < 5

    if p24.Magnitude ~= 0 or not v37 or not VRService.AvatarGestures or not self.humanoid or self.humanoid.Sit then
        return p24
    end

    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local v38 = UserCFrame.Rotation + UserCFrame.Position * CurrentCamera.HeadScale
    local v39 = -0.7 * self.humanoid.RootPart.Size.Y / 2
    local v40 = (CurrentCamera.CFrame * v38 * CFrame.new(0, v39, 0)).Position - self.humanoid.RootPart.CFrame.Position

    return (Vector3.new(v40.x, 0, v40.z))
end

function t1:OnHumanoidSeated(p26, p27) -- line: 543
    -- upvalues: Value (copy)
    if p26 then
        if p27 and p27:IsA("VehicleSeat") then
            if not self.vehicleController then
                self.vehicleController = self.vehicleController.new(Value)
            end

            self.vehicleController:Enable(true, p27)
        end
    elseif self.vehicleController then
        self.vehicleController:Enable(false, p27)
    end
end

function t1:OnCharacterAdded(p29) -- line: 558
    self.humanoid = p29:FindFirstChildOfClass("Humanoid")

    while not self.humanoid do
        p29.ChildAdded:wait()
        self.humanoid = p29:FindFirstChildOfClass("Humanoid")
    end

    self:UpdateTouchGuiVisibility()

    if self.humanoidSeatedConn then
        self.humanoidSeatedConn:Disconnect()
        self.humanoidSeatedConn = nil
    end

    self.humanoidSeatedConn = self.humanoid.Seated:Connect(function(p30, p31) -- line: 571
        -- upvalues: self (copy)
        self:OnHumanoidSeated(p30, p31)
    end)
end

function t1:OnCharacterRemoving(_) -- line: 576
    self.humanoid = nil
    self:UpdateTouchGuiVisibility()
end

function t1:UpdateTouchGuiVisibility() -- line: 582
    -- upvalues: GuiService (copy)
    if self.touchGui then
        local v41 = self.humanoid and GuiService.TouchControlsEnabled

        self.touchGui.Enabled = not not v41
    end
end

function t1:SwitchToController(p36) -- line: 596
    -- upvalues: Value (copy)
    if p36 then
        if not self.controllers[p36] then
            self.controllers[p36] = p36.new(Value)
        end

        if self.activeController ~= self.controllers[p36] then
            if self.activeController then
                self.activeController:Enable(false)
            end

            self.activeController = self.controllers[p36]
            self.activeControlModule = p36
            self:UpdateActiveControlModuleEnabled()
        end
    else
        if self.activeController then
            self.activeController:Enable(false)
        end

        self.activeController = nil
        self.activeControlModule = nil
    end
end

function t1:OnLastInputTypeChanged(p38) -- line: 624
    -- upvalues: t3 (copy), v3 (ref)
    if v3 == p38 then
        warn("LastInputType Change listener called with current type.")
    end

    v3 = p38

    if v3 == Enum.UserInputType.Touch then
        local v43, v44 = self:SelectTouchModule()

        if v44 then
            while not self.touchControlFrame do
                wait()
            end

            self:SwitchToController(v43)
        end
    elseif t3[v3] ~= nil then
        local v45 = self:SelectComputerMovementModule()

        if v45 then
            self:SwitchToController(v45)
        end
    end

    self:UpdateTouchGuiVisibility()
end

function t1:OnComputerMovementModeChange() -- line: 651
    local v46, v47 = self:SelectComputerMovementModule()

    if v47 then
        self:SwitchToController(v46)
    end
end

function t1:OnTouchMovementModeChange() -- line: 658
    local v48, v49 = self:SelectTouchModule()

    if v49 then
        while not self.touchControlFrame do
            wait()
        end

        self:SwitchToController(v48)
    end
end

function t1:CreateTouchGuiContainer() -- line: 668
    -- upvalues: v2 (copy)
    if self.touchGui then
        self.touchGui:Destroy()
    end

    self.touchGui = Instance.new("ScreenGui")
    self.touchGui.Name = "TouchGui"
    self.touchGui.ResetOnSpawn = false
    self.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    self:UpdateTouchGuiVisibility()

    if v2 then
        self.touchGui.ClipToDeviceSafeArea = false
    end

    self.touchControlFrame = Instance.new("Frame")
    self.touchControlFrame.Name = "TouchControlFrame"
    self.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
    self.touchControlFrame.BackgroundTransparency = 1
    self.touchControlFrame.Parent = self.touchGui
    self.touchGui.Parent = self.playerGui
end

function t1:GetClickToMoveController() -- line: 691
    -- upvalues: ClickToMoveController (copy), Value (copy)
    if not self.controllers[ClickToMoveController] then
        self.controllers[ClickToMoveController] = ClickToMoveController.new(Value)
    end

    return self.controllers[ClickToMoveController]
end

return t1.new()
