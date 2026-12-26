-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GroundedStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GroundedStatusEffectController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: RandomUtil (copy), AudioManager (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), EntityUtil (copy), ItemType (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p3) -- line: 40
        -- upvalues: Players (copy), EntityUtil (copy), ItemType (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3.handItem.itemType ~= ItemType.TELEPEARL then
            return
        end

        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3:getInstance()
        end

        if v3 and StatusEffectUtil:isActive(v3, StatusEffectType.GROUNDED) then
            p3:setCancelled(true)
        end
    end)
    EntityDamageEventZap.On(function(p4, _, _, _, p8, _, _, _, _, _, _, _, _, _) -- line: 52
        -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p8 and StatusEffectUtil:isActive(p8, StatusEffectType.GROUNDED_ENCHANT) then
            local v4 = RandomUtil.fromList(GameSound.GLUE_ENCHANT_01, GameSound.GLUE_ENCHANT_02)
            local PrimaryPart = p4.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            AudioManager:playAudio(v4, {
                position = PrimaryPart
            })
        end
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p18) -- line: 68
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        if p18:isCancelled() then
            return nil
        end

        if p18.projectileType ~= "glue_trap" and p18.projectileType ~= "glue_trap_charging" then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.GlueHit:Clone()

        clone.CFrame = p18.hitData.hitCFrame
        clone.Parent = Workspace

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(30)
            end
        end

        task.delay(1, function() -- line: 81
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p19) -- line: 86
        -- upvalues: make (copy), ReplicatedStorage (copy), Workspace (copy), StatusEffectType (copy)
        if p19.statusEffect ~= StatusEffectType.GROUNDED then
            return
        end

        local PrimaryPart = p19.entityInstance.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.GlueHit:Clone()
        local PrimaryPartPosition = PrimaryPart.Position

        clone.Position = PrimaryPartPosition
        clone.Parent = Workspace

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(30)
            end
        end

        task.delay(1, function() -- line: 101
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local clone2 = ReplicatedStorage.Assets.Effects.GlueStatus:Clone()

        clone2.Parent = p19.entityInstance
        clone2.Position = PrimaryPartPosition
        make("WeldConstraint", {
            Part0 = clone2,
            Part1 = PrimaryPart,
            Parent = p19.entityInstance
        })
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p20) -- line: 114
        -- upvalues: StatusEffectType (copy)
        if p20.statusEffect ~= StatusEffectType.GROUNDED then
            return
        end

        for _, child in p20.entityInstance:GetChildren() do
            if child.Name == "GlueStatus" then
                child:Destroy()
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
