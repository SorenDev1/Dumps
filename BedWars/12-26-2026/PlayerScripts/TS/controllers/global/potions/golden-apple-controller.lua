-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "GoldenAppleController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GoldenAppleController"
    p1.entityInstanceMaid = {}
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: CollectionService (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p3.statusEffect == StatusEffectType.GOLDEN_APPLE then
            p2.entityInstanceMaid[p3.entityInstance] = p2:setEffectsOnCharacter(p3.entityInstance)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 44
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.GOLDEN_APPLE then
            p2:removeEffects(p4.entityInstance)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p5) -- line: 50
        -- upvalues: p2 (copy)
        p2:removeEffects(p5)
    end)
end

function self.removeEffects(p6, p7) -- line: 55
    local v3 = p6.entityInstanceMaid[p7]

    if v3 then
        v3:DoCleaning()
        p6.entityInstanceMaid[p7] = nil
    end
end

function self.setEffectsOnCharacter(_, p9) -- line: 66
    -- upvalues: AudioManager (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    if p9.PrimaryPart then
        AudioManager:playAudio(GameSound.FIREWORK_EXPLODE_3, {
            position = if Players.LocalPlayer.Character == p9 then nil else p9.PrimaryPart.Position
        })
    end

    local v4 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.SparklingAppleJuiceEffect:Clone()

    clone.Parent = Workspace
    v4:GiveTask(clone)

    local Trail = clone.Trail

    Trail.Parent = p9
    Trail.Attachment0 = p9.LowerTorso.WaistCenterAttachment
    Trail.Attachment1 = p9.UpperTorso.NeckAttachment
    CollectionService:AddTag(Trail, "FirstPersonHidden")
    v4:GiveTask(Trail)

    local Sparkles = clone.Sparkles

    Sparkles.Parent = p9.UpperTorso
    CollectionService:AddTag(Sparkles, "FirstPersonHidden")
    v4:GiveTask(Sparkles)

    local clone2 = ReplicatedStorage.Assets.Effects.GoldenAppleRays:Clone()

    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local Children = clone2:GetChildren()

    local function v5(p10) -- line: 90
        -- upvalues: p9 (copy), v4 (copy), Players (copy)
        if not p10:IsA("ParticleEmitter") then
            return
        end

        p10.Parent = p9.Head.FaceCenterAttachment
        p10.Enabled = true
        p10.Transparency = NumberSequence.new(0.5, 1)

        if Players.LocalPlayer.Character == p9 then
            p10.Transparency = NumberSequence.new(1)
        end

        v4:GiveTask(p10)
    end

    for v6, v7 in Children do
        v5(v7, v6 - 1, Children)
    end

    return v4
end

KnitClient.CreateController(self.new())

return nil
