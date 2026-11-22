-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CheersEmoteController"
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
    p1.Name = "CheersEmoteController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy), sounds (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CHEERS_BOTTLE = EmoteType.CHEERS_BOTTLE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 36
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 42
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 46
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 49
        -- upvalues: ReplicatedStorage (copy), WeldUtil (copy), sounds (copy)
        local clone = ReplicatedStorage.Assets.Misc.SparklingAppleJuice:Clone()

        clone.Parent = p6
        p4:setupInstance(clone)
        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(task.delay(1, function() -- line: 55
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), sounds (copy)
            p8:GiveTask(p4:playAudio(sounds.locker.emotes.cheers_emote_controller_41, p5, {
                position = p6:GetPivot().Position
            }))
        end))
        p8:GiveTask(function() -- line: 60
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 64
    end

    EmoteHandlerController:registerHandler(CHEERS_BOTTLE, self)
end

KnitClient.CreateController(self.new())

return nil
