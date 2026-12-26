-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "PirateTreasureEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PirateTreasureEmoteController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: BedWarsAudioBuses (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local PIRATE_TREASURE = EmoteType.PIRATE_TREASURE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 43
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 49
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 53
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 56
        -- upvalues: BedWarsAudioBuses (copy), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v5 = true
        local clone = ReplicatedStorage.Assets.Effects.TreasurePile:Clone()
        local clone2 = ReplicatedStorage.Assets.Effects.TreasureParts:Clone()
        local PrimaryPart = p6.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local v6 = PrimaryPart.CFrame - Vector3.new(0, 1.5, 0)
        local Unit = (PrimaryPart.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit

        if Unit ~= nil then
            Unit *= 3
        end

        clone:PivotTo(v6 - Unit)
        clone.Parent = Workspace

        local v7 = AnimationUtil:playAnimation(p6, GameAnimationUtil:getAssetId(AnimationType.PIRATE_TREASURE_EMOTE_SITTING))

        if not v7 then
            return nil
        end

        task.delay(1.2, function() -- line: 83
            -- upvalues: p6 (copy), p8 (copy), v5 (ref), clone2 (copy), PrimaryPart (copy), v7 (copy), BedWarsAudioBuses (copy), AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            if not v5 then
                return nil
            end

            AudioManager:playAudio(GameSound.TREASURE_PILE_EMOTE, {
                rollOffMaxDistance = 220,
                position = PrimaryPart.Position,
                bus = BedWarsAudioBuses.EMOTE_MUSIC
            })
            clone2:PivotTo(CFrame.new(PrimaryPart.Position))
            clone2.Parent = Workspace

            local Children = clone2:GetChildren()

            local function v8(p9) -- line: 96
                if not p9:IsA("MeshPart") then
                    return
                end

                local v11 = Vector3.new(math.random(-20, 20), math.random(30, 40), math.random(-20, 20)) * p9.Mass

                p9.Anchored = false
                p9:ApplyImpulse(v11)
            end

            for v12, v13 in Children do
                v8(v13, v12 - 1, Children)
            end

            p8:GiveTask(clone2)

            local v14 = AnimationUtil:playAnimation(p6, GameAnimationUtil:getAssetId(AnimationType.PIRATE_TREASURE_EMOTE_LOOPED), {
                looped = true
            })

            if v14 then
                p8:GiveTask(v14)
                p8:GiveTask(function() -- line: 115
                    -- upvalues: v14 (copy)
                    if v14 ~= nil then
                        v14:Stop()
                    end

                    if v14 ~= nil then
                        v14:Destroy()
                    end
                end)
            end

            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)
        p8:GiveTask(function() -- line: 136
            -- upvalues: v5 (ref)
            v5 = false

            return v5
        end)
        p8:GiveTask(function() -- line: 140
            -- upvalues: v7 (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)
        p8:GiveTask(v7)
        p8:GiveTask(clone)
    end

    function self.onDisable(_, _, _, _) -- line: 153
    end

    EmoteHandlerController:registerHandler(PIRATE_TREASURE, self)
end

KnitClient.CreateController(self.new())

return nil
