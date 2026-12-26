-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local LobbyPerformanceFinalizedPopup = RuntimeLib.import(script, script.Parent, "ui", "lobby-performance-finalized-popup").LobbyPerformanceFinalizedPopup
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "LobbyPerformancePopupController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyPerformancePopupController"
    p1.getMatchPerformancePopup = default2.Client:Get("SendMatchPerformancePopup")
    p1.processedMatches = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: inspect (copy), default (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    p2.getMatchPerformancePopup:Connect(function(p3) -- line: 35
        -- upvalues: p2 (copy), inspect (copy), default (copy)
        default.Info("Queued popups {data}", inspect(p3))
        p2:queuePopups(p3)
    end)
end

function self.queuePopups(p4, p5) -- line: 40
    -- upvalues: Flamework (copy), BedwarsImageId (copy)
    for v3, v4 in p5 do
        local _ = v3 - 1
        local processedMatches = p4.processedMatches

        table.insert(processedMatches, v4)

        local _ = #processedMatches
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
        message = "Click to view <b>" .. tostring(#p5) .. "</b> processed matches.",
        image = BedwarsImageId.BED_RED_RENDER,
        onClick = function() -- onClick | line: 54
            -- upvalues: p4 (copy)
            p4:showPopup()
        end
    })
end

function self.showPopup(p6) -- line: 59
    -- upvalues: default (copy), src (copy), Players (copy), LobbyPerformanceFinalizedPopup (copy)
    if p6.menuTree then
        src.unmount(p6.menuTree)
    end

    local v7 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v7 then
        default.Warn("[LobbyPerformancePopupController] Timed out waiting for LocalPlayer.PlayerGui")

        return nil
    end

    p6.menuTree = src.mount(src.createElement(LobbyPerformanceFinalizedPopup, {
        data = p6.processedMatches
    }), v7, "MatchPerformancePopup")
    p6.processedMatches = {}
end

function self.hidePopup(p7) -- line: 73
    -- upvalues: src (copy)
    if p7.menuTree then
        src.unmount(p7.menuTree)
    end
end

KnitClient.CreateController(self.new())

return nil
