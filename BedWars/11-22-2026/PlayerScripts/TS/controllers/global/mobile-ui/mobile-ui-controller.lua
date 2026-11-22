-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MobileUI = RuntimeLib.import(script, script.Parent, "ui", "mobile-ui").MobileUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "MobileUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MobileUiController"
    p1.uiMaid = Maid.new()
    p1.uiHiddenIds = {}
    p1.isMoveMountEnabledSignal = signal.new()
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: default (copy), DeviceUtil (copy), Players (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    if not DeviceUtil.isMobileControls() then
        return nil
    end

    p2:mountMobileUI()
    task.spawn(function() -- line: 39
        -- upvalues: p2 (copy), default (copy), Players (copy)
        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("[MobileUiController] Timed out waiting for LocalPlayer.PlayerGui")

            return nil
        end

        local v4 = v3:WaitForChild("TouchGui", 5)

        if not (v4 and v4:IsA("ScreenGui")) then
            default.Warn("[MobileUiController] Timed out waiting for LocalPlayer.PlayerGui.TouchGui")

            return nil
        end

        p2.touchGui = v4
    end)
end

function self.hideUi(p3, p4) -- line: 53
    table.insert(p3.uiHiddenIds, p4)
    p3:unmountMobileUI()
    p3:disableTouchGui()
end

function self.unhideUi(p5, p6) -- line: 60
    local uiHiddenIds = p5.uiHiddenIds
    local v5 = (table.find(uiHiddenIds, p6) or 0) - 1

    if v5 ~= -1 then
        table.remove(p5.uiHiddenIds, v5 + 1)
    end

    if #p5.uiHiddenIds == 0 then
        p5:mountMobileUI()
        p5:enableTouchGui()
    end
end

function self.toggleMountMovementControls(p7, p8) -- line: 72
    p7.isMoveMountEnabledSignal:Fire(p8)
end

function self.mountMobileUI(p9) -- line: 75
    -- upvalues: default (copy), src (copy), Players (copy), MobileUI (copy)
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("[MobileUiController] Timed out waiting for LocalPlayer.PlayerGui; skipping mobile UI")

        return nil
    end

    local v7 = src.mount(src.createElement(MobileUI, {
        isMoveMountEnabledSignal = p9.isMoveMountEnabledSignal
    }), v6)

    p9.uiMaid:GiveTask(function() -- line: 84
        -- upvalues: v7 (copy), src (copy)
        return src.unmount(v7)
    end)
end

function self.unmountMobileUI(p10) -- line: 88
    p10.uiMaid:DoCleaning()
end

function self.disableTouchGui(p11) -- line: 91
    if p11.touchGui then
        p11.touchGui.Enabled = false
    end
end

function self.enableTouchGui(p12) -- line: 96
    if p12.touchGui then
        p12.touchGui.Enabled = true
    end
end

KnitClient.CreateController(self.new())

return nil
