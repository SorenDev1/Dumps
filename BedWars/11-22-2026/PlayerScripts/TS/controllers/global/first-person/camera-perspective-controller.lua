-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, GuiService, Players, RunService = services.ContextActionService, services.GuiService, services.Players, services.RunService
local TweenService, UserInputService, Workspace = services.TweenService, services.UserInputService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "CameraPerspectiveController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CameraPerspectiveController"
    p1.PerspectiveChanged = signal.new()
    p1.cachedCameraPerspective = 1
    p1.lockCameraEnabled = false
    p1.zoomAttempts = 0
    p1.lastZoomAttempt = 0
    p1.nextZoomWarning = 0
    p1.pinchAttemptRecorded = false
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: KnitClient (copy), ContextActionService (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), Setting (copy)
    RunService:BindToRenderStep("perspective-check", Enum.RenderPriority.Camera.Value, function(_) -- line: 46
        -- upvalues: p2 (copy)
        local cachedCameraPerspective = p2.cachedCameraPerspective

        p2.cachedCameraPerspective = p2:calculateCameraPerspective()

        if cachedCameraPerspective ~= p2.cachedCameraPerspective then
            p2.PerspectiveChanged:Fire(p2.cachedCameraPerspective)
        end
    end)
    ContextActionService:BindActionAtPriority("CameraLockedZoomWarning", function(_, p5, p6) -- line: 53
        -- upvalues: p2 (copy)
        if if p6.UserInputType == Enum.UserInputType.MouseWheel then p5 == Enum.UserInputState.Change and p6.Position.Z ~= 0 else p5 == Enum.UserInputState.Begin then
            p2:recordLockedZoomAttempt()
        end

        return Enum.ContextActionResult.Pass
    end, false, 2002, Enum.UserInputType.MouseWheel, Enum.KeyCode.I, Enum.KeyCode.O, Enum.KeyCode.ButtonR3)
    UserInputService.TouchPinch:Connect(function(_, p8, _, p10, p11) -- line: 59
        -- upvalues: p2 (copy)
        if p10 == Enum.UserInputState.Begin then
            p2.pinchAttemptRecorded = false
        end

        if p11 or not p2:canWarnAboutLockedZoom() then
            p2.pinchAttemptRecorded = true
        end

        if p10 == Enum.UserInputState.Change and not p2.pinchAttemptRecorded and math.abs(p8 - 1) >= 0.05 then
            p2.pinchAttemptRecorded = true
            p2:recordLockedZoomAttempt()
        end
    end)
    ClientSyncEvents.SettingChanged:connect(function(p12) -- line: 71
        -- upvalues: p2 (copy), Setting (copy)
        if p12.setting ~= Setting.LOCK_CAMERA then
            return nil
        end

        p2:applyLockCamera(p12.value)
    end)
    KnitClient.Controllers.SettingsController:waitForSettingsAsync():andThen(function(p13) -- line: 79
        -- upvalues: p2 (copy), Setting (copy)
        if p13[Setting.LOCK_CAMERA] then
            p2:applyLockCamera(true)
        end
    end)
end

