-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "DroppedThisKingEmoteController"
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
    p1.Name = "DroppedThisKingEmoteController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitClient (copy), Linear (copy), ReplicatedStorage (copy), default (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local DROPPED_THIS_CROWN = EmoteType.DROPPED_THIS_CROWN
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
        -- upvalues: Linear (copy), ReplicatedStorage (copy), default (copy), AnimationType (copy), GameSound (copy), WeldUtil (copy)
        local clone

        p8:GiveTask((p4:watchEmoteAnimation(p5, p6, AnimationType.DROPPED_THIS_KING_LONG, function(p9) -- line: 55
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (ref), Linear (copy), ReplicatedStorage (copy), default (copy), GameSound (copy), WeldUtil (copy)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("FoundItem"):Connect(function() -- line: 60
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (ref), ReplicatedStorage (copy), GameSound (copy), WeldUtil (copy)
                clone = ReplicatedStorage.Assets.Misc.GoldCrown:Clone()
                clone.Parent = p6
                p4:setupInstance(clone)
                p8:GiveTask(function() -- line: 64
                    -- upvalues: clone (ref)
                    local clone2 = clone

                    if clone2 ~= nil then
                        clone2:Destroy()
                    end
                end)
                WeldUtil:weldCharacterAccessories(p6)

                local v6 = p4:playAudio(GameSound.RARE_FIND, p5, {
                    rollOffMaxDistance = 55,
                    volumeMultiplier = 1.1,
                    position = p6:GetPivot().Position
                })

                p8:GiveTask(function() -- line: 77
                    -- upvalues: v6 (copy)
                    v6:Destroy()
                end)
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("Reveal"):Connect(function() -- line: 87
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("PullBack"):Connect(function() -- line: 94
                -- upvalues: clone (ref), Linear (copy), default (copy)
                if not clone then
                    return nil
                end

                default(0.2, Linear, function(p10) -- line: 98
                    -- upvalues: clone (ref)
                    local clone2 = clone

                    if clone2 ~= nil then
                        for v9, descendant in (clone2:GetDescendants()) do
                            local _ = v9 - 1

                            if descendant:IsA("BasePart") then
                                descendant.Transparency = p10 * 1
                            end
                        end
                    end
                end)
            end))
        end)))
    end

    function self.onDisable(_, _, _, _) -- line: 118
    end

    EmoteHandlerController:registerHandler(DROPPED_THIS_CROWN, self)
end

KnitClient.CreateController(self.new())

return nil
