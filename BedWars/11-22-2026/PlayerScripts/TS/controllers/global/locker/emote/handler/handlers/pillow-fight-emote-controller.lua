-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PillowFightEmoteController"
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
    p1.Name = "PillowFightEmoteController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EmoteType (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local PILLOW_FIGHT = EmoteType.PILLOW_FIGHT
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

    function self.onEnable(_, _, p6, _, p8) -- line: 55
        -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.WhiteFeatherEffect:Clone()
        local clone2 = ReplicatedStorage.Assets.Effects.Pillow:Clone()

        clone2.Parent = p6
        WeldUtil:weldAccessory(p6, clone2)
        clone.Parent = Workspace

        local PrimaryPart = p6.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame.LookVector
        end

        local PrimaryPart2 = p6.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.Position
        end

        p8:GiveTask(clone2)
        task.delay(0.5, function() -- line: 72
            -- upvalues: clone (copy), PrimaryPart (ref), PrimaryPart2 (ref), BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
            if not (PrimaryPart and PrimaryPart2) then
                return
            end

            local v5 = PrimaryPart.Unit * 5

            clone:PivotTo(CFrame.new(PrimaryPart2 + v5))

            local Descendants = clone:GetDescendants()

            local function v6(p9) -- line: 78
                if p9:IsA("ParticleEmitter") then
                    p9:Emit(30)
                end
            end

            for v7, v8 in Descendants do
                local _ = v7 - 1

                if v8:IsA("ParticleEmitter") then
                    v8:Emit(30)
                end
            end

            AudioManager:playAudio(RandomUtil.fromList(GameSound.PILLOW_HIT_1, GameSound.PILLOW_HIT_2, GameSound.PILLOW_HIT_3), {
                rollOffMaxDistance = 220,
                position = PrimaryPart2,
                bus = BedWarsAudioBuses.EMOTE_MUSIC
            })
        end)
        p8:GiveTask(function() -- line: 93
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        task.delay(2, function() -- line: 96
            -- upvalues: p8 (copy)
            p8:DoCleaning()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 100
    end

    EmoteHandlerController:registerHandler(PILLOW_FIGHT, self)
end

KnitClient.CreateController(self.new())

return nil
