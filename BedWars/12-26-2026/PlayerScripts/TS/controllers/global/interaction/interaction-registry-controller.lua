-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.OTHER = 1
t1[1] = "OTHER"
self.ABILITY = 2
t1[2] = "ABILITY"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.OTHER = "other"
t4.other = "OTHER"
self2.ABILITY = "ability"
t4.ability = "ABILITY"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "InteractionRegistryController"
    end,
    __index = KnitController
})

self3.__index = self3

function self3.new(...) -- line: 45
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p1, ...) -- line: 49
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "InteractionRegistryController"
    p1.onPromptCreated = Signal.new()
    p1.registeredInteractions = {}
    p1.proximityPrompts = {}
end

function self3.KnitStart(_) -- line: 56
end

function self3.RegisterInteraction(p3, p4) -- line: 58
    -- upvalues: Maid (copy), CollectionService (copy)
    if p3:getInteractionDefinition(p4.interactionTag) then
        error("Tag " .. p4.interactionTag .. " is already registered")
    end

    local v5 = Maid.new()

    p3.registeredInteractions[p4.interactionTag] = {
        definition = p4,
        maid = v5
    }

    for _, v6 in (CollectionService:GetTagged(p4.interactionTag)) do
        if v6:IsA("BasePart") and (not p4.shouldMakeInteraction or p4.shouldMakeInteraction(v6)) then
            v5:GiveTask(p3:givePartProximityPrompt(v6, p4))
        end
    end

    v5:GiveTask(CollectionService:GetInstanceAddedSignal(p4.interactionTag):Connect(function(p5) -- line: 85
        -- upvalues: p3 (copy), p4 (copy), v5 (copy)
        if not p5:IsA("BasePart") and not p5:IsA("Model") then
            error("Only BaseParts & Models can have an interaction, got " .. p5:GetFullName())
        end

        if p4.shouldMakeInteraction and not p4.shouldMakeInteraction(p5) then
            return nil
        end

        v5:GiveTask(p3:givePartProximityPrompt(p5, p4))
    end))
    v5:GiveTask(CollectionService:GetInstanceRemovedSignal(p4.interactionTag):Connect(function(p6) -- line: 99
        -- upvalues: p3 (copy), p4 (copy)
        if not (p6:IsA("BasePart") or p6:IsA("Model")) then
            return nil
        end

        p3:removePrompt(p6, p4.interactionTag)
    end))

    if p4.onVisibilityStateChanged then
        local connection = p4.onVisibilityStateChanged:Connect(function(p7) -- line: 112
            -- upvalues: p3 (copy), p4 (copy)
            local v7 = p3.proximityPrompts[p4.interactionTag]

            if v7 then
                for _, v8 in v7 do
                    v8.Enabled = p7
                end
            end
        end)

        v5:GiveTask(function() -- line: 125
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end)
    end

    v5:GiveTask(function() -- line: 130
        -- upvalues: p3 (copy), p4 (copy)
        p3:unregisterInteraction(p4.interactionTag)
    end)

    return v5
end

function self3.unregisterInteraction(p8, p9) -- line: 135
    local v9 = p8.registeredInteractions[p9]

    if not v9 then
        return false
    end

    v9.maid:DoCleaning()
    p8.proximityPrompts[p9] = nil
    p8.registeredInteractions[p9] = nil

    return true
end

function self3.getProximityPrompts(p10) -- line: 151
    return p10.proximityPrompts
end

function self3.getInteractionDefinition(p11, p12) -- line: 154
    local v10 = p11.registeredInteractions[p12]

    if v10 ~= nil then
        v10 = v10.definition
    end

    return v10
end

function self3.givePartProximityPrompt(p13, p14, p15) -- line: 163
    -- upvalues: KnitClient2 (copy), Theme (copy)
    local interactionLabel = p15.interactionLabel

    if type(interactionLabel) == "function" then
        interactionLabel = interactionLabel(p14)
    end

    local interactionObjectText = p15.interactionObjectText

    if type(interactionObjectText) == "function" then
        interactionObjectText = interactionObjectText(p14)
    end

    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t10 = {
        AutoLocalize = true,
        RequiresLineOfSight = false,
        Name = p15.interactionTag,
        ObjectText = interactionObjectText,
        ActionText = interactionLabel,
        ClickablePrompt = p15.clickablePrompt,
        KeyboardKeyCode = p15.KeyCode
    }
    local holdDuration

    if p15.instantActivation then
        holdDuration = 0
    else
        holdDuration = p15.holdDuration

        if holdDuration == nil then
            holdDuration = Theme.promptHoldDuration
        end
    end

    t10.HoldDuration = holdDuration
    t10.Parent = p14
    t10.MaxActivationDistance = p15.maxActivationDistance

    local v11 = ProximityPromptController:createProximityPrompt(t10)

    v11.Triggered:Connect(function(p16) -- line: 193
        -- upvalues: p13 (copy), p14 (copy), p15 (copy), v11 (copy)
        local function v12() -- line: 194
            -- upvalues: p13 (copy), p14 (copy), p15 (copy)
            p13:removePrompt(p14, p15.interactionTag)
        end

        p15.onInteracted(p16, p14, v11, v12)

        if p15.removePromptOnInteract then
            p13:removePrompt(p14, p15.interactionTag)
        end
    end)

    if p15.promptButtonHoldBegan ~= nil then
        v11.PromptButtonHoldBegan:Connect(function(p17) -- line: 203
            -- upvalues: p14 (copy), p15 (copy), v11 (copy)
            local promptButtonHoldBegan = p15.promptButtonHoldBegan

            if promptButtonHoldBegan ~= nil then
                promptButtonHoldBegan(p17, p14, v11)
            end
        end)
    end

    if p15.promptButtonHoldEnded ~= nil then
        v11.PromptButtonHoldBegan:Connect(function(p18) -- line: 211
            -- upvalues: p14 (copy), p15 (copy), v11 (copy)
            local promptButtonHoldEnded = p15.promptButtonHoldEnded

            if promptButtonHoldEnded ~= nil then
                promptButtonHoldEnded(p18, p14, v11)
            end
        end)
    end

    local v13 = p13.proximityPrompts[p15.interactionTag] or {}
    local proximityPrompts = p13.proximityPrompts
    local interactionTag = p15.interactionTag
    local t11 = {}
    local v14 = #t11
    local v15 = #v13

    table.move(v13, 1, v15, v14 + 1, t11)
    t11[v14 + v15 + 1] = v11
    proximityPrompts[interactionTag] = t11
    p13.onPromptCreated:Fire(v11, p15.interactionTag)

    return v11
end

function self3.removePrompt(p19, p20, p21) -- line: 241
    -- upvalues: CollectionService (copy)
    local v16 = p19.proximityPrompts[p21]

    if not v16 then
        return false
    end

    local n1 = 0
    local v17 = false
    local v18

    while true do
        if v17 then
            n1 += 1
        else
            v17 = true
        end

        if n1 < #v16 then
            if v16[n1 + 1].Parent == p20 then
                v18 = v16[n1 + 1]
                break
            end

            continue
        end

        v18 = nil
        break
    end

    if not v18 then
        return false
    end

    table.remove(v16, n1 + 1)
    v18:Destroy()
    CollectionService:RemoveTag(p20, p21)

    return true
end

return {
    InteractionPriority = self,
    InteractionCategory = self2,
    InteractionRegistryController = KnitClient.CreateController(self3.new())
}
