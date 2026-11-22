-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "GrimoireController"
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
    p1.Name = "GrimoireController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 31
        -- upvalues: AudioCategory (copy), AudioManager (copy), ItemType (copy), GameSound (copy)
        if p3.itemType ~= ItemType.GRIMOIRE then
            return nil
        end

        local GRIMOIRE_CAST_COMPLETE = GameSound.GRIMOIRE_CAST_COMPLETE
        local PrimaryPart = p3.entity:getInstance().PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local t4 = {
            position = PrimaryPart
        }

        t4.category = AudioCategory.EFFECTS
        AudioManager:playAudio(GRIMOIRE_CAST_COMPLETE, t4)
    end)
end

KnitClient.CreateController(self.new())

return nil
