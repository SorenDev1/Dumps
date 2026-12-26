-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, AudioManager = out.DeviceUtil, out.GameCoreClientSyncEvents, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local InteractionCategory = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller").InteractionCategory
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "TeamUpgradeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamUpgradeController"
    p1.currentUpgrades = {}
    p1.requestPurchaseTeamUpgradeRemote = default.Client:Get("RequestPurchaseTeamUpgrade")
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), InteractionCategory (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { GameSound.TEAM_UPGRADE_PURCHASE }
    })
    default.Client:OnEvent("BulkUpdateTeamUpgrades", function(p3) -- line: 44
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.currentUpgrades = p3
        ClientStore:dispatch({
            type = "SetMyTeamUpgrades",
            myTeamUpgrades = p3
        })
    end)
    default.Client:OnEvent("TeamUpgradePurchased", function(p4, p5) -- line: 51
        -- upvalues: p2 (copy), KnitClient2 (copy), Players (copy), ClientStore (copy)
        local v3 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.id
        end

        if p4 == v3 then
            p2.currentUpgrades = p5
            ClientStore:dispatch({
                type = "SetMyTeamUpgrades",
                myTeamUpgrades = p5
            })
        end

        ClientStore:dispatch({
            type = "BedwarsSetTeamUpgrades",
            teamId = p4,
            teamUpgrades = p5
        })
    end)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Upgrade Shop",
        interactionObjectText = "Open",
        interactionTag = "TeamUpgradeShopkeeper",
        instantActivation = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        category = InteractionCategory.OTHER,
        onInteracted = function(p6, p7, _, _) -- onInteracted | line: 80
            -- upvalues: Flamework (copy), KnitClient2 (copy), ClientSyncEvents (copy), BedwarsAppIds (copy), default (copy)
            ClientSyncEvents.TeamUpgradeOpened:fire()

            local GeneratorTeam = p7:GetAttribute("GeneratorTeam")
            local v4 = KnitClient2.Controllers.TeamController:getPlayerTeam(p6)

            if v4 ~= nil then
                v4 = v4.id
            end

            local v5, v6

            if v4 == "" then
                v6 = false
            elseif v4 and v4 == GeneratorTeam then
                v5 = KnitClient2.Controllers.ChestItemDisplayController:getTeamCrate()

                if v5 ~= nil then
                    v5 = v5:FindFirstChild("ChestFolderValue")
                end

                if v5 then
                    local Value = v5.Value

                    if Value then
                        default.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(Value)
                    end
                end

                v6 = true
            else
                v6 = false
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.TEAM_UPGRADE, {
                TeamId = GeneratorTeam,
                IsHomeBase = v6
            })
        end
    })
    GameCoreClientSyncEvents.AppClose:connect(function(p10) -- line: 115
        -- upvalues: BedwarsAppIds (copy), default (copy)
        if p10.appId ~= BedwarsAppIds.TEAM_UPGRADE then
            return nil
        end

        default.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(nil)
    end)
end

function self.requestPurchaseTeamUpgrade(p11, p12) -- line: 122
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v7 = p11.requestPurchaseTeamUpgradeRemote:CallServer(p12)

    if v7 then
        AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS)
    end

    if v7 == nil then
        v7 = false
    end

    return v7
end

function self.getCurrentTeamUpgrades(p13) -- line: 133
    return p13.currentUpgrades
end

KnitClient.CreateController(self.new())

return nil
