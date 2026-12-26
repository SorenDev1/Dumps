-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, Players = services.GuiService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "player-cameras-module")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ShiftLockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShiftLockController"
    p1.disablers = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: default (copy), GuiService (copy), Players (copy), ClientSyncEvents (copy), v1 (copy)
    local v4 = Players.LocalPlayer:WaitForChild("PlayerScripts", 10)

    if not v4 then
        default.Warn("[ShiftLockController] PlayerScripts was not available after 10 seconds.")

        return nil
    end

    if v4 ~= nil then
        v4 = v4:FindFirstChild("MouseLockController", true)
    end

    if v4 then
        local MouseLocked = v4:GetAttributeChangedSignal("MouseLocked")
        local v5 = v4

        MouseLocked:Connect(function() -- line: 48
            -- upvalues: v5 (copy), ClientSyncEvents (copy)
            local ShiftLockToggle = ClientSyncEvents.ShiftLockToggle
            local MouseLocked = v5:GetAttribute("MouseLocked")

            if MouseLocked == nil then
                MouseLocked = false
            end

            ShiftLockToggle:fire(MouseLocked)
        end)

        local v6 = v4:WaitForChild("BoundKeys", 5)

        if if v6 == nil then v6 else v6:IsA("StringValue") then
            p2.boundKeys = v6

            local UserGameSettings = UserSettings():GetService("UserGameSettings")

            UserGameSettings:GetPropertyChangedSignal("ControlMode"):Connect(function() -- line: 68
                -- upvalues: p2 (copy), UserGameSettings (copy), v1 (copy)
                if not p2:isShiftLockAllowed() then
                    return nil
                end

                local v7 = UserGameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
                local activeCameraController = v1.activeCameraController

                if v7 then
                    activeCameraController:SetIsMouseLocked(true)
                else
                    activeCameraController:SetIsMouseLocked(false)
                end
            end)
            ClientSyncEvents.AppClose:connect(function() -- line: 83
                -- upvalues: GuiService (copy)
                GuiService.SelectedObject = nil
            end)
            p2:bindGamepadShiftLock()
            p2:refreshBoundKeys()

            return
        end

        default.Warn("[ShiftLockController] BoundKeys was not available after 5 seconds.")
    end

    return nil
end

function self.bindGamepadShiftLock(p3) -- line: 91
    -- upvalues: Flamework (copy), v1 (copy)
    local activeCameraController, activeMouseLockController = v1.activeCameraController, v1.activeMouseLockController

    if not activeMouseLockController then
        return nil
    end

    local v8 = activeMouseLockController:GetIsMouseLocked()

    local function v9() -- line: 99
        -- upvalues: activeCameraController (copy), activeMouseLockController (copy), v8 (ref)
        v8 = not v8

        if not v8 then
            activeCameraController:SetIsMouseLocked(false)

            return
        end

        if activeMouseLockController:GetIsMouseLocked() then
            activeMouseLockController:OnMouseLockToggled()
        end

        activeCameraController:SetMouseLockOffset((Vector3.new()))
        activeCameraController:SetIsMouseLocked(true)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "GamepadToggleShiftLock",
        action = "ToggleShiftLock",
        boundFunction = function(_, p5, _) -- boundFunction | line: 115
            -- upvalues: p3 (copy), v9 (copy)
            if p5 == Enum.UserInputState.End and p3:isShiftLockAllowed() then
                v9()
            end
        end
    })
end

function self.refreshBoundKeys(p7) -- line: 124
    if not p7.boundKeys then
        return nil
    end

    local v11 = p7:isShiftLockAllowed()

    p7.boundKeys.Value = v11 and "LeftControl,RightControl" or ""
end

function self.registerShiftLockControlDisabler(p8, p9) -- line: 131
    -- upvalues: Maid (copy)
    p8.disablers[p9] = true
    p8:refreshBoundKeys()

    local v12 = Maid.new()

    v12:GiveTask(function() -- line: 137
        -- upvalues: p8 (copy), p9 (copy)
        return p8:unregisterShiftLockControlDisabler(p9)
    end)

    return v12
end

function self.unregisterShiftLockControlDisabler(p10, p11) -- line: 142
    p10.disablers[p11] = nil
    p10:refreshBoundKeys()
end

function self.isShiftLockAllowed(p12) -- line: 148
    local n1 = 0

    for _ in p12.disablers do
        n1 += 1
    end

    return n1 == 0
end

return {
    ShiftLockController = KnitClient.CreateController(self.new())
}