function self.applyLockCamera(p14, p15) -- line: 86
    -- upvalues: KnitClient (copy), ContextActionService (copy), Players (copy), Workspace (copy)
    p14.lockCameraEnabled = p15
    p14.zoomAttempts = 0
    p14.pinchAttemptRecorded = true

    local zoomWarningMaid = p14.zoomWarningMaid

    if zoomWarningMaid ~= nil then
        zoomWarningMaid:DoCleaning()
    end

    p14.zoomWarningMaid = nil

    if p15 then
        if p14.cachedCameraPerspective == 0 then
            Players.LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
            KnitClient.Controllers.MobileShiftLockController:blockShiftLock(true)
        elseif p14.cachedCameraPerspective == 1 then
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera and not p14.savedZoomDistances then
                local LocalPlayer = Players.LocalPlayer
                local Magnitude = (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude

                p14.savedZoomDistances = {
                    LocalPlayer.CameraMinZoomDistance,
                    LocalPlayer.CameraMaxZoomDistance
                }
                LocalPlayer.CameraMinZoomDistance = Magnitude
                LocalPlayer.CameraMaxZoomDistance = Magnitude
            end

            ContextActionService:BindAction("DisableMouseWheel", function(_, _, _) -- line: 113
                return Enum.ContextActionResult.Sink
            end, false, Enum.UserInputType.MouseWheel)
            ContextActionService:BindActionAtPriority("DisableBaseCameraKeyboardZoom", function() -- line: 117
                return Enum.ContextActionResult.Sink
            end, false, 2001, Enum.KeyCode.I, Enum.KeyCode.O)
        end
    else
        Players.LocalPlayer.CameraMode = Enum.CameraMode.Classic
        KnitClient.Controllers.MobileShiftLockController:blockShiftLock(false)
        ContextActionService:UnbindAction("DisableMouseWheel")
        ContextActionService:UnbindAction("DisableBaseCameraKeyboardZoom")

        if p14.savedZoomDistances then
            local savedZoomDistances = p14.savedZoomDistances
            local v4 = savedZoomDistances[1]
            local v5 = savedZoomDistances[2]

            Players.LocalPlayer.CameraMinZoomDistance = v4
            Players.LocalPlayer.CameraMaxZoomDistance = v5
            p14.savedZoomDistances = nil
        end
    end
end

function self.canWarnAboutLockedZoom(p19) -- line: 137
    -- upvalues: Flamework (copy), UILayers (copy), GuiService (copy), UserInputService (copy), Workspace (copy)
    local lockCameraEnabled = p19.lockCameraEnabled and not UserInputService:GetFocusedTextBox() and not GuiService.MenuIsOpen

    if not lockCameraEnabled then
        return lockCameraEnabled
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CameraType
    end

    return CurrentCamera == Enum.CameraType.Custom and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isLayerOpen(UILayers.MAIN) and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isLayerOpen(UILayers.OVERLAY)
end

function self.recordLockedZoomAttempt(p20) -- line: 151
    -- upvalues: Flamework (copy), src (copy), TweenService (copy)
    if not p20:canWarnAboutLockedZoom() then
        return nil
    end

    local elapsed = os.clock()

    if elapsed < p20.nextZoomWarning then
        return nil
    end

    p20.zoomAttempts = if elapsed - p20.lastZoomAttempt <= 3 then p20.zoomAttempts + 1 else 1
    p20.lastZoomAttempt = elapsed

    if p20.zoomAttempts < 2 then
        return nil
    end

    p20.zoomAttempts = 0
    p20.nextZoomWarning = elapsed + 15

    local zoomWarningMaid = p20.zoomWarningMaid

    if zoomWarningMaid ~= nil then
        zoomWarningMaid:DoCleaning()
    end

    local v7 = src.createRef()
    local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement("TextLabel", {
        [src.Ref] = v7,
        Size = UDim2.fromOffset(280, 30),
        BackgroundTransparency = 1,
        Text = "Camera zoom is locked\nSettings > General > Lock Camera",
        Font = Enum.Font.Roboto,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeTransparency = 0.5,
        Active = false,
        Selectable = false
    }))

    p20.zoomWarningMaid = v8
    task.delay(2.8, function() -- line: 184
        -- upvalues: p20 (copy), v7 (copy), v8 (copy), TweenService (copy)
        if p20.zoomWarningMaid ~= v8 then
            return nil
        end

        local v9 = v7:getValue()

        if not v9 then
            return nil
        end

        local v10 = TweenService:Create(v9, TweenInfo.new(0.2), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        })

        v8:GiveTask(v10)
        v10:Play()
    end)
    task.delay(3, function() -- line: 199
        -- upvalues: p20 (copy), v8 (copy)
        if p20.zoomWarningMaid ~= v8 then
            return nil
        end

        v8:DoCleaning()
        p20.zoomWarningMaid = nil
    end)
end

function self.calculateCameraPerspective(p21) -- line: 207
    -- upvalues: Workspace (copy)
    if not Workspace.CurrentCamera then
        return p21.cachedCameraPerspective
    end

    if (Workspace.CurrentCamera.CFrame.Position - Workspace.CurrentCamera.Focus.Position).Magnitude <= 1 then
        return 0
    end

    return 1
end

function self.getCameraPerspective(p22) -- line: 219
    return p22.cachedCameraPerspective
end

return {
    CameraPerspectiveController = KnitClient.CreateController(self.new())
}
