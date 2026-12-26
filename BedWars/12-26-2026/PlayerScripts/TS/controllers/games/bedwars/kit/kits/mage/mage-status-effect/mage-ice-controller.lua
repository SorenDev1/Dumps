-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "MageIceController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MageIceController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3:isCancelled() or p3.projectileType ~= "mage_spell_ice" or p3.shooter == nil then
            return nil
        end

        local v3 = p3.shooter:getInstance()

        if not v3 then
            return nil
        end

        local v4 = EntityUtil:getPlayerFromEntityInstance(v3)

        if not v4 then
            return nil
        end

        local hitEntity = p3.hitEntity

        if hitEntity ~= nil then
            hitEntity = hitEntity:getInstance()
        end

        if not hitEntity then
            return nil
        end

        if StatusEffectUtil:isActive(v3, StatusEffectType.MAGE_ICE_ELEMENT) then
            p2:playIceExplosionEffect(v4, p3.hitData.hitCFrame.Position)
        end
    end)
end

function self.playIceExplosionEffect(_, _, p6) -- line: 64
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

    clone.Transparency = 1
    clone:PivotTo(CFrame.new(p6))
    EffectUtil:playEffects(clone:GetChildren(), nil, {})
    task.delay(1.5, function() -- line: 69
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    AudioManager:playAudio(GameSound.WINTER_BOSS_ICICLE_IMPACT, {
        position = p6
    })
end

KnitClient.CreateController(self.new())

return nil
