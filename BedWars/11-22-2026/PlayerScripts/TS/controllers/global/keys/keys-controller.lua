-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MissingKeysModal = RuntimeLib.import(script, script.Parent, "ui", "missing-keys-modal").MissingKeysModal
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "KeysController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "KeysController"
    p1.keysRemotes = default.Client:GetNamespace("Keys")
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Flamework (copy), UILayers (copy), KnitController (copy), ClientStore (copy), MissingKeysModal (copy)
    KnitController.KnitStart(p2)
    p2.keysRemotes:Get("KeysDataUpdate"):Connect(function(p3) -- line: 31
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "SetKeysPartial",
            data = {
                keysData = p3
            }
        })
    end)
    p2.keysRemotes:Get("NotifyMissingQueueKeys"):Connect(function(p4) -- line: 39
        -- upvalues: Flamework (copy), UILayers (copy), MissingKeysModal (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "MissingKeyModal",
            app = MissingKeysModal,
            layer = UILayers.MAIN
        }, {
            MissingKeys = p4.missingKeys,
            QueueType = p4.queueType
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
