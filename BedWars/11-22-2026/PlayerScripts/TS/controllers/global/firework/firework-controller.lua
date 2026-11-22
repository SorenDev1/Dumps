-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager = out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "FireworkController"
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
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FireworkController"
    p1.fireworksFolder = make("Folder", {
        Name = "Fireworks",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.playFireworkEffect(p3, p4, p5, p6) -- line: 42
    -- upvalues: GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), FireworkType (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()
    local Fireworks = ReplicatedStorage.Assets.Effects.Fireworks
    local v4

    if p5 == FireworkType.NORMAL then
        v4 = RandomUtil.fromList(Fireworks.Firework_1, Fireworks.Firework_2, Fireworks.Firework_3)
    elseif p5 == FireworkType.SPARKS then
        v4 = RandomUtil.fromList(Fireworks.Firework_4)
    elseif p5 == FireworkType.HEART then
        v4 = RandomUtil.fromList(Fireworks.FireworkHearts_1)
    elseif p5 == FireworkType.DV then
        v4 = RandomUtil.fromList(Fireworks.Firework_Dv_1)
    elseif p5 == FireworkType.NEW_YEARS then
        v4 = Fireworks.FireworkNewYears
    elseif p5 == FireworkType.GOOSE then
        v4 = Fireworks.Goose
    elseif p5 == FireworkType.FIREWORK_CRATE then
        v4 = Fireworks.FireworkCrate
    elseif p5 == FireworkType.METEOR then
        v4 = Fireworks.Meteor
    elseif p5 == FireworkType.RAINBOW_METEOR then
        v4 = Fireworks.RainbowMeteor
    elseif p5 == FireworkType.CONFETTI then
        v4 = Fireworks.Confetti
    else
        error("Unknown firework type:", p5)
    end

    local clone = v4:Clone()

    if if p6 == nil then p6 else p6.color then
        local Descendants = clone:GetDescendants()

        local function v5(p7) -- line: 76
            -- upvalues: p6 (copy)
            if p7:IsA("ParticleEmitter") and p6.color ~= nil then
                p7.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, p6.color),
                    ColorSequenceKeypoint.new(1, p6.color)
                })
            end
        end

        for v6, v7 in Descendants do
            v5(v7, v6 - 1, Descendants)
        end
    end

    v3:GiveTask(clone)
    clone.CanCollide = false
    clone.CanQuery = false
    clone.Anchored = true
    clone.Transparency = 1
    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Parent = p3.fireworksFolder
    clone.CFrame = CFrame.new(p4)
    EffectUtil:playEffects(clone:GetChildren(), nil, {
        sizeMultiplier = if p6 == nil then p6 else p6.sizeMultiplier
    })

    local v8 = RandomUtil.fromList(GameSound.FIREWORK_EXPLODE_1, GameSound.FIREWORK_EXPLODE_2, GameSound.FIREWORK_EXPLODE_3)

    if not (if p6 == nil then p6 else p6.noSound) then
        local t5 = {
            rollOffMaxDistance = 1000,
            rollOffMinDistance = 200,
            position = p4,
            volumeMultiplier = if p6 == nil then p6 else p6.volumeMultiplier
        }

        t5.playbackSpeedMultiplier = if p6 == nil then p6 else p6.popSoundPlaybackSpeedMultiplier
        v3:GiveTask(AudioManager:playAudio(v8, t5))
    end

    local v9 = RandomUtil.fromList(GameSound.FIREWORK_CRACKLE_1, GameSound.FIREWORK_CRACKLE_2, GameSound.FIREWORK_CRACKLE_3)

    task.delay(0.4, function() -- line: 134
        -- upvalues: p4 (copy), p6 (copy), v3 (copy), v9 (copy), AudioManager (copy)
        local v10 = p6

        if p6 ~= nil then
            v10 = p6.noSound
        end

        if v10 then
            return
        end

        local t6 = {
            rollOffMaxDistance = 1000,
            position = p4
        }
        local v11 = p6

        t6.volumeMultiplier = if p6 ~= nil then p6.volumeMultiplier else v11
        v3:GiveTask(AudioManager:playAudio(v9, t6))
    end)
    task.delay(8, function() -- line: 155
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    return v3
end

KnitClient.CreateController(self.new())

return nil
