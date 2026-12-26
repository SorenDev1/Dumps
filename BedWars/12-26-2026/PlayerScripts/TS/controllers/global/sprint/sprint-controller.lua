-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MathExtras, StatusModifier, WatchCharacter = out.DeviceUtil, out.MathExtras, out.StatusModifier, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, ContextActionService, Players, TweenService = services.ContentProvider, services.ContextActionService, services.Players, services.TweenService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local SprintConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sprint", "sprint-constants").SprintConstants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "SprintController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: MathExtras (copy), StatusModifier (copy), Maid (copy), signal (copy), KnitController (copy), SprintConstants (copy)
    KnitController.constructor(p1)
    p1.Name = "SprintController"
    p1.blockSprintStatusSignal = signal.new()
    p1.sprintMaid = Maid.new()
    p1.sprinting = false
    p1.attemptingSprint = false
    p1.moveSpeedMultiplier = 1
    p1.blockSprint = false
    p1.maxSpeed = nil
    p1.immediateStop = false
    p1.requestedSpeed = SprintConstants.WALK_SPEED
    p1.speedPendingCharacter = nil
    p1.shiftLockEnabled = false
    p1.movementStatusModifier = StatusModifier.new(function(p2) -- line: 54
        -- upvalues: p1 (copy), MathExtras (copy), SprintConstants (copy)
        local n1 = 0
        local v3 = false
        local v4 = false

        for _, v5 in p2 do
            if v5.moveSpeedMultiplier ~= nil then
                if v5.moveSpeedMultiplier == 0 then
                    v4 = true
                else
                    n1 += MathExtras:getPercentFromMultiplier(v5.moveSpeedMultiplier)
                end
            end

            if v5.blockSprint ~= nil then
                v3 = v3 or v5.blockSprint
            end
        end

        p1.blockSprint = v3
        p1.blockSprintStatusSignal:Fire(p1.blockSprint)
        p1.moveSpeedMultiplier = if v4 then 0 else MathExtras:getMultiplierFromPercent(n1)

        for _, v7 in p2 do
            local constantSpeedMultiplier = v7.constantSpeedMultiplier

            if constantSpeedMultiplier ~= nil then
                p1.moveSpeedMultiplier = constantSpeedMultiplier
            end
        end

        if p1.blockSprint then
            p1:stopSprinting(false)
        elseif p1.attemptingSprint and not p1.sprinting then
            p1:startSprinting()
        end

        if p1.sprinting then
            p1:setSpeed(SprintConstants.RUN_SPEED)
        else
            p1:setSpeed(SprintConstants.WALK_SPEED)
        end
    end)
end

function self.KnitStart(p3) -- line: 97
    -- upvalues: DeviceUtil (copy), WatchCharacter (copy), KnitClient (copy), make (copy), ContentProvider (copy), ContextActionService (copy), Players (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), BedwarsImageId (copy), Setting (copy), SprintConstants (copy)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 98
        -- upvalues: p3 (copy)
        p3.movementStatusModifier:clear()
    end)
    p3:setBindingForSprint(false)
    task.spawn(function() -- line: 103
        -- upvalues: p3 (copy), KnitClient (copy), Setting (copy)
        KnitClient.Controllers.SettingsController:waitForSettings()
        p3.shiftLockEnabled = KnitClient.Controllers.SettingsController:getSetting(Setting.PC_SHIFT_LOCK) == true

        if p3.shiftLockEnabled then
            p3:setBindingForSprint(true)
        end
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function(p4) -- line: 111
        -- upvalues: p3 (copy)
        local Locked = p4:GetAttribute("Locked")

        if Locked == 0 or Locked ~= Locked or Locked == "" or not Locked then
            p3.movementStatusModifier:clear()
        end
    end)
    ClientSyncEvents.SettingChanged:connect(function(p5) -- line: 118
        -- upvalues: p3 (copy), Setting (copy)
        local v9 = p5.setting == Setting.PC_SHIFT_LOCK

        v9 = v9 and typeof(p5.value) == "boolean"

        if not v9 then
            return
        end

        local value = p5.value

        p3.shiftLockEnabled = value
        p3:stopSprinting(false)

        if value then
            p3:setBindingForSprint(true)
        else
            p3:setBindingForSprint(false)
        end
    end)
    p3:setSpeed(SprintConstants.WALK_SPEED)

    if UserInputService.GamepadEnabled then
        ContextActionService:BindAction("sprint-gamepad", function(_, p7, _) -- line: 137
            -- upvalues: p3 (copy)
            if p7 == Enum.UserInputState.Begin then
                if p3.sprinting then
                    p3:stopSprinting(true)
                else
                    p3:startSprinting()
                end
            end
        end, false, Enum.KeyCode.ButtonL3)
        ContextActionService:UnbindAction("id")
    end

    WatchCharacter(function(p9, _) -- line: 148
        -- upvalues: p3 (copy), Players (copy)
        if p9 == Players.LocalPlayer then
            if p3.sprinting then
                p3:startSprinting()
            else
                p3:stopSprinting(false)
            end
        end
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 157
        -- upvalues: p3 (copy), KnitClient (copy), Workspace (copy), SprintConstants (copy)
        Workspace.CurrentCamera.FieldOfView = KnitClient.Controllers.FovController:getFOV() * (if p3.sprinting then SprintConstants.RUN_FOV_MULT else 1)
    end)
    task.spawn(function() -- line: 160
        -- upvalues: p3 (copy), DeviceUtil (copy), make (copy), ContentProvider (copy), BedwarsImageId (copy)
        if DeviceUtil.isMobileControls() then
            ContentProvider:PreloadAsync({
                make("ImageLabel", {
                    Image = BedwarsImageId.SPRINT_ON_MOBILE
                })
            })
            p3:startSprinting()
        end
    end)
