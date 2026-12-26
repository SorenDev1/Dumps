-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function WithHumanoid(p1, p2) -- line: 17
    -- upvalues: RuntimeLib (copy), default (copy), Players (copy), Workspace (copy)
    RuntimeLib.Promise.try(function() -- line: 18
        -- upvalues: p1 (copy)
        return p1:WaitForChild("Humanoid", 5)
    end):andThen(function(p3) -- line: 21
        -- upvalues: p1 (copy), p2 (copy), default (copy), Players (copy), Workspace (copy)
        if not (p3 and p3:IsA("Humanoid")) then
            if Players.LocalPlayer.Character == p1 and p1:IsDescendantOf(Workspace) then
                default.Warn("[MobileShiftLockController] Timed out waiting for " .. p1:GetFullName() .. ".Humanoid")
            end

            return nil
        end

        p2(p3)
    end)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "MobileShiftLockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p4, ...) -- line: 47
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p4, ...)
    p4.Name = "MobileShiftLockController"
    p4.maid = Maid.new()
    p4.enabled = false
    p4.blocked = false
end

function self.KnitStart(p5) -- line: 54
    -- upvalues: DeviceUtil (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p5)

    if not DeviceUtil.isMobileControls() then
        return nil
    end

    ClientStore.changed:connect(function(p6, p7) -- line: 59
        -- upvalues: p5 (copy)
        if p6.Settings.mobileShiftLock ~= p7.Settings.mobileShiftLock then
            if p6.Settings.mobileShiftLock then
                p5:enable(false)
            else
                p5:disable(false)
            end
        end
    end)
end

