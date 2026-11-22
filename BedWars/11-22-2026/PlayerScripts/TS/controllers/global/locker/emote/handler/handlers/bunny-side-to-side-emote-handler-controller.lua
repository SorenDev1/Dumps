-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacterAnimation = out.AudioManager, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BunnySideToSideEmoteHandlerController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BunnySideToSideEmoteHandlerController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local BUNNY_SIDE_TO_SIDE = EmoteType.BUNNY_SIDE_TO_SIDE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 40
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 46
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 50
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 53
        -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), WatchCharacterAnimation (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        p8:GiveTask((WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.BUNNY_SIDE_TO_SIDE) }, function(p9, p10) -- line: 54
            -- upvalues: p5 (copy), p6 (copy), p8 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
            if p9.UserId ~= p5 then
                return nil
            end

            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("bounce"):Connect(function() -- line: 61
                -- upvalues: p6 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
                if not p6.PrimaryPart then
                    return nil
                end

                AudioManager:playAudio(GameSound.POGO_BOUNCE, {
                    volumeMultiplier = 0.3,
                    position = p6.PrimaryPart.Position,
                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                })
            end))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 76
    end

    EmoteHandlerController:registerHandler(BUNNY_SIDE_TO_SIDE, self)
end

KnitClient.CreateController(self.new())

return nil
