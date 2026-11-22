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
        return "RabbitHatTrickEmoteController"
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
    p1.Name = "RabbitHatTrickEmoteController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local RABBIT_HAT_TRICK = EmoteType.RABBIT_HAT_TRICK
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
        local clone = ReplicatedStorage.Assets.Misc.TopHatHead:Clone()

        clone.Parent = p6
        p4:setupInstance(clone)
        WeldUtil:weldCharacterAccessories(p6)

        local clone2
        local v5 = p4:playAudio(GameSound.RABBIT_HAT_EMOTE_DRUMROLL, p5, {
            rollOffMaxDistance = 55,
            looped = true,
            position = p6:GetPivot().Position
        })

        p8:GiveTask(function() -- line: 62
            -- upvalues: v5 (copy)
            if v5 then
                v5:Stop()
                v5:Destroy()
            end
        end)

        local clone3

        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.RABBIT_HAT_TRICK, function(p9) -- line: 70
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), clone2 (ref), v5 (copy), clone3 (ref), ReplicatedStorage (copy), GameSound (copy), WeldUtil (copy)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("grab_hat"):Connect(function() -- line: 74
                -- upvalues: p4 (copy), p6 (copy), clone (copy), clone3 (ref), ReplicatedStorage (copy), WeldUtil (copy)
                if clone then
                    clone:Destroy()
                end

                clone3 = ReplicatedStorage.Assets.Misc.TopHatHand:Clone()
                clone3.Parent = p6
                p4:setupInstance(clone3)
                WeldUtil:weldCharacterAccessories(p6)
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("grab_rabbit"):Connect(function() -- line: 89
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone2 (ref), v5 (copy), ReplicatedStorage (copy), GameSound (copy), WeldUtil (copy)
                clone2 = ReplicatedStorage.Assets.Misc.RabbitHandAccessory:Clone()
                clone2.Parent = p6
                p4:setupInstance(clone2)
                WeldUtil:weldCharacterAccessories(p6)
                p8:GiveTask(function() -- line: 95
                    -- upvalues: clone2 (ref)
                    if clone2 then
                        clone2:Destroy()
                    end
                end)

                if v5 then
                    v5:Stop()
                    v5:Destroy()
                end

                local v8 = p4:playAudio(GameSound.RABBIT_HAT_EMOTE_TADA, p5, {
                    rollOffMaxDistance = 55,
                    position = p6:GetPivot().Position
                })

                p8:GiveTask(function() -- line: 110
                    -- upvalues: v8 (copy)
                    if v8 then
                        v8:Stop()
                        v8:Destroy()
                    end
                end)
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("hide_rabbit"):Connect(function() -- line: 122
                -- upvalues: clone2 (ref)
                if clone2 then
                    clone2:Destroy()
                end
            end))
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("place_hat"):Connect(function() -- line: 132
                -- upvalues: clone (copy), clone3 (ref)
                if clone3 then
                    clone3:Destroy()
                end

                if clone then
                    clone:Destroy()
                end
            end))
        end))
        p8:GiveTask(function() -- line: 143
            -- upvalues: clone (copy), clone3 (ref)
            if clone then
                clone:Destroy()
            end

            if clone3 then
                clone3:Destroy()
            end
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 152
    end

    EmoteHandlerController:registerHandler(RABBIT_HAT_TRICK, self)
end

KnitClient.CreateController(self.new())

return nil
