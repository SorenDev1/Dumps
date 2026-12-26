-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MagicalGirlScepterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "magical-girl-scepter", "magical-girl-scepter-util").MagicalGirlScepterUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SolarFlareStatusEffectController"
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
    p1.Name = "SolarFlareStatusEffectController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), GameSound (copy), StatusEffectType (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 36
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        if p3:isCancelled() then
            return nil
        end

        if p3.projectileType ~= "hero_magical_girl_scepter_projectile" and p3.projectileType ~= "hero_magical_girl_scepter_multi_projectile" then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.SolarFlare:Clone()

        clone.CFrame = p3.hitData.hitCFrame
        clone.Parent = Workspace

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(15)
            end
        end

        task.delay(4, function() -- line: 49
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 54
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.SOLAR_FLARE then
            p2:setEffects(p4.entityInstance:GetPrimaryPartCFrame().Position, p4.entityInstance)
        end
    end)
    ClientSyncEvents.StatusEffectChanged:connect(function(p5) -- line: 60
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.SOLAR_FLARE then
            p2:setEffects(p5.entityInstance:GetPrimaryPartCFrame().Position, p5.entityInstance)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p6) -- line: 66
        -- upvalues: StatusEffectType (copy)
        if p6.statusEffect ~= StatusEffectType.SOLAR_FLARE then
            return
        end

        for _, child in p6.entityInstance:GetChildren() do
            if child.Name == "SolarFlareExplosion" then
                child:Destroy()
            end
        end
    end)
    default.Client:OnEvent("SolarFlareExplosion", function(p7) -- line: 75
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.SolarFlareLargeExplosion:Clone()

        AudioManager:playAudio(GameSound.SOLAR_FLARE_EXPLOSION, {
            rollOffMaxDistance = 200,
            volumeMultiplier = 4,
            position = p7.position
        })
        clone.Parent = Workspace
        clone.Color = Color3.new(0.93, 0.53, 0.89)
        EffectUtil:playEffects({
            clone
        }, nil, {
            sizeMultiplier = 3
        })
        clone:PivotTo(CFrame.new(p7.position))
        task.delay(2, function() -- line: 88
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.setEffects(_, p9, p10) -- line: 93
    -- upvalues: make (copy), ReplicatedStorage (copy), MagicalGirlScepterUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SolarFlareExplosion:Clone()

    clone.Parent = p10
    clone.Position = p9
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p10.PrimaryPart,
        Parent = p10
    })
    task.delay(MagicalGirlScepterUtil.SOLAR_FLARE_AFTERSHOCK_DELAY, function() -- line: 102
        -- upvalues: clone (copy)
        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(1)
            end
        end

        task.delay(1, function() -- line: 108
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
