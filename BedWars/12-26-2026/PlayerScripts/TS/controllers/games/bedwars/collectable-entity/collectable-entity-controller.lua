-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, DeviceUtil, GameQueryUtil = out.AudioManager, out.DeviceUtil, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "CollectableEntityController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, ...) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "CollectableEntityController"
    p1.entityMap = {}
    p1.entityModelMap = {}
    p1.entityMaidMap = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: Maid (copy), CollectionService (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("CollectableEntitySpawn"):andThen(function(p3) -- line: 42
        -- upvalues: p2 (copy), Maid (copy)
        p3:Connect(function(p4) -- line: 43
            -- upvalues: p2 (copy), Maid (copy)
            local v3 = p2:validCollectableEntityTypes()
            local entityType = p4.entityType

            if table.find(v3, entityType) ~= nil then
                p2.entityMap[p4.id] = p4.entityType
                p2.entityMaidMap[p4.id] = Maid.new()

                local v4 = p2:pickDisplayModel(p4.entityType, p4.model)

                if v4 then
                    local t3 = {}

                    for v5, v6 in p4 do
                        t3[v5] = v6
                    end

                    t3.tag = v4.collectionTag
                    t3.repStorageModel = v4.repStorageModel
                    t3.proximityPrompt = v4.proximityPrompt
                    t3.attributes = p4.attributes
                    t3.name = v4.customModelName

                    local v7 = p2:createLocalModel(t3)

                    p2.entityModelMap[p4.id] = v7

                    return
                end

                p2.entityMap[p4.id] = nil

                local v8 = p2.entityMaidMap[p4.id]

                if v8 ~= nil then
                    v8:DoCleaning()
                end

                p2.entityMaidMap[p4.id] = nil
            end

            return nil
        end)
    end)
    default.Client:OnEvent("CollectableEntityRemoved", function(p5) -- line: 90
        -- upvalues: p2 (copy), CollectionService (copy)
        local v9 = p2:validCollectableEntityTypes()
        local entityType = p5.entityType

        if table.find(v9, entityType) == nil then
            return nil
        end

        local v10

        for v11, v12 in (CollectionService:GetTagged(p5.entityType)) do
            local _ = v11 - 1

            if v12:GetAttribute("Id") == p5.id == true then
                v10 = v12
                break
            end

            v10 = nil
        end

        if v10 then
            p2:onWillRemoveEntity(p5.id, p5.entityType, p5.collector, v10)
        end

        p2.entityMap[p5.id] = nil

        local v13 = p2.entityMaidMap[p5.id]

        if v13 ~= nil then
            v13:DoCleaning()
        end

        p2.entityMaidMap[p5.id] = nil

        if v10 ~= nil then
            v10:Destroy()
        end
    end)
    default.Client:OnEvent("MoveCollectableEntity", function(p6, p7) -- line: 131
        -- upvalues: p2 (copy)
        local v14 = p2.entityModelMap[p6]

        if v14 then
            v14:PivotTo(CFrame.new(p7))
        end
    end)
end

function self.createLocalModel(p8, p9) -- line: 140
    -- upvalues: AudioManager (copy), DeviceUtil (copy), GameQueryUtil (copy), KnitClient (copy), CollectionService (copy), Workspace (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local clone = p9.repStorageModel:Clone()
    local name = p9.name

    if name ~= "" and name then
        clone.Name = p9.name
    end

    if p9.attributes ~= nil then
        for v15, v16 in p9.attributes do
            if typeof(v16) == "string" or typeof(v16) == "number" or typeof(v16) == "boolean" then
                clone:SetAttribute(v15, v16)
            end
        end
    end

    clone.Parent = Workspace
    clone:SetAttribute("Id", p9.id)
    clone:SetAttribute("SpawnTime", Workspace:GetServerTimeNow())
    clone:PivotTo(CFrame.new(p9.position))

    for _, descendant in p9.repStorageModel:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    clone.PrimaryPart.Anchored = true
    clone.PrimaryPart.CanCollide = false

    local v17 = p9.tag .. "_ProximityPrompt"
    local InteractionRegistryController, t4, interactionLabel

    if p9.proximityPrompt and not KnitClient.Controllers.InteractionRegistryController:getInteractionDefinition(v17) then
        InteractionRegistryController = KnitClient.Controllers.InteractionRegistryController
        t4 = {}
        interactionLabel = p9.proximityPrompt.interactionLabel

        if interactionLabel == nil then
            interactionLabel = "Pick Up"
        end

        t4.interactionLabel = interactionLabel
        t4.interactionObjectText = p9.proximityPrompt.interactionObjectText
        t4.interactionTag = v17

        local instantActivation = p9.proximityPrompt.instantActivation

        if instantActivation == nil then
            instantActivation = true
        end

        t4.instantActivation = instantActivation

        local maxActivationDistance = p9.proximityPrompt.maxActivationDistance

        if maxActivationDistance == nil then
            maxActivationDistance = 5
        end

        t4.maxActivationDistance = maxActivationDistance

        local clickablePrompt = p9.proximityPrompt.clickablePrompt

        if clickablePrompt == nil then
            clickablePrompt = DeviceUtil.isMobileControls()
        end

        t4.clickablePrompt = clickablePrompt

        local priority = p9.proximityPrompt.priority

        if priority == nil then
            priority = InteractionPriority.OTHER
        end

        t4.priority = priority
        t4.category = p9.proximityPrompt.category or InteractionCategory.OTHER
        t4.removePromptOnInteract = p9.proximityPrompt.removePromptOnInteract

        t4.onInteracted = function(p10, p11, p12) -- line: 220
            -- upvalues: p8 (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            if not p8:canPickupEntity(p10, p11) then
                return nil
            end

            GameAnimationUtil:playAnimation(p10, AnimationType.PUNCH)
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
            AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)

            if p12 then
                p8:collectEntity(p10, p11, p11.Name)
            end
        end

        InteractionRegistryController:RegisterInteraction(t4)
    end

    p8:onCreatedEntity(p9.id, p9.entityType, clone)
    CollectionService:AddTag(clone, p9.tag)
    CollectionService:AddTag(clone, v17)

    return clone
end

function self.collectEntity(p13, p14, p15, p16) -- line: 241
    -- upvalues: Players (copy), ClientSyncEvents (copy), default (copy)
    if p14 ~= Players.LocalPlayer then
        return
    end

    local Id = p15:GetAttribute("Id")
    local v18 = p13.entityMap[Id]

    if not v18 or ClientSyncEvents.CollectEntity:fire(v18, p15):isCancelled() then
        return nil
    end

    default.Client:Get("CollectCollectableEntity"):SendToServer({
        id = Id,
        collectableName = p16
    })
end

function self.getEntityMaid(p17, p18) -- line: 257
    return p17.entityMaidMap[p18]
end

function self.getEntity(p19, p20) -- line: 262
    return p19.entityMap[p20]
end

function self.canPickupEntity(_, _, _) -- line: 267
    return true
end

return {
    CollectableEntityController = self
}
