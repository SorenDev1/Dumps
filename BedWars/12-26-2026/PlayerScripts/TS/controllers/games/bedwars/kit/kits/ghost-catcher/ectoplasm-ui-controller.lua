-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local EctoplasmUi = RuntimeLib.import(script, script.Parent, "ectoplasm-ui").EctoplasmUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "EctoplasmUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EctoplasmUiController"
    p1.ectoplasmUiKey = "EctoplasmUI"
    p1.ectoplasmUpdateSignal = signal.new()
    p1.ectoplasmUiMaid = Maid.new()
    p1.ectoplasmUiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: WatchPlayerCharacter (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKit (copy), isUsingKit (copy)
    KnitController.KnitStart(p2)
    WatchPlayerCharacter(Players.LocalPlayer, function() -- line: 39
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if isUsingKit(Players.LocalPlayer, BedwarsKit.GHOST_CATCHER) then
            p2:mountEctoplasmUi()
        else
            p2.ectoplasmUiMaid:DoCleaning()
        end
    end)
    ClientSyncEvents.KitUnequip:connect(function() -- line: 46
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if not isUsingKit(Players.LocalPlayer, BedwarsKit.GHOST_CATCHER) then
            p2.ectoplasmUiMaid:DoCleaning()
        end
    end)
end

function self.mountEctoplasmUi(p3) -- line: 52
    -- upvalues: Flamework (copy), src (copy), EctoplasmUi (copy)
    p3.ectoplasmUiMaid:DoCleaning()
    p3.ectoplasmUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        [p3.ectoplasmUiKey] = src.createElement(EctoplasmUi, {
            ectoplasmLocalUpdate = p3.ectoplasmUpdateSignal
        })
    })))
end

function self.updateEctoplasmConsuming(p4, p5) -- line: 60
    p4.ectoplasmUpdateSignal:Fire(p5)
end

KnitClient.CreateController(self.new())

return nil
