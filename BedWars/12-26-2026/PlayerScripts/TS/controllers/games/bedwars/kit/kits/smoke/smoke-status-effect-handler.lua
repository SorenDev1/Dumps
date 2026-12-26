-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "status-effect", "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SmokeStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 30
    -- upvalues: ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
end

function self.onApply(p2, p3, _) -- line: 33
    -- upvalues: BlockEngineClientEvents (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), GameSound (copy)
    local v3 = p3 == Players.LocalPlayer.Character and Players.LocalPlayer.Character
    local USE_SMOKE_CHARGE = GameSound.USE_SMOKE_CHARGE
    local PrimaryPart

    if not v3 then
        PrimaryPart = p3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    end

    AudioManager:playAudio(USE_SMOKE_CHARGE, {
        position = PrimaryPart
    })

    local SMOKE_CHARGE_LOOP = GameSound.SMOKE_CHARGE_LOOP
    local PrimaryPart2

    if not v3 then
        PrimaryPart2 = p3.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.Position
        end
    end

    local t5 = {
        position = PrimaryPart2,
        parent = if v3 then nil else p3.PrimaryPart
    }

    t5.looped = true

    local v4 = AudioManager:playAudio(SMOKE_CHARGE_LOOP, t5)

    if v4 then
        p2.maid:GiveTask(function() -- line: 70
            -- upvalues: v4 (copy)
            v4:Destroy()
        end)
    end

    p2:playSmokePuff(p3)
    task.delay(0.08, function() -- line: 75
        -- upvalues: p2 (copy), p3 (copy)
        p2:playSmokePuff(p3)
    end)

    local clone = ReplicatedStorage.Assets.Effects.SmokeTrail:Clone()
    local PrimaryPart3 = p3.PrimaryPart

    if not PrimaryPart3 then
        return nil
    end

    clone.Parent = PrimaryPart3
    p2.maid:GiveTask(function() -- line: 84
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    if not v3 then
        return
    end

    p2.maid:GiveTask(ClientSyncEvents.PerformCombat:connect(function(p5) -- line: 89
        p5:setCancelled(true)
    end))
    p2.maid:GiveTask(BlockEngineClientEvents.DamageBlock:connect(function(p6) -- line: 92
        p6:setCancelled(true)
    end))
    p2.maid:GiveTask(BlockEngineClientEvents.PlaceBlock:connect(function(p7) -- line: 95
        p7:setCancelled(true)
    end))
end

function self.onRemove(p8, p9, _) -- line: 100
    p8:playSmokePuff(p9)
    task.delay(0.08, function() -- line: 102
        -- upvalues: p8 (copy), p9 (copy)
        p8:playSmokePuff(p9)
    end)
end

function self.playSmokePuff(_, p12) -- line: 106
    -- upvalues: GameQueryUtil (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SmokePuff:Clone()
    local PrimaryPart = p12.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    local v5 = make("Part", {
        CFrame = PrimaryPart,
        Anchored = true,
        CanQuery = false,
        CanCollide = false,
        Transparency = 1,
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v5, true)
    clone.Parent = v5
    EffectUtil:playEffects({
        clone
    }, p12)
    task.delay(5, function() -- line: 124
        -- upvalues: v5 (copy)
        v5:Destroy()
    end)
end

return {
    SmokeStatusEffectHandler = self
}
