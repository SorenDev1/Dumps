-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local HalloweenAbilityInitialSelectionApp = RuntimeLib.import(script, script.Parent.Parent, "ui", "halloween-ability-initial-selection-app").HalloweenAbilityInitialSelectionApp
local HalloweenAbilityViewApp = RuntimeLib.import(script, script.Parent.Parent, "ui", "halloween-ability-view-app").HalloweenAbilityViewApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "HalloweenAbilityAllKitsTreeController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HalloweenAbilityAllKitsTreeController"
    p1.speedMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), default (copy), HalloweenAbilityInitialSelectionApp (copy), HalloweenAbilityViewApp (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("Halloween2025Remotes"):Get("SpeedRegistered"):Connect(function(p3) -- line: 35
        -- upvalues: p2 (copy), KnitClient (copy)
        p2.speedMaid:DoCleaning()
        p2.speedMaid:GiveTask(function() -- line: 37
            -- upvalues: p3 (copy), KnitClient (copy)
            KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = p3.speedMultiplier
            })
        end)
    end)
    default.Client:GetNamespace("Halloween2024Remotes"):Get("GiveSkillUpgrade"):Connect(function(_) -- line: 43
    end)
    default.Client:GetNamespace("Halloween2024Remotes"):Get("ShowInitialKitSelection"):Connect(function(_) -- line: 44
        -- upvalues: Flamework (copy), HalloweenAbilityInitialSelectionApp (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "HalloweenAbilityInitialSelectionApp",
            app = HalloweenAbilityInitialSelectionApp
        }, {})
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 51
        -- upvalues: Flamework (copy), UILayers (copy), Players (copy), AbilityId (copy), HalloweenAbilityViewApp (copy)
        if p6:isCancelled() or p6.ability ~= AbilityId.HALLOWEEN_VIEW_ABILITIES or p6.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "HalloweenAbilityViewApp",
            app = HalloweenAbilityViewApp,
            layer = UILayers.MAIN
        }, {
            AppId = "HalloweenAbilityViewApp"
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
