-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local TierUpgradeNotificationPopup = RuntimeLib.import(script, script.Parent, "ui", "tier-upgrade-notification-popup").TierUpgradeNotificationPopup
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "TierUpgradeNotificationController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TierUpgradeNotificationController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), AudioManager (copy), Players (copy), KnitController (copy), default (copy), GameSound (copy), PlaceUtil (copy), TierUpgradeNotificationPopup (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("TierUpgradeNotification"):Connect(function(p3, p4) -- line: 32
        -- upvalues: Flamework (copy), AudioManager (copy), Players (copy), GameSound (copy), PlaceUtil (copy), TierUpgradeNotificationPopup (copy)
        if PlaceUtil.isLobbyServer() then
            return nil
        end

        AudioManager:playAudio(GameSound.CATALOG_DISCOVERY)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TierUpgradeNotificationPopup")
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("ItemCatalogPopup")

        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

        if PlayerGui ~= nil then
            PlayerGui = PlayerGui:FindFirstChild("NotificationApp")
        end

        if PlayerGui then
            PlayerGui.Enabled = false
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "TierUpgradeNotificationPopup",
            app = TierUpgradeNotificationPopup
        }, {
            itemType = p3,
            closeMenu = function() -- closeMenu | line: 54
                -- upvalues: PlayerGui (ref), Flamework (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TierUpgradeNotificationPopup")

                if PlayerGui then
                    PlayerGui.Enabled = true
                end
            end,
            tierLevel = p4
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
