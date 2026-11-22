-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "LunarVenomStatusEffectController"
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
    p1.Name = "LunarVenomStatusEffectController"
    p1.entityInstanceMaid = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 34
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        if p3:isCancelled() then
            return nil
        end

        if p3.projectileType ~= "villain_magical_girl_scepter_projectile" and p3.projectileType ~= "villain_magical_girl_scepter_multi_projectile" then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.LunarVenomHit:Clone()

        clone.CFrame = p3.hitData.hitCFrame
        clone.Parent = Workspace

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(10)
            end
        end

        task.delay(5, function() -- line: 47
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 52
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.LUNAR_VENOM then
            local Position = p4.entityInstance:GetPrimaryPartCFrame().Position

            p2.entityInstanceMaid[p4.entityInstance] = p2:setEffects(Position, p4.entityInstance)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 61
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.LUNAR_VENOM then
            p2:removeEffects(p5.entityInstance)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p6) -- line: 67
        -- upvalues: p2 (copy)
        p2:removeEffects(p6)
    end)
end

function self.removeEffects(p7, p8) -- line: 72
    local v3 = p7.entityInstanceMaid[p8]

    if v3 then
        v3:DoCleaning()
        p7.entityInstanceMaid[p8] = nil
    end
end

function self.setEffects(_, p10, p11) -- line: 83
    -- upvalues: Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy)
    local v4 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.LunarVenom:Clone()

    clone.Parent = p11
    clone.Position = p10
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p11.PrimaryPart,
        Parent = p11
    })
    CollectionService:AddTag(clone, "FirstPersonHidden")
    v4:GiveTask(clone)

    return v4
end

KnitClient.CreateController(self.new())

return nil
