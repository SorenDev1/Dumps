-- https://lua.expert

local t1 = {}

t1.__index = t1

local t2 = {
    "CameraMinZoomDistance",
    "CameraMaxZoomDistance",
    "CameraMode",
    "DevCameraOcclusionMode",
    "DevComputerCameraMode",
    "DevTouchCameraMode",
    "DevComputerMovementMode",
    "DevTouchMovementMode",
    "DevEnableMouseLock"
}
local t3 = {
    "ComputerCameraMovementMode",
    "ComputerMovementMode",
    "ControlMode",
    "GamepadCameraSensitivity",
    "MouseSensitivity",
    "RotationType",
    "TouchCameraMovementMode",
    "TouchMovementMode"
}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CommonUtils = script.Parent:WaitForChild("CommonUtils")
local ConnectionUtil = require(CommonUtils:WaitForChild("ConnectionUtil"))
local FlagUtil = require(CommonUtils:WaitForChild("FlagUtil"))
local CameraUtils = require(script:WaitForChild("CameraUtils"))
local CameraInput = require(script:WaitForChild("CameraInput"))
local ClassicCamera = require(script:WaitForChild("ClassicCamera"))
local OrbitalCamera = require(script:WaitForChild("OrbitalCamera"))
local LegacyCamera = require(script:WaitForChild("LegacyCamera"))
local VehicleCamera = require(script:WaitForChild("VehicleCamera"))
local VRCamera = require(script:WaitForChild("VRCamera"))
local VRVehicleCamera = require(script:WaitForChild("VRVehicleCamera"))
local Invisicam = require(script:WaitForChild("Invisicam"))
local Poppercam = require(script:WaitForChild("Poppercam"))
local TransparencyController = require(script:WaitForChild("TransparencyController"))
local MouseLockController = require(script:WaitForChild("MouseLockController"))
local t4 = {}
local t5 = {}
local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts")

PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle)

local UserRespectLegacyCameraOptions = FlagUtil.getUserFlag("UserRespectLegacyCameraOptions")
local UserPlayerConnectionMemoryLeak = FlagUtil.getUserFlag("UserPlayerConnectionMemoryLeak")

function t1.new() -- line: 101
    -- upvalues: t1 (copy), t2 (copy), t3 (copy), Players (copy), RunService (copy), UserInputService (copy), UserGameSettings (copy), ConnectionUtil (copy), TransparencyController (copy), MouseLockController (copy), UserRespectLegacyCameraOptions (copy), UserPlayerConnectionMemoryLeak (copy)
    local self = setmetatable({}, t1)

    self.activeCameraController = nil
    self.activeOcclusionModule = nil
    self.activeTransparencyController = nil
    self.activeMouseLockController = nil
    self.currentComputerCameraMovementMode = nil
    self.cameraSubjectChangedConn = nil
    self.cameraTypeChangedConn = nil

    if UserPlayerConnectionMemoryLeak then
        self.connectionUtil = ConnectionUtil.new()
    end

    for _, player in pairs(Players:GetPlayers()) do
        self:OnPlayerAdded(player)
    end

    Players.PlayerAdded:Connect(function(p1) -- line: 126
        -- upvalues: self (copy)
        self:OnPlayerAdded(p1)
    end)

    if UserPlayerConnectionMemoryLeak then
        Players.PlayerRemoving:Connect(function(p2) -- line: 131
            -- upvalues: self (copy)
            self:OnPlayerRemoving(p2)
        end)
    end

    self.activeTransparencyController = TransparencyController.new()
    self.activeTransparencyController:Enable(true)

    if not UserInputService.TouchEnabled then
        self.activeMouseLockController = MouseLockController.new()

        local BindableToggleEvent = self.activeMouseLockController:GetBindableToggleEvent()

        if BindableToggleEvent then
            BindableToggleEvent:Connect(function() -- line: 143
                -- upvalues: self (copy)
                self:OnMouseLockToggled()
            end)
        end
    end

    if UserRespectLegacyCameraOptions then
        self:ActivateCameraController()
    else
        self:ActivateCameraController(self:GetCameraControlChoice())
    end

    self:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
    self:OnCurrentCameraChanged()
    RunService:BindToRenderStep("cameraRenderUpdate", Enum.RenderPriority.Camera.Value, function(p3) -- line: 156
        -- upvalues: self (copy)
        self:Update(p3)
    end)

    for _, v2 in pairs(t2) do
        Players.LocalPlayer:GetPropertyChangedSignal(v2):Connect(function() -- line: 160
            -- upvalues: self (copy), v2 (copy)
            self:OnLocalPlayerCameraPropertyChanged(v2)
        end)
    end

    for _, v3 in pairs(t3) do
        UserGameSettings:GetPropertyChangedSignal(v3):Connect(function() -- line: 166
            -- upvalues: self (copy), v3 (copy)
            self:OnUserGameSettingsPropertyChanged(v3)
        end)
    end

    game.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- line: 170
        -- upvalues: self (copy)
        self:OnCurrentCameraChanged()
    end)

    return self
