-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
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
    __tostring = function() -- __tostring | line: 17
        return "CameraEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CameraEmoteController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CAMERA = EmoteType.CAMERA
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 39
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 45
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 49
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 52
        -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), AnimationType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.Camera:Clone()

        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 56
            -- upvalues: GameQueryUtil (copy)
            if p9:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p9, true)
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v7, true)
            end
        end

        WeldUtil:weldCharacterAccessories(p6)

        local v8 = p4:watchEmoteAnimation(p5, p6, AnimationType.CAUGHT_IN_4K, function(p10) -- line: 66
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("Flash"):Connect(function() -- line: 70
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
        end)

        p8:GiveTask(function() -- line: 83
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        p8:GiveTask(v8)
    end

    function self.onDisable(_, _, _, _) -- line: 88
    end

    EmoteHandlerController:registerHandler(CAMERA, self)
end

KnitClient.CreateController(self.new())

return nil
