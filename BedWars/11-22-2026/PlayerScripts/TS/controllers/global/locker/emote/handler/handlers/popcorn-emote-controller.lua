-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, Workspace = services.Debris, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "PopcornEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PopcornEmoteController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BedWarsAudioBuses (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), EmoteType (copy), GameSound (copy), GameWorldUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local POPCORN = EmoteType.POPCORN
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 45
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 51
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 55
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 58
        -- upvalues: BedWarsAudioBuses (copy), GameQueryUtil (copy), AudioManager (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameSound (copy), GameWorldUtil (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.PopcornEmote.PopcornBucket:Clone()

        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 62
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

        local Kernals = ReplicatedStorage.Assets.Misc.PopcornEmote.Kernals

        p8:GiveTask((p4:watchEmoteAnimation(p5, p6, AnimationType.EATING_POPCORN, function(p10) -- line: 73
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone (copy), Kernals (copy), BedWarsAudioBuses (copy), GameQueryUtil (copy), AudioManager (copy), Debris (copy), Workspace (copy), GameSound (copy), GameWorldUtil (copy)
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("Eat"):Connect(function() -- line: 77
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), clone (copy), Kernals (copy), GameQueryUtil (copy), Debris (copy), Workspace (copy), GameSound (copy), GameWorldUtil (copy)
                local Children = Kernals:GetChildren()

                local function v9(p11) -- line: 80
                    -- upvalues: clone (copy), GameQueryUtil (copy), Debris (copy), Workspace (copy), GameWorldUtil (copy)
                    if not p11:IsA("BasePart") then
                        return nil
                    end

                    local clone2 = p11:Clone()

                    Debris:AddItem(clone2, 1.5)
                    clone2:PivotTo(clone.Handle:GetPivot())
                    clone2.Parent = Workspace
                    clone2.Anchored = false
                    GameQueryUtil:setQueryIgnored(clone2, true)

                    local v10 = GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 0.3490658503988659)

                    clone2:ApplyImpulse(v10 * (clone2.AssemblyMass * 35))
                    clone2:ApplyAngularImpulse(v10 * (clone2.AssemblyMass * 10))
                end

                for v11, v12 in Children do
                    v9(v12, v11 - 1, Children)
                end

                p4:playAudio(GameSound.POPCORN_EAT, p5, {
                    rollOffMaxDistance = 55,
                    position = p6:GetPivot().Position
                })
            end))
            p8:GiveTask(if p10 == nil then p10 else p10:GetMarkerReachedSignal("Grab"):Connect(function() -- line: 111
                -- upvalues: p4 (copy), p5 (copy), p6 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.POPCORN_GRAB, {
                    rollOffMaxDistance = 55,
                    position = if p4:isPreview(p5) then nil else p6:GetPivot().Position,
                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                })
            end))
        end)))
        p8:GiveTask(function() -- line: 122
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 126
    end

    EmoteHandlerController:registerHandler(POPCORN, self)
end

KnitClient.CreateController(self.new())

return nil
