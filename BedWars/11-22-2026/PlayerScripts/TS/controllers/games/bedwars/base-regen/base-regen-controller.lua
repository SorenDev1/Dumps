-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BaseRegenController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BaseRegenController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: GameQueryUtil (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 34
        -- upvalues: GameQueryUtil (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.BASE_REGEN then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.Enchant.RapidRegen:Clone()

        clone.Anchored = true
        clone.CanCollide = false
        clone.CanQuery = false
        GameQueryUtil:setQueryIgnored(clone, true)
        clone.Parent = Workspace
        CollectionService:AddTag(clone, p3.entityInstance.Name .. ":base-regen")

        local v3 = Maid.new()

        clone.AncestryChanged:Connect(function(_, p5) -- line: 46
            -- upvalues: v3 (copy)
            if p5 == nil then
                v3:DoCleaning()
            end
        end);
        (function(p6) -- line: 51
            -- upvalues: clone (copy), CollectionService (copy)
            for v5, child in (clone:GetChildren()) do
                local _ = v5 - 1

                if child:IsA("ParticleEmitter") then
                    child.Enabled = p6
                    child:SetAttribute("FirstPersonVisible", false)
                    CollectionService:AddTag(child, "FirstPersonHidden")
                end
            end
        end)(true)
        v3:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 68
            -- upvalues: p3 (copy), clone (copy)
            if p3.entityInstance.PrimaryPart == nil then
                return nil
            end

            clone.CFrame = p3.entityInstance.PrimaryPart.CFrame
        end))
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p8) -- line: 75
        -- upvalues: CollectionService (copy), StatusEffectType (copy)
        if p8.statusEffect ~= StatusEffectType.BASE_REGEN then
            return nil
        end

        local Tagged = CollectionService:GetTagged(p8.entityInstance.Name .. ":base-regen")

        local function v6(p9) -- line: 80
            p9:Destroy()
        end

        for v7, v8 in Tagged do
            local _ = v7 - 1

            v8:Destroy()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
