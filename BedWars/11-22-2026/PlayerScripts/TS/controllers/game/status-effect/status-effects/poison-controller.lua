-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "PoisonController"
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
    p1.Name = "PoisonController"
    p1.effectMap = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: Maid (copy), make (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsImageId (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 34
        -- upvalues: p2 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), BedwarsImageId (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.POISON then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter or p2.effectMap[PlayerFromCharacter] ~= nil then
            return nil
        end

        local v3 = p3.entityInstance.HumanoidRootPart:WaitForChild("RootAttachment", 3)

        if not v3 then
            return nil
        end

        local v4 = make("ParticleEmitter", {
            Enabled = true,
            LockedToPart = true,
            Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.65),
                NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Texture = BedwarsImageId.SMOKE,
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1, 0.5),
                NumberSequenceKeypoint.new(1, 3, 1)
            }),
            Lifetime = NumberRange.new(5, 10),
            SpreadAngle = Vector2.new(180, 180),
            Speed = NumberRange.new(1, 2),
            Parent = v3
        })

        v4:SetAttribute("FirstPersonVisible", false)
        CollectionService:AddTag(v4, "FirstPersonHidden")

        local v5 = Maid.new()

        v5:GiveTask(v4)
        p2.effectMap[PlayerFromCharacter] = v5
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 64
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.POISON then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.entityInstance)

        if not PlayerFromCharacter then
            return
        end

        local v6 = p2.effectMap[PlayerFromCharacter]

        if v6 then
            v6:DoCleaning()
        end

        p2.effectMap[PlayerFromCharacter] = nil
    end)
end

KnitClient.CreateController(self.new())

return nil