function self.enable(p8, p9) -- line: 69
    -- upvalues: default (copy), DeviceUtil (copy), Maid (copy), src (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientStore (copy), default2 (copy), images (copy), WithHumanoid (copy)
    local v3 = p9 == nil or p9

    if p8.blocked or p8.enabled or not DeviceUtil.isMobileControls() then
        return nil
    end

    p8:disable(false)

    local v4 = Maid.new()

    p8.maid = v4
    p8.enabled = true
    v4:GiveTask(function() -- line: 83
        -- upvalues: p8 (copy)
        p8.enabled = false
    end)
    v4:GiveTask(function() -- line: 86
        -- upvalues: p8 (copy)
        p8.savedFrame = nil
    end)

    local v5 = Maid.new()

    v4:GiveTask(v5)

    local function v6(p10) -- line: 91
        -- upvalues: p8 (copy), v4 (copy), v5 (copy), Players (copy), WithHumanoid (copy)
        v5:DoCleaning()
        WithHumanoid(p10, function(p11) -- line: 93
            -- upvalues: p8 (copy), v4 (copy), v5 (copy), Players (copy)
            if not p8.enabled or p8.maid ~= v4 or p11.Parent ~= Players.LocalPlayer.Character then
                return nil
            end

            local AutoRotate = p11.AutoRotate

            v5:GiveTask(function() -- line: 98
                -- upvalues: p11 (copy), AutoRotate (copy)
                p11.AutoRotate = AutoRotate
            end)
            p11.AutoRotate = false
        end)
    end

    v4:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(v6))

    local Character = Players.LocalPlayer.Character

    if Character then
        v5:DoCleaning()
        WithHumanoid(Character, function(p12) -- line: 93
            -- upvalues: p8 (copy), v4 (copy), v5 (copy), Players (copy)
            if not p8.enabled or p8.maid ~= v4 or p12.Parent ~= Players.LocalPlayer.Character then
                return nil
            end

            local AutoRotate = p12.AutoRotate

            v5:GiveTask(function() -- line: 98
                -- upvalues: p12 (copy), AutoRotate (copy)
                p12.AutoRotate = AutoRotate
            end)
            p12.AutoRotate = false
        end)
    end

    v4:GiveTask(function() -- line: 109
        -- upvalues: RunService (copy)
        RunService:UnbindFromRenderStep("MSL_PreCamera")
        RunService:UnbindFromRenderStep("MSL_PostCamera")
    end)
    RunService:BindToRenderStep("MSL_PreCamera", Enum.RenderPriority.Camera.Value - 1, function() -- line: 113
        -- upvalues: p8 (copy), Workspace (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        if p8.savedFrame then
            CurrentCamera.CFrame = p8.savedFrame
        end
    end)

    local v8 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not p8.enabled or p8.maid ~= v4 then
        return nil
    end

    if v8 then
        local v9 = src.mount(src.createFragment({
            MouseIcon = src.createElement("ScreenGui", {
                ResetOnSpawn = false
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    Image = images.ui.mobile_controls.mobile_shift_lock_reticle,
                    Size = UDim2.fromOffset(6, 6),
                    Position = UDim2.new(0.5, 0, 0.5, -game:GetService("GuiService"):GetGuiInset().Y / 2)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        }), v8)

        v4:GiveTask(function() -- line: 145
            -- upvalues: v9 (copy), src (copy)
            src.unmount(v9)
        end)
    else
        default.Warn("[MobileShiftLockController] Timed out waiting for LocalPlayer.PlayerGui; skipping reticle UI")
    end

    local MouseBehavior, MouseIconEnabled = UserInputService.MouseBehavior, UserInputService.MouseIconEnabled

    v4:GiveTask(function() -- line: 151
        -- upvalues: MouseBehavior (copy), MouseIconEnabled (copy), UserInputService (copy)
        UserInputService.MouseBehavior = MouseBehavior
        UserInputService.MouseIconEnabled = MouseIconEnabled
    end)
    RunService:BindToRenderStep("MSL_PostCamera", Enum.RenderPriority.Camera.Value + 1, function() -- line: 155
        -- upvalues: p8 (copy), Players (copy), UserInputService (copy), Workspace (copy)
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false

        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        p8.savedFrame = CurrentCamera.CFrame

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildOfClass("Humanoid")
        end

        local v11 = if Character == nil then Character else Character.RootPart

        if not (Character and v11) then
            return nil
        end

        local _CFrame = CurrentCamera.CFrame

        if not Character.PlatformStand and Character:GetState() ~= Enum.HumanoidStateType.Physics then
            local _, v12 = _CFrame:ToOrientation()
            local AssemblyLinearVelocity = v11.AssemblyLinearVelocity

            v11.CFrame = CFrame.new(v11.Position) * CFrame.Angles(0, v12, 0)
            v11.AssemblyLinearVelocity = AssemblyLinearVelocity
        end

        local v14 = math.clamp((_CFrame.Position - CurrentCamera.Focus.Position).Magnitude - 1, 0, 2)

        CurrentCamera.CFrame = _CFrame * CFrame.new(v14, 0, 0)
    end)

    if v3 then
        default2.Client:WaitFor("ToggleMobileShiftLock"):andThen(function(p13) -- line: 195
            p13:SendToServer({
                enabled = true
            })
        end)
        ClientStore:dispatch({
            type = "SettingsUpdateSome",
            settings = {
                mobileShiftLock = true
            }
        })
    end
end

function self.disable(p14, p15) -- line: 209
    -- upvalues: ClientStore (copy), default2 (copy)
    local v15 = p15 == nil or p15

    p14.maid:DoCleaning()

    if v15 then
        default2.Client:WaitFor("ToggleMobileShiftLock"):andThen(function(p16) -- line: 216
            p16:SendToServer({
                enabled = false
            })
        end)
        ClientStore:dispatch({
            type = "SettingsUpdateSome",
            settings = {
                mobileShiftLock = false
            }
        })
    end
end

function self.isEnabled(p17) -- line: 230
    return p17.enabled
end

function self.blockShiftLock(p18, p19) -- line: 233
    -- upvalues: ClientStore (copy)
    p18.blocked = p19

    if p19 then
        p18:disable(false)
    elseif ClientStore:getState().Settings.mobileShiftLock then
        p18:enable(false)
    end
end

KnitClient.CreateController(self.new())

return nil