end

function t1.GetCameraMovementModeFromSettings(_) -- line: 177
    -- upvalues: Players (copy), UserInputService (copy), UserGameSettings (copy), CameraUtils (copy)
    if Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        return CameraUtils.ConvertCameraModeEnumToStandard(Enum.ComputerCameraMovementMode.Classic)
    end

    local v4, v5

    if UserInputService.TouchEnabled then
        v4 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevTouchCameraMode)
        v5 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)
    else
        v4 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevComputerCameraMode)
        v5 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)
    end

    if v4 == Enum.DevComputerCameraMovementMode.UserChoice then
        return v5
    end

    return v4
end

function t1:ActivateOcclusionModule(p6) -- line: 202
    -- upvalues: Players (copy), Invisicam (copy), Poppercam (copy), t5 (copy)
    local v6

    if p6 == Enum.DevCameraOcclusionMode.Zoom then
        v6 = Poppercam
    else
        if p6 ~= Enum.DevCameraOcclusionMode.Invisicam then
            warn("CameraScript ActivateOcclusionModule called with unsupported mode")

            return
        end

        v6 = Invisicam
    end

    self.occlusionMode = p6

    if self.activeOcclusionModule and self.activeOcclusionModule:GetOcclusionMode() == p6 then
        if not self.activeOcclusionModule:GetEnabled() then
            self.activeOcclusionModule:Enable(true)
        end
    else
        local activeOcclusionModule = self.activeOcclusionModule

        self.activeOcclusionModule = t5[v6]

        if not self.activeOcclusionModule then
            self.activeOcclusionModule = v6.new()

            if self.activeOcclusionModule then
                t5[v6] = self.activeOcclusionModule
            end
        end

        if not self.activeOcclusionModule then
            return
        end

        if self.activeOcclusionModule:GetOcclusionMode() ~= p6 then
            warn("CameraScript ActivateOcclusionModule mismatch: ", self.activeOcclusionModule:GetOcclusionMode(), "~=", p6)
        end

        if activeOcclusionModule then
            if activeOcclusionModule == self.activeOcclusionModule then
                warn("CameraScript ActivateOcclusionModule failure to detect already running correct module")
            else
                activeOcclusionModule:Enable(false)
            end
        end

        if p6 == Enum.DevCameraOcclusionMode.Invisicam then
            if Players.LocalPlayer.Character then
                self.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer)
            end
        else
            for _, player in pairs(Players:GetPlayers()) do
                if player and player.Character then
                    self.activeOcclusionModule:CharacterAdded(player.Character, player)
                end
            end

            self.activeOcclusionModule:OnCameraSubjectChanged(game.Workspace.CurrentCamera.CameraSubject)
        end

        self.activeOcclusionModule:Enable(true)
    end
end

function t1:ShouldUseVehicleCamera() -- line: 281
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local CameraType, CameraSubject = CurrentCamera.CameraType, CurrentCamera.CameraSubject
    local v7 = CameraType == Enum.CameraType.Custom or CameraType == Enum.CameraType.Follow
    local VehicleSeat = CameraSubject and CameraSubject:IsA("VehicleSeat") or false
    local v8 = self.occlusionMode ~= Enum.DevCameraOcclusionMode.Invisicam

    return VehicleSeat and v7 and v8
end

