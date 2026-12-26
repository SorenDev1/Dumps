-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "ElektraTpEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ElektraTpEmoteController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), EntityUtil (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ELEKTRA_TP = EmoteType.ELEKTRA_TP
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 42
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 48
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 52
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 55
        -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.ELEKTRA_TP, function(p9) -- line: 56
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), BedWarsAudioBuses (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
            p8:GiveTask(if p9 == nil then p9 else p9:GetMarkerReachedSignal("tp"):Connect(function(p10) -- line: 60
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), BedWarsAudioBuses (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
                if not p6.PrimaryPart then
                    return nil
                end

                local v6 = EntityUtil:getEntity(p6)

                if not v6 then
                    return nil
                end

                if p10 == "start" then
                    task.spawn(function() -- line: 70
                        -- upvalues: v6 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                        local clone = ReplicatedStorage.Assets.Effects.ElectricDashStart:Clone()

                        clone.Parent = Workspace
                        clone.CFrame = v6:getInstance():GetPivot()

                        local t7 = {}
                        local v7 = #t7
                        local Descendants = clone:GetDescendants()

                        table.move(Descendants, 1, #Descendants, v7 + 1, t7)
                        EffectUtil:playEffects(t7, v6:getInstance(), {
                            destroyAfterSec = 2
                        })
                        task.wait(2)
                        clone:Destroy()
                    end)
                else
                    task.spawn(function() -- line: 87
                        -- upvalues: v6 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                        local clone = ReplicatedStorage.Assets.Effects.ElectricDashBurst:Clone()

                        clone.Parent = Workspace
                        clone.CFrame = v6:getInstance():GetPivot()

                        local t8 = {}
                        local v8 = #t8
                        local Descendants = clone:GetDescendants()

                        table.move(Descendants, 1, #Descendants, v8 + 1, t8)
                        EffectUtil:playEffects(t8, v6:getInstance(), {
                            destroyAfterSec = 2
                        })
                        task.wait(2)
                        clone:Destroy()
                    end)
                    AudioManager:playAudio(GameSound.ELECTRIC_DASH, {
                        playbackSpeedMultiplier = 1.27,
                        position = if p4:isPreview(p5) then nil else p6.PrimaryPart.Position,
                        bus = BedWarsAudioBuses.EMOTE_MUSIC
                    })
                end
            end))
        end))
    end

    function self.onDisable(_, _, _, _) -- line: 113
    end

    EmoteHandlerController:registerHandler(ELEKTRA_TP, self)
end

KnitClient.CreateController(self.new())

return nil
