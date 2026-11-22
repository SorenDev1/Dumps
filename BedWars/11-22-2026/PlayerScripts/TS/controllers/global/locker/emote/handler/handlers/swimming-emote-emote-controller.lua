-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SwimmingEmoteEmoteController"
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
    p1.Name = "SwimmingEmoteEmoteController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), KnitClient (copy), KnitController (copy), BLOCK_SIZE (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local SWIMMING_EMOTE = EmoteType.SWIMMING_EMOTE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 37
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 43
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 47
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 50
        -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), BLOCK_SIZE (copy), GameSound (copy)
        local v5 = true
        local v6 = task.spawn(function() -- line: 52
            -- upvalues: p6 (copy), v5 (ref), BedWarsAudioBuses (copy), AudioManager (copy), BLOCK_SIZE (copy), GameSound (copy)
            while true do
                local v7 = v5 and task.wait(math.random() * 1 + 0.15)
                local PrimaryPart, v8

                if v7 == 0 then
                    v8 = true
                elseif v7 == v7 and v7 then
                    PrimaryPart = p6.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end

                    v8 = false
                else
                    v8 = true
                end

                if v8 then
                    break
                end

                if PrimaryPart then
                    AudioManager:playAudio(GameSound.WAND_BUBBLE_POP, {
                        volumeMultiplier = 0.05,
                        position = PrimaryPart,
                        rollOffMinDistance = BLOCK_SIZE * 2,
                        rollOffMaxDistance = BLOCK_SIZE * 10,
                        playbackSpeedMultiplier = 1 + math.random(),
                        bus = BedWarsAudioBuses.EMOTE_MUSIC
                    })
                end
            end
        end)

        p8:GiveTask(function() -- line: 76
            -- upvalues: v5 (ref), v6 (copy)
            v5 = false
            task.cancel(v6)
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 81
    end

    EmoteHandlerController:registerHandler(SWIMMING_EMOTE, self)
end

KnitClient.CreateController(self.new())

return nil