end

function self.setBindingForSprint(p12, p13) -- line: 169
    -- upvalues: DeviceUtil (copy), ContextActionService (copy)
    if not p13 or DeviceUtil.isMobileControls() then
        ContextActionService:UnbindAction("sprint-pc-lock")
        ContextActionService:BindActionAtPriority("sprint", function(_, p15, _) -- line: 183
            -- upvalues: p12 (copy)
            if p15 == Enum.UserInputState.Begin then
                p12:startSprinting()
            elseif p15 == Enum.UserInputState.End or p15 == Enum.UserInputState.Cancel then
                p12:stopSprinting(true)
            end
        end, false, 1, Enum.KeyCode.LeftShift)
    else
        ContextActionService:UnbindAction("sprint")
        ContextActionService:BindActionAtPriority("sprint-pc-lock", function(_, p18, _) -- line: 172
            -- upvalues: p12 (copy)
            if p18 == Enum.UserInputState.Begin then
                if p12.sprinting then
                    p12:stopSprinting(true)
                else
                    p12:startSprinting()
                end
            end
        end, false, 1, Enum.KeyCode.LeftShift)
    end
end

function self.getMovementStatusModifier(p20) -- line: 192
    return p20.movementStatusModifier
end

function self.setSpeed(p21, p22) -- line: 195
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    p21.requestedSpeed = p22

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local Humanoid = Character:FindFirstChild("Humanoid")

    if if Humanoid == nil then Humanoid else Humanoid:IsA("Humanoid") then
        p21:applyRequestedSpeed(Humanoid)

        return nil
    end

    if p21.speedPendingCharacter == Character then
        return nil
    end

    p21.speedPendingCharacter = Character
    task.spawn(function() -- line: 214
        -- upvalues: p21 (copy), Character (copy), default (copy), Players (copy), Workspace (copy)
        local v10 = Character:WaitForChild("Humanoid", 5)

        if p21.speedPendingCharacter == Character then
            p21.speedPendingCharacter = nil
        end

        if not (if v10 == nil then v10 else v10:IsA("Humanoid")) then
            if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                default.Warn("[SprintController] Local character Humanoid was not available after 5 seconds.")
            end

            return nil
        end

        p21:applyRequestedSpeed(v10)
    end)
end

function self.applyRequestedSpeed(p23, p24) -- line: 233
    local v11 = p23.requestedSpeed * p23.moveSpeedMultiplier
    local maxSpeed = p23.maxSpeed

    p24.WalkSpeed = if maxSpeed ~= 0 and maxSpeed == maxSpeed and maxSpeed then math.min(p23.maxSpeed, v11) else v11
end

function self.isSprinting(p25) -- line: 238
    return p25.sprinting
end

function self.startSprinting(p26) -- line: 241
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), SprintConstants (copy)
    local FreecamEnabled = Workspace:GetAttribute("FreecamEnabled")

    if FreecamEnabled ~= 0 and FreecamEnabled == FreecamEnabled and FreecamEnabled ~= "" and FreecamEnabled or p26.blockSprint then
        return nil
    end

    p26.sprinting = true
    p26.attemptingSprint = true
    Players.LocalPlayer:SetAttribute("Sprinting", true)
    p26:setSpeed(SprintConstants.RUN_SPEED)
    p26:tweenCameraFOV(KnitClient.Controllers.FovController:getFOV() * SprintConstants.RUN_FOV_MULT, 0.1)
    p26.sprintMaid:GiveTask(function() -- line: 255
        -- upvalues: p26 (copy), KnitClient (copy), SprintConstants (copy)
        p26:setSpeed(SprintConstants.WALK_SPEED)

        local v12 = p26:tweenCameraFOV(KnitClient.Controllers.FovController:getFOV(), 0.1)

        if p26.immediateStop then
            v12:DoCleaning()
        end
    end)
end

function self.stopSprinting(p27, p28, p29) -- line: 263
    -- upvalues: Players (copy)
    local v13 = p29 ~= nil and p29

    Players.LocalPlayer:SetAttribute("Sprinting", false)

    if not p27.sprinting then
        return nil
    end

    if v13 then
        p27.immediateStop = true
    end

    p27.sprintMaid:DoCleaning()
    p27.immediateStop = false
    p27.sprinting = false

    if p28 then
        p27.attemptingSprint = false
    end
end

function self.tweenCameraFOV(_, p31, p32) -- line: 281
    -- upvalues: Maid (copy), TweenService (copy), Workspace (copy)
    local v14 = Maid.new()
    local v15 = TweenService:Create(Workspace.CurrentCamera, TweenInfo.new(p32, Enum.EasingStyle.Linear), {
        FieldOfView = p31
    })

    v15:Play()
    v14:GiveTask(function() -- line: 287
        -- upvalues: v15 (copy)
        v15:Cancel()
        v15:Destroy()
    end)

    return v14
end

KnitClient.CreateController(self.new())

return nil
