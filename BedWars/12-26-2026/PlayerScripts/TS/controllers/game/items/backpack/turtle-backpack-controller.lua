-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "TurtleBackpackController"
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
    p1.Name = "TurtleBackpackController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.BackpackEquipEvent:connect(function(p3) -- line: 30
        -- upvalues: AudioManager (copy), Players (copy), ItemType (copy), GameSound (copy)
        if p3.player == Players.LocalPlayer and p3.item == ItemType.TURTLE_BACKPACK then
            AudioManager:playAudio(GameSound.EQUIP_TURTLE_SHELL)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
