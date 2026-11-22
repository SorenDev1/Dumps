-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "JumpPadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JumpPadController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: AudioManager (copy), KnitClient2 (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:preloadForItemType(ItemType.JUMP_PAD, {
        sounds = { GameSound.LAUNCH_PAD_ACTIVATE }
    })
    ClientSyncEvents.LaunchPadUsed:connect(function(p3) -- line: 34
        -- upvalues: AudioManager (copy), ItemType (copy), GameSound (copy)
        if p3.launchpad.Name == ItemType.JUMP_PAD then
            AudioManager:playAudio(GameSound.LAUNCH_PAD_ACTIVATE, {
                position = p3.launchpad.Position
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
