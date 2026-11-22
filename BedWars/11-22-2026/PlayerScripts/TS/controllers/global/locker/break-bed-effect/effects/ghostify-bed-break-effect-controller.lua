-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "GhostifyBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.GHOSTIFY)
    p1.Name = "GhostifyBreakEffectController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 39
    p3:createEffect(p5, p7, p6)
end

function self.createEffect(p8, p9, p10, _) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    p8.maid:GiveTask(task.spawn(function() -- line: 43
        -- upvalues: p8 (copy), p9 (copy), p10 (copy), AudioCategory (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.BedBreakEffects.ghostify_bed:Clone()

        if not clone then
            return
        end

        clone.Name = "BedBreakEffectBedClone"
        clone:PivotTo(p9)

        local Descendants = clone:GetDescendants()

        local function v3(p12) -- line: 49
            if p12:IsA("BasePart") then
                p12.Anchored = true
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("BasePart") then
                v5.Anchored = true
            end
        end

        clone.Parent = Workspace
        p8.maid:GiveTask(clone)
        p8.maid:GiveTask(AudioManager:playAudio(GameSound.GHOST_PILLAR_ERUPT, {
            rollOffMinDistance = 10,
            rollOffMaxDistance = 40,
            volumeMultiplier = 1.5,
            playbackSpeedMultiplier = 1.75,
            looped = false,
            position = p10,
            category = AudioCategory.COSMETICS
        }))
        EffectUtil:enableInstanceEffect(clone)
        EffectUtil:playInstanceEffects({
            clone
        })

        local v6 = AudioManager:playAudio(GameSound.GHOST_PILLAR_LOOP, {
            rollOffMinDistance = 10,
            rollOffMaxDistance = 40,
            volumeMultiplier = 2,
            looped = true,
            position = p10,
            category = AudioCategory.COSMETICS
        })

        p8.maid:GiveTask(v6)
        p8.maid:GiveTask(task.delay(3, function() -- line: 79
            -- upvalues: clone (copy), v6 (copy), p8 (copy), AudioManager (copy), Linear (copy), default (copy)
            local Descendants = clone:GetDescendants()

            local function v7(p13) -- line: 83
                -- upvalues: Linear (copy), default (copy)
                if p13:IsA("BasePart") then
                    local Transparency = p13.Transparency

                    default(1, Linear, function(p14) -- line: 86
                        -- upvalues: p13 (copy)
                        if p13 then
                            p13.Transparency = p14
                        end
                    end, Transparency, 1)
                end
            end

            for v8, v9 in Descendants do
                local _ = v8 - 1

                if v9:IsA("BasePart") then
                    local Transparency = v9.Transparency

                    default(1, Linear, function(p15) -- line: 86
                        -- upvalues: v9 (copy)
                        if v9 then
                            v9.Transparency = p15
                        end
                    end, Transparency, 1)
                end
            end

            p8.maid:GiveTask(AudioManager:tweenAudioVolume(v6, 0, 1))
            p8.maid:GiveTask(task.delay(1.2, function() -- line: 97
                -- upvalues: clone (copy), v6 (copy)
                clone:Destroy()
                v6:Stop()
                v6:Destroy()
            end))
        end))
    end))
end

KnitClient.CreateController(self.new())

return nil