function t1:ActivateCameraController(p9, p10) -- line: 297
    -- upvalues: VRService (copy), ClassicCamera (copy), OrbitalCamera (copy), LegacyCamera (copy), VehicleCamera (copy), VRCamera (copy), VRVehicleCamera (copy), t4 (copy), UserRespectLegacyCameraOptions (copy)
    local v9, v10

    if UserRespectLegacyCameraOptions then
        v9 = workspace.CurrentCamera.CameraType
        v10 = self:GetCameraMovementModeFromSettings()
    else
        v10 = p9
        v9 = p10
    end

    local v11

    if UserRespectLegacyCameraOptions or v9 ~= nil then
        if v9 == Enum.CameraType.Scriptable then
            if self.activeCameraController then
                self.activeCameraController:Enable(false)
                self.activeCameraController = nil
            end

            return
        end

        if v9 == Enum.CameraType.Custom then
            v10 = self:GetCameraMovementModeFromSettings()
            v11 = nil
        elseif v9 == Enum.CameraType.Track then
            v10 = Enum.ComputerCameraMovementMode.Classic
            v11 = nil
        elseif v9 == Enum.CameraType.Follow then
            v10 = Enum.ComputerCameraMovementMode.Follow
            v11 = nil
        elseif v9 == Enum.CameraType.Orbital then
            v10 = Enum.ComputerCameraMovementMode.Orbital
            v11 = nil
        elseif v9 ~= Enum.CameraType.Attach and v9 ~= Enum.CameraType.Watch and v9 ~= Enum.CameraType.Fixed then
            v11 = nil
            warn("CameraScript encountered an unhandled Camera.CameraType value: ", v9)
        else
            v11 = LegacyCamera
        end
    end

    if not v11 then
        if VRService.VREnabled then
            v11 = VRCamera
        elseif v10 ~= Enum.ComputerCameraMovementMode.Classic and v10 ~= Enum.ComputerCameraMovementMode.Follow and v10 ~= Enum.ComputerCameraMovementMode.Default and v10 ~= Enum.ComputerCameraMovementMode.CameraToggle then
            if v10 ~= Enum.ComputerCameraMovementMode.Orbital then
                warn("ActivateCameraController did not select a module.")

                return
            end

            v11 = OrbitalCamera
        else
            v11 = ClassicCamera
        end
    end

    if self:ShouldUseVehicleCamera() then
        v11 = if VRService.VREnabled then VRVehicleCamera else VehicleCamera
    end

    local v12

    if t4[v11] then
        v12 = t4[v11]

        if v12.Reset then
            v12:Reset()
        end
    else
        v12 = v11.new()
        t4[v11] = v12
    end

    if self.activeCameraController then
        if self.activeCameraController == v12 then
            if not self.activeCameraController:GetEnabled() then
                self.activeCameraController:Enable(true)
            end
        else
            self.activeCameraController:Enable(false)
            self.activeCameraController = v12
            self.activeCameraController:Enable(true)
        end
    elseif v12 ~= nil then
        self.activeCameraController = v12
        self.activeCameraController:Enable(true)
    end

    if self.activeCameraController then
        if UserRespectLegacyCameraOptions then
            self.activeCameraController:SetCameraMovementMode(v10)
            self.activeCameraController:SetCameraType(v9)
        elseif v10 ~= nil then
            self.activeCameraController:SetCameraMovementMode(v10)
        elseif v9 ~= nil then
            self.activeCameraController:SetCameraType(v9)
        end
    end
end

function t1:OnCameraSubjectChanged() -- line: 409
    local CurrentCamera = workspace.CurrentCamera
    local v13 = CurrentCamera and CurrentCamera.CameraSubject

    if self.activeTransparencyController then
        self.activeTransparencyController:SetSubject(v13)
    end

    if self.activeOcclusionModule then
        self.activeOcclusionModule:OnCameraSubjectChanged(v13)
    end

    self:ActivateCameraController(nil, CurrentCamera.CameraType)
end

function t1.OnCameraTypeChanged(p12, p13) -- line: 424
    -- upvalues: UserInputService (copy), CameraUtils (copy)
    if p13 == Enum.CameraType.Scriptable and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        CameraUtils.restoreMouseBehavior()
    end

    p12:ActivateCameraController(nil, p13)
end

function t1:OnCurrentCameraChanged() -- line: 436
    local CurrentCamera = game.Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if self.cameraSubjectChangedConn then
        self.cameraSubjectChangedConn:Disconnect()
    end

    if self.cameraTypeChangedConn then
        self.cameraTypeChangedConn:Disconnect()
    end

    self.cameraSubjectChangedConn = CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function() -- line: 448
        -- upvalues: self (copy), CurrentCamera (copy)
        self:OnCameraSubjectChanged(CurrentCamera.CameraSubject)
    end)
    self.cameraTypeChangedConn = CurrentCamera:GetPropertyChangedSignal("CameraType"):Connect(function() -- line: 452
        -- upvalues: self (copy), CurrentCamera (copy)
        self:OnCameraTypeChanged(CurrentCamera.CameraType)
    end)
    self:OnCameraSubjectChanged(CurrentCamera.CameraSubject)
    self:OnCameraTypeChanged(CurrentCamera.CameraType)
end

function t1:OnLocalPlayerCameraPropertyChanged(p16) -- line: 460
    -- upvalues: Players (copy), CameraUtils (copy)
    if p16 == "CameraMode" then
        if Players.LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            if Players.LocalPlayer.CameraMode == Enum.CameraMode.Classic then
                local CameraMovementModeFromSettings = self:GetCameraMovementModeFromSettings()

                self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(CameraMovementModeFromSettings))
            else
                warn("Unhandled value for property player.CameraMode: ", Players.LocalPlayer.CameraMode)
            end
        else
            if not self.activeCameraController or self.activeCameraController:GetModuleName() ~= "ClassicCamera" then
                self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(Enum.DevComputerCameraMovementMode.Classic))
            end

            if self.activeCameraController then
                self.activeCameraController:UpdateForDistancePropertyChange()
            end
        end
    elseif p16 == "DevComputerCameraMode" or p16 == "DevTouchCameraMode" then
        local CameraMovementModeFromSettings = self:GetCameraMovementModeFromSettings()

        self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(CameraMovementModeFromSettings))
    elseif p16 == "DevCameraOcclusionMode" then
        self:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode)
    elseif (p16 == "CameraMinZoomDistance" or p16 == "CameraMaxZoomDistance") and self.activeCameraController then
        self.activeCameraController:UpdateForDistancePropertyChange()
    end
