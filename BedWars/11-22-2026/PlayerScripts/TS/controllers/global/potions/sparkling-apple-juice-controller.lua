-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SparklingAppleJuiceController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SparklingAppleJuiceController"
    p1.entityInstanceMaid = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: CollectionService (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 34
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.itemType == ItemType.SPARKLING_APPLE_JUICE then
            local v3 = p3.entity:getInstance()

            p2.entityInstanceMaid[v3] = p2:setEffectsOnCharacter(v3)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 42
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.SPEED then
            p2:removeEffects(p4.entityInstance)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p5) -- line: 48
        -- upvalues: p2 (copy)
        p2:removeEffects(p5)
    end)
end

function self.removeEffects(p6, p7) -- line: 53
    local v4 = p6.entityInstanceMaid[p7]

    if v4 then
        v4:DoCleaning()
        p6.entityInstanceMaid[p7] = nil
    end
end

function self.setEffectsOnCharacter(_, p9) -- line: 64
    -- upvalues: Maid (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy)
    local v5 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.SparklingAppleJuiceEffect:Clone()

    clone.Parent = Workspace

    local Trail = clone.Trail

    Trail.Parent = p9
    Trail.Attachment0 = p9.LowerTorso.WaistCenterAttachment
    Trail.Attachment1 = p9.UpperTorso.NeckAttachment
    CollectionService:AddTag(Trail, "FirstPersonHidden")
    v5:GiveTask(Trail)

    local Bubbles = clone.Bubbles

    Bubbles.Parent = p9.UpperTorso
    CollectionService:AddTag(Bubbles, "FirstPersonHidden")
    v5:GiveTask(Bubbles)

    local Sparkles = clone.Sparkles

    Sparkles.Parent = p9.UpperTorso
    CollectionService:AddTag(Sparkles, "FirstPersonHidden")
    v5:GiveTask(Sparkles)

    return v5
end

KnitClient.CreateController(self.new())

return nil
