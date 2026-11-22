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
        return "IcyDelightEmoteController"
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
    p1.Name = "IcyDelightEmoteController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ICY_DELIGHT = EmoteType.ICY_DELIGHT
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
        local clone = ReplicatedStorage.Assets.Misc.IcyDelight:Clone()

        EffectUtil:scaleEffect({
            clone.Handle.SnowBlast
        }, 0.3)
        EffectUtil:scaleEffect({
            clone.Handle.SnowPoof
        }, 0.6)
        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 58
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
        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.ICY_DELIGHT, function(p10) -- line: 67
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("Lick"):Connect(function() -- line: 71
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
                EffectUtil:playEffects({
                    clone.Handle.SnowBlast
                }, nil, {})
                p4:playAudio(GameSound.ICY_DELIGHT_LICK, p5, {
                    rollOffMaxDistance = 50,
                    position = p6:GetPivot().Position
                })
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("PoofStart"):Connect(function() -- line: 84
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), clone (copy), GameSound (copy), EffectUtil (copy)
                EffectUtil:playEffects({
                    clone.Handle.SnowPoof
                }, nil, {
                    destroyAfterSec = 0.8
                })
                p4:playAudio(GameSound.SATELLITE_INTERACT, p5, {
                    rollOffMaxDistance = 50,
                    volumeMultiplier = 0.4,
                    playbackSpeedMultiplier = 2,
                    position = p6:GetPivot().Position
                })
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("PoofEnd"):Connect(function() -- line: 100
            end))
        end))
        p8:GiveTask(function() -- line: 104
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 108
    end

    EmoteHandlerController:registerHandler(ICY_DELIGHT, self)
end

KnitClient.CreateController(self.new())

return nil
