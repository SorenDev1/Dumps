-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SoakedController"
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
    p1.Name = "SoakedController"
    p1.maid = Maid.new()
    p1.isPlaying = false
    p1.entityInstanceMaid = {}
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), VignetteType (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), VignetteType (copy), EntityUtil (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.SOAKED then
            return nil
        end

        local v3 = EntityUtil:getPlayerFromEntityInstance(p3.entityInstance)

        p2.entityInstanceMaid[p3.entityInstance] = p2:setEffectsOnCharacter(p3.entityInstance)

        if v3 ~= Players.LocalPlayer or p2.isPlaying ~= false then
            return
        end

        KnitClient.Controllers.VignetteController:createVignette(VignetteType.SOAKED)
        p2.maid:GiveTask(function() -- line: 50
            -- upvalues: KnitClient (copy), VignetteType (copy)
            KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.SOAKED)
        end)
        p2.isPlaying = true
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 56
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.SOAKED then
            return nil
        end

        local v4 = EntityUtil:getPlayerFromEntityInstance(p4.entityInstance)
        local v5 = p2.entityInstanceMaid[p4.entityInstance]

        if v5 then
            v5:DoCleaning()
            p2.entityInstanceMaid[p4.entityInstance] = nil
        end

        if v4 == Players.LocalPlayer then
            p2:cleanUpEffect()
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 74
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p5.entityInstance) == Players.LocalPlayer then
            p2:cleanUpEffect()
        end
    end)
end

function self.cleanUpEffect(p6) -- line: 81
    p6.isPlaying = false
    p6.maid:DoCleaning()
end

function self.setEffectsOnCharacter(_, p8) -- line: 85
    -- upvalues: Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local v6 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.SoakedEffect:Clone()

    clone.Parent = Workspace

    for v7, v8 in {
            p8.UpperTorso,
            p8.Head,
            p8.LeftUpperArm,
            p8.RightUpperArm
        } do
        local _ = v7 - 1
        local clone2 = clone.Droplets:Clone()

        clone2.Parent = v8

        if p8 == Players.LocalPlayer.Character then
            CollectionService:AddTag(clone2, "FirstPersonHidden")
        end

        v6:GiveTask(clone2)
    end

    local t4 = {}

    for v9, descendant in (p8:GetDescendants()) do
        local _ = v9 - 1

        if descendant:IsA("MeshPart") then
            t4[descendant] = descendant.Material
            descendant.Material = Enum.Material.Glass
        end
    end

    v6:GiveTask(function() -- line: 115
        -- upvalues: t4 (copy)
        local function v10(p9, p10) -- line: 116
            p10.Material = p9
        end

        for v11, v12 in t4 do
            v11.Material = v12
        end
    end)

    return v6
end

KnitClient.CreateController(self.new())

return nil
