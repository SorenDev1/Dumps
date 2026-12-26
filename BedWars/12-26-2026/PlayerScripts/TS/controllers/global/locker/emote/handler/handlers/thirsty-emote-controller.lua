-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ThirstyEmoteController"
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
    p1.Name = "ThirstyEmoteController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local THIRSTY = EmoteType.THIRSTY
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

    function self.onEnable(p4, p5, p6, _, p8) -- line: 50
        -- upvalues: ReplicatedStorage (copy), AnimationType (copy), GameSound (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.Flask:Clone()

        clone.Parent = p6
        p4:setupInstance(clone)
        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.THIRSTY_EMOTE, function(p9) -- line: 55
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), GameSound (copy)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("unscrew"):Connect(function() -- line: 59
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), GameSound (copy)
                p4:playAudio(GameSound.FLASK_UNSCREW, p5, {
                    rollOffMaxDistance = 50,
                    position = p6:GetPivot().Position
                })
            end))
        end))
        p8:GiveTask(function() -- line: 68
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 72
    end

    EmoteHandlerController:registerHandler(THIRSTY, self)
end

KnitClient.CreateController(self.new())

return nil
