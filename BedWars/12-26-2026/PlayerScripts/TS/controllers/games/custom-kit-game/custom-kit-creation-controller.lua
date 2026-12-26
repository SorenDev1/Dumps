-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CustomKitCreation_MainGUI = RuntimeLib.import(script, script.Parent, "ui", "custom-kit-creation-main-gui").CustomKitCreation_MainGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CustomKitCreationController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.CUSTOM_KIT_CREATOR })
    p1.Name = "CustomKitCreationController"
    p1.maid = Maid.new()
    p1.loadedKits = false
    p1.customKits = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 40
    -- upvalues: KnitClient2 (copy), ClientSyncEvents (copy), MatchState (copy), default2 (copy)
    default2.Client:Get("CustomKitCreation_SendProfileDataToClient"):Connect(function(p4) -- line: 42
        -- upvalues: p3 (copy), KnitClient2 (copy), ClientSyncEvents (copy), MatchState (copy)
        p3.customKits = p4.customKits
        p3.loadedKits = true

        if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
            p3:mountGui()
        else
            ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 50
                -- upvalues: p3 (copy), MatchState (copy)
                if p5.matchState == MatchState.RUNNING then
                    p3:mountGui()
                end
            end)
        end
    end)
    default2.Client:Get("CustomKit_ClientGameInitialized"):SendToServer({})
end

function self.requestKitChanges(p6) -- line: 59
    -- upvalues: default2 (copy)
    if p6.loadedKits then
        return not not default2.Client:Get("CustomKitCreation_RequestKitChanges"):CallServer({
            customKits = p6.customKits
        })
    end

    return false
end

function self.mountGui(p7) -- line: 72
    -- upvalues: src2 (copy), default (copy), Players (copy), CustomKitCreation_MainGUI (copy)
    task.spawn(function() -- line: 73
        -- upvalues: p7 (copy), src2 (copy), default (copy), Players (copy), CustomKitCreation_MainGUI (copy)
        while not p7.loadedKits do
            task.wait(0.1)
        end

        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        local CustomKitCreationMainGUI = src2.mount(src2.createElement(CustomKitCreation_MainGUI, {
            CustomKits = p7.customKits,
            OnSave = function() -- OnSave | line: 85
                -- upvalues: p7 (copy)
                return p7:requestKitChanges()
            end
        }), v3, "CustomKitCreationMainGUI")

        p7.maid:GiveTask(function() -- line: 89
            -- upvalues: CustomKitCreationMainGUI (copy), src2 (copy)
            src2.unmount(CustomKitCreationMainGUI)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
