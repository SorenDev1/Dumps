-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, UILayers = out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MurdererCreditApp = RuntimeLib.import(script, script.Parent, "ui", "murderer-credit-app").MurdererCreditApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "MurdererCreditController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.MURDERER_GAME })
    p1.Name = "MurdererCreditController"
    p1.teleportStarted = false
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(_) -- line: 35
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), default (copy), MurdererCreditApp (copy)
    default.Client:Get("MatchEndEvent"):Connect(function() -- line: 36
        -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), MurdererCreditApp (copy)
        KnitClient.Controllers.MatchEndController:waitUntilDisplay(2)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "MurdererCredit",
            app = MurdererCreditApp,
            layer = UILayers.OVERLAY
        }, {
            AppId = "MurdererCredit"
        })
    end)
end

function self.teleportToMurderMystery2(p4) -- line: 47
    -- upvalues: AudioManager (copy), default (copy), GameSound (copy)
    if p4.teleportStarted then
        return nil
    end

    p4.teleportStarted = true
    AudioManager:playAudio(GameSound.QUEUE_MATCH_FOUND)
    default.Client:Get("RequestTeleportToPlace"):SendToServer({
        placeId = 142823291
    })
end

KnitClient.CreateController(self.new())

return nil
