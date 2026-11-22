-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService = services.Players, services.ReplicatedStorage, services.RunService
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "DecayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DecayController"
    p1.maid = Maid.new()
    p1.expireTime = 0
    p1.isPlaying = false
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), VignetteType (copy), KnitController (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PlayerDecayed"):Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), VignetteType (copy), GameSound (copy), EffectUtil (copy)
        if not p3.player then
            return nil
        end

        p2.expireTime = tick() + p3.duration
        EffectUtil:playEffects({
            (ReplicatedStorage.Assets.Effects.DecayVignette:Clone())
        }, p3.player.Character, {
            destroyAfterSec = 3
        })

        local v3 = p3.player == Players.LocalPlayer

        if v3 then
            v3 = tick()

            if v3 ~= 0 and v3 == v3 then
                v3 = v3 and p2.isPlaying == false
            end
        end

        if v3 == 0 or v3 ~= v3 or not v3 then
            return
        end

        KnitClient.Controllers.VignetteController:createVignette(VignetteType.DECAY)
        p2.maid:GiveTask(function() -- line: 59
            -- upvalues: KnitClient (copy), VignetteType (copy)
            KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.DECAY)
        end)
        p2.isPlaying = true
        AudioManager:playAudio(GameSound.VOID_HEALTH_DECAY)
        task.delay(3, function() -- line: 64
            -- upvalues: p2 (copy)
            p2:cleanUpEffect()
        end)
    end)
    RunService.Heartbeat:Connect(function() -- line: 69
        -- upvalues: p2 (copy)
        if tick() > p2.expireTime then
            p2.isPlaying = false
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 74
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p4.entityInstance) == Players.LocalPlayer then
            p2:cleanUpEffect()
        end
    end)
end

function self.cleanUpEffect(p5) -- line: 81
    p5.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