end

function t1:OnUserGameSettingsPropertyChanged(p18) -- line: 504
    -- upvalues: CameraUtils (copy)
    if p18 == "ComputerCameraMovementMode" then
        local CameraMovementModeFromSettings = self:GetCameraMovementModeFromSettings()

        self:ActivateCameraController(CameraUtils.ConvertCameraModeEnumToStandard(CameraMovementModeFromSettings))
    end
end

function t1:Update(p20) -- line: 517
    -- upvalues: CameraInput (copy)
    if self.activeCameraController then
        self.activeCameraController:UpdateMouseBehavior()

        local v14, v15 = self.activeCameraController:Update(p20)

        if self.activeOcclusionModule then
            v14, v15 = self.activeOcclusionModule:Update(p20, v14, v15)
        end

        local CurrentCamera = game.Workspace.CurrentCamera

        CurrentCamera.CFrame = v14
        CurrentCamera.Focus = v15

        if self.activeTransparencyController then
            self.activeTransparencyController:Update(p20)
        end

        if CameraInput.getInputEnabled() then
            CameraInput.resetInputForFrameEnd()
        end
    end
end

if not UserRespectLegacyCameraOptions then
    function t1.GetCameraControlChoice(_) -- line: 546
        -- upvalues: Players (copy), UserInputService (copy), UserGameSettings (copy), CameraUtils (copy)
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return
        end

        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch or UserInputService.TouchEnabled then
            if LocalPlayer.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice then
                return CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode)
            end

            return CameraUtils.ConvertCameraModeEnumToStandard(LocalPlayer.DevTouchCameraMode)
        end

        if LocalPlayer.DevComputerCameraMode ~= Enum.DevComputerCameraMovementMode.UserChoice then
            return CameraUtils.ConvertCameraModeEnumToStandard(LocalPlayer.DevComputerCameraMode)
        end

        local v16 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode)

        return CameraUtils.ConvertCameraModeEnumToStandard(v16)
    end
end

function t1:OnCharacterAdded(p23, p24) -- line: 570
    if self.activeOcclusionModule then
        self.activeOcclusionModule:CharacterAdded(p23, p24)
    end
end

function t1:OnCharacterRemoving(p26, p27) -- line: 576
    if self.activeOcclusionModule then
        self.activeOcclusionModule:CharacterRemoving(p26, p27)
    end
end

function t1:OnPlayerAdded(p29) -- line: 582
    -- upvalues: UserPlayerConnectionMemoryLeak (copy)
    if UserPlayerConnectionMemoryLeak then
        self.connectionUtil:trackConnection(("%*CharacterAdded"):format(p29.UserId), p29.CharacterAdded:Connect(function(p30) -- line: 584
            -- upvalues: self (copy), p29 (copy)
            self:OnCharacterAdded(p30, p29)
        end))
        self.connectionUtil:trackConnection(("%*CharacterRemoving"):format(p29.UserId), p29.CharacterRemoving:Connect(function(p31) -- line: 587
            -- upvalues: self (copy), p29 (copy)
            self:OnCharacterRemoving(p31, p29)
        end))
    else
        p29.CharacterAdded:Connect(function(p32) -- line: 591
            -- upvalues: self (copy), p29 (copy)
            self:OnCharacterAdded(p32, p29)
        end)
        p29.CharacterRemoving:Connect(function(p33) -- line: 594
            -- upvalues: self (copy), p29 (copy)
            self:OnCharacterRemoving(p33, p29)
        end)
    end
end

function t1:OnPlayerRemoving(p35) -- line: 600
    self.connectionUtil:disconnect((("%*CharacterAdded"):format(p35.UserId)))
    self.connectionUtil:disconnect((("%*CharacterRemoving"):format(p35.UserId)))
end

function t1:OnMouseLockToggled() -- line: 605
    if self.activeMouseLockController then
        local IsMouseLocked = self.activeMouseLockController:GetIsMouseLocked()
        local MouseLockOffset = self.activeMouseLockController:GetMouseLockOffset()

        if self.activeCameraController then
            self.activeCameraController:SetIsMouseLocked(IsMouseLocked)
            self.activeCameraController:SetMouseLockOffset(MouseLockOffset)
        end
    end
end

return (t1.new())
