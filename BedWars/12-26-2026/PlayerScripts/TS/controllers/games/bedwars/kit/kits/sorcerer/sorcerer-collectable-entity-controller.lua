-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SorcererCollectableEntityController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "SorcererCollectableEntityController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 33
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.ALCHEMY_CRYSTAL }
end

function self.pickDisplayModel(_, p5, _) -- line: 36
    -- upvalues: DeviceUtil (copy), default (copy), ReplicatedStorage (copy), InteractionCategory (copy), InteractionPriority (copy)
    local v4 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v4 then
        default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

        return nil
    end

    local v5 = v4:WaitForChild("Misc", 3)

    if not v5 then
        default.Warn("Timed out waiting for " .. v4:GetFullName() .. ".Misc")

        return nil
    end

    local v6 = v5:WaitForChild("AlchemyCrystal", 3)

    if v6 then
        return {
            repStorageModel = v6,
            collectionTag = p5,
            proximityPrompt = {
                holdDuration = 1,
                maxActivationDistance = 8,
                interactionLabel = "Collect",
                interactionObjectText = function(_) -- interactionObjectText | line: 56
                    return "Alchemy Crystal"
                end,
                clickablePrompt = DeviceUtil.isMobileControls(),
                priority = InteractionPriority.ABILITY,
                category = InteractionCategory.ABILITY
            }
        }
    end

    default.Warn("Timed out waiting for " .. v5:GetFullName() .. ".AlchemyCrystal")

    return nil
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 68
    return nil
end

function self.onCreatedEntity(_, _, _, p16) -- line: 71
    p16:PivotTo(CFrame.new(p16:GetPrimaryPartCFrame().Position + Vector3.new(0, 0, 0)))

    return nil
end

KnitClient.CreateController(self.new())

return nil
