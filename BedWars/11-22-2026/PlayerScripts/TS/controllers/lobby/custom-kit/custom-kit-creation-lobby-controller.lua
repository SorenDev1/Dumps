-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CustomKitCreationQueueHud = RuntimeLib.import(script, script.Parent, "custom-kit-creation-queue-hud").CustomKitCreationQueueHud
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CustomKitCreationLobbyController"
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
    p1.Name = "CustomKitCreationLobbyController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("CustomKitCreationShowQueuePopupOnClient"):Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy)
        p2:showQueuePopup(p3.message)
    end)
end

function self.showQueuePopup(p4, p5) -- line: 34
    -- upvalues: default (copy), src (copy), Players (copy), CustomKitCreationQueueHud (copy)
    if p4.customKitHudTree then
        src.unmount(p4.customKitHudTree)
    end

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[CustomKitCreationLobbyController] Timed out waiting for LocalPlayer.PlayerGui")

        return nil
    end

    p4.customKitHudTree = src.mount(src.createElement(CustomKitCreationQueueHud, {
        message = p5
    }), v3)
end

function self.clickQueue(_) -- line: 47
    -- upvalues: default2 (copy)
    default2.Client:Get("CustomKitCreationQueue"):SendToServer({})
end

KnitClient.CreateController(self.new())

return nil
