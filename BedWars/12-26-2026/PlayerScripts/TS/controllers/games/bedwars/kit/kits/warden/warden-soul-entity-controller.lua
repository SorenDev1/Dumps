-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "JailorController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "JailorController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 32
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.JAILOR_SOUL }
end

function self.pickDisplayModel(_, p5, p6) -- line: 35
    -- upvalues: default (copy), ReplicatedStorage (copy), InteractionCategory (copy), InteractionPriority (copy)
    local v4

    if p6 then
        v4 = p6
    else
        local v5 = ReplicatedStorage:WaitForChild("Assets", 10)

        if not v5 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

            return nil
        end

        local v6 = v5:WaitForChild("Misc", 3)

        if not v6 then
            default.Warn("Timed out waiting for " .. v5:GetFullName() .. ".Misc")

            return nil
        end

        local v7 = v6:WaitForChild("JailorSoul", 3)

        if not v7 then
            default.Warn("Timed out waiting for " .. v6:GetFullName() .. ".JailorSoul")

            return nil
        end

        v4 = v7:Clone()
    end

    return {
        repStorageModel = v4,
        collectionTag = p5,
        proximityPrompt = {
            interactionObjectText = "Soul",
            interactionLabel = "Imprison",
            maxActivationDistance = 14,
            priority = InteractionPriority.ABILITY,
            category = InteractionCategory.ABILITY
        }
    }
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 67
end

function self.onCreatedEntity(_, _, _, _) -- line: 69
end

KnitClient.CreateController(self.new())

return nil
