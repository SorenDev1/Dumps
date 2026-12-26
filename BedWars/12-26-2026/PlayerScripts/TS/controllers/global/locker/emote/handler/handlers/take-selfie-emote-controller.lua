-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "TakeSelfieEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TakeSelfieEmoteController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local TAKE_SELFIE = EmoteType.TAKE_SELFIE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 38
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 44
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 48
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 51
        -- upvalues: ReplicatedStorage (copy), AnimationType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.SelfiePhone:Clone()

        clone.Parent = p6
        p4:setupInstance(clone)
        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.TAKE_SELFIE, function(p9) -- line: 58
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("take_photo"):Connect(function() -- line: 62
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
                EffectUtil:playEffects({
                    clone.Handle.Flash.Flash
                }, nil, {
                    destroyAfterSec = 1
                })
                p4:playAudio(GameSound.CAMERA_FLASH, p5, {
                    rollOffMaxDistance = 55,
                    position = p6:GetPivot().Position
                })
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("remove_phone"):Connect(function() -- line: 77
                -- upvalues: clone (copy)
                if clone then
                    clone:Destroy()
                end
            end))
        end))
        p8:GiveTask(function() -- line: 85
            -- upvalues: clone (copy)
            if clone then
                clone:Destroy()
            end
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 91
    end

    EmoteHandlerController:registerHandler(TAKE_SELFIE, self)
end

KnitClient.CreateController(self.new())

return nil
