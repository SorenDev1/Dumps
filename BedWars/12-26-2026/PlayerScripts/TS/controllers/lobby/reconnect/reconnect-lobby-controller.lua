-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ReconnectingMenu = RuntimeLib.import(script, script.Parent, "reconnect-lobby-menu").ReconnectingMenu
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "ReconnectLobbyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ReconnectLobbyController"
    p1.requestPending = false
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("NotifyReconnectToMatch", function(p3) -- line: 31
        -- upvalues: p2 (copy), KnitClient (copy)
        p2:openReconnectNotificationMenu(p3.queueType, p3.endTime)
        KnitClient.Controllers.QueueController:leaveQueue()
    end)
end

function self.openReconnectNotificationMenu(p4, p5, p6) -- line: 36
    -- upvalues: default (copy), src (copy), Players (copy), ReconnectingMenu (copy)
    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[ReconnectLobbyController] Timed out waiting for LocalPlayer.PlayerGui")

        return nil
    end

    if p4.menuTree then
        src.unmount(p4.menuTree)
    end

    p4.menuTree = src.mount(src.createElement(ReconnectingMenu, {
        QueueType = p5,
        ResponseEndTime = p6
    }), v3, "ReconnectMenu")
end

function self.cancelReconnectToMatch(p7) -- line: 50
    return p7:respondToReconnect(false)
end

function self.confirmReconnectToMatch(p8) -- line: 53
    p8:respondToReconnect(true)
end

self.respondToReconnect = RuntimeLib.async(function(p9, p10) -- line: 56
    -- upvalues: RuntimeLib (copy), default (copy), src (copy), default2 (copy)
    if p9.requestPending then
        return false
    end

    p9.requestPending = true

    local menuTree = p9.menuTree
    local v5, v6 = RuntimeLib.try(function() -- line: 62
        -- upvalues: p9 (copy), p10 (copy), menuTree (copy), RuntimeLib (copy), src (copy), default2 (copy)
        local v7 = if p10 then "ConfirmReconnectToMatch" else "CancelReconnectToMatch"
        local v8 = RuntimeLib.await(default2.Client:Get(v7):CallServerAsync())

        if v8 and menuTree and p9.menuTree == menuTree then
            src.unmount(menuTree)
            p9.menuTree = nil
        end

        if v8 == nil then
            v8 = false
        end

        return RuntimeLib.TRY_RETURN, { v8 }
    end, function(p11) -- line: 74
        -- upvalues: RuntimeLib (copy), default (copy)
        default.Warn("[ReconnectLobbyController] Reconnect response failed: {error}", p11)

        return RuntimeLib.TRY_RETURN, { false }
    end, function() -- line: 77
        -- upvalues: p9 (copy)
        p9.requestPending = false
    end)

    if v5 then
        return unpack(v6)
    end
end)
KnitClient.CreateController(self.new())

return nil
