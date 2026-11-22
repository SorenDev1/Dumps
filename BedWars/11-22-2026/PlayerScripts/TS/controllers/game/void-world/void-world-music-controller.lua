-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WorldId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "world", "world-id").WorldId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "VoidWorldMusicController"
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
    p1.Name = "VoidWorldMusicController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), KnitClient (copy), Maid (copy), KnitController (copy), GameSound (copy), WorldId (copy)
    KnitController.KnitStart(p2)

    local v3 = Maid.new()

    KnitClient.Controllers.WorldController:watchLocalWorld(function(p3) -- line: 31
        -- upvalues: v3 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy), WorldId (copy)
        if (if p3 == nil then p3 else p3.Name) == WorldId.VOID_WORLD then
            local v4 = AudioManager:playAudio(GameSound.VOID_THEME_SONG, {
                fadeInTime = 2,
                bus = BedWarsAudioBuses.MATCH_MUSIC
            })

            v3:GiveTask(function() -- line: 41
                -- upvalues: v4 (copy)
                if v4 ~= nil then
                    v4:Stop()
                end
            end)
        else
            v3:DoCleaning()
        end
    end)
end

function self.playVoidWorldMusic(_) -- line: 52
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
    return AudioManager:playAudio(GameSound.VOID_THEME_SONG, {
        fadeInTime = 2,
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })
end

KnitClient.CreateController(self.new())

return nil
