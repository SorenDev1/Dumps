-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local LifeForceUi = RuntimeLib.import(script, script.Parent, "life-force-ui").LifeForceUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LifeForceUiController"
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
    p1.Name = "LifeForceUiController"
    p1.lifeForceUiKey = "LifeForceUI"
    p1.lifeForceUiMaid = Maid.new()
    p1.lifeForceUiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchPlayerCharacter (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKit (copy), isUsingKit (copy)
    KnitController.KnitStart(p2)
    WatchPlayerCharacter(Players.LocalPlayer, function() -- line: 37
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if isUsingKit(Players.LocalPlayer, BedwarsKit.NAZAR) then
            p2:mountLifeForceUi()
        else
            p2.lifeForceUiMaid:DoCleaning()
        end
    end)
    ClientSyncEvents.KitUnequip:connect(function() -- line: 44
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if not isUsingKit(Players.LocalPlayer, BedwarsKit.NAZAR) then
            p2.lifeForceUiMaid:DoCleaning()
        end
    end)
end

function self.mountLifeForceUi(p3) -- line: 50
    -- upvalues: Flamework (copy), src (copy), LifeForceUi (copy)
    p3.lifeForceUiMaid:DoCleaning()
    p3.lifeForceUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        [p3.lifeForceUiKey] = src.createElement(LifeForceUi)
    })))
end

KnitClient.CreateController(self.new())

return nil
