-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "DogPersonController"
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
    p1.Name = "DogPersonController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitClient2 (copy), KnitController (copy), AnimationType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.BHAA_GRUNT_1,
            GameSound.BHAA_GRUNT_2,
            GameSound.BHAA_SPAWN,
            GameSound.BHAA_SPIKE,
            GameSound.BHAA_SPIKE_WARMUP
        },
        animations = {
            AnimationType.BHAA_ATTACK,
            AnimationType.BHAA_DEATH,
            AnimationType.BHAA_IDLE,
            AnimationType.BHAA_MOVEMENT,
            AnimationType.BHAA_SUMMON,
            AnimationType.BHAA_ROCKSPIKE,
            AnimationType.BHAA_ROCKWAVE,
            AnimationType.BHAA_SPAWN
        }
    })
end

function self.createClientModel(p3, p4) -- line: 53
    -- upvalues: AnimationUtil (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p4.PrimaryPart then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.Anubis:Clone()

    clone:PivotTo(p4.PrimaryPart.CFrame - Vector3.new(0, 6, 0))
    clone.Parent = p4
    p3.model = clone
    p3.track = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.ANUBIS_IDLE))
end

function self.attackEffect(p5, p6) -- line: 66
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local model = p5.model

    if model ~= nil then
        model = model.PrimaryPart

        if model ~= nil then
            model = model.Position
        end
    end

    if not p5.model or not model then
        return nil
    end

    local v3 = Vector3.new(0, model.Y, 0)
    local v4 = p6 * Vector3.new(1, 0, 1) + v3

    AudioManager:playAudio(RandomUtil.fromList(GameSound.GUARDIAN_OF_DREAM_ATTACK_1, GameSound.GUARDIAN_OF_DREAM_ATTACK_2), {
        rollOffMaxDistance = 220,
        position = model
    })
    default(0.3, Linear, function(p7) -- line: 88
        -- upvalues: p5 (copy)
        if p5.model then
            p5.model:PivotTo(p7)
        end
    end, p5.model.PrimaryPart.CFrame, CFrame.new(model, v4))
    p5.track = AnimationUtil:playAnimation(p5.model, GameAnimationUtil:getAssetId(AnimationType.ANUBIS_ATTACK))
    task.delay(0.7, function() -- line: 94
        -- upvalues: p5 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p5.model then
            p5.track = AnimationUtil:playAnimation(p5.model, GameAnimationUtil:getAssetId(AnimationType.ANUBIS_IDLE))
        end
    end)
end

function self.createEntityHealthbar(_, p9, p10) -- line: 100
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p9:GetPivot().Position)
    }, {
        hpBarOffset = Vector3.new(0, 5.5, 0),
        gameEntity = p9,
        serverInstance = p9,
        barColor = p10
    }, nil, p9)

    if p9:GetAttribute("ItemType") then
        return
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
