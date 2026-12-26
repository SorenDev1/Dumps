-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "collectable-entity", "collectable-entity-controller").CollectableEntityController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ForestEnvironmentMushroomType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").ForestEnvironmentMushroomType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ForestEnvironmentCollectibleEntityController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "ForestEnvironmentCollectibleEntityController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 34
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.FOREST_ENVIRONMENT_PLANT }
end

function self.pickDisplayModel(_, p5, p6) -- line: 37
    -- upvalues: default (copy), ReplicatedStorage (copy), InteractionCategory (copy), InteractionPriority (copy)
    local v4 = ReplicatedStorage:WaitForChild("Assets", 10)
    local v5 = p6

    if v4 then
        local v6 = v4:WaitForChild("Misc", 3)

        if v6 then
            v5 = v6:WaitForChild("SingleMushroom", 3)

            if not v5 then
                default.Warn("ForestEnvironmentCollectibleEntityController: \"SingleMushroom\" did not appear under " .. v6:GetFullName())
                v5 = p6
            end
        else
            default.Warn("ForestEnvironmentCollectibleEntityController: \"Misc\" did not appear under " .. v4:GetFullName())
        end
    else
        default.Warn("ForestEnvironmentCollectibleEntityController: \"Assets\" did not appear under " .. ReplicatedStorage:GetFullName())
    end

    if not v5 then
        default.Warn("ForestEnvironmentCollectibleEntityController: no fallback display model was provided")
        v5 = Instance.new("Model")

        local Part = Instance.new("Part")

        Part.Transparency = 1
        Part.Parent = v5
        v5.PrimaryPart = Part
    end

    return {
        repStorageModel = v5,
        collectionTag = p5,
        proximityPrompt = {
            interactionLabel = "Eat",
            interactionObjectText = function(p7) -- interactionObjectText | line: 67
                return p7.Name
            end,
            priority = InteractionPriority.ABILITY,
            category = InteractionCategory.ABILITY
        }
    }
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 76
    return nil
end

function self.onCreatedEntity(_, _, _, p16) -- line: 79
    -- upvalues: ForestEnvironmentMushroomType (copy)
    p16:PivotTo(CFrame.new(p16:GetPrimaryPartCFrame().Position + Vector3.new(0, -1.5, 0)))

    local MushroomType = p16:GetAttribute("MushroomType")

    if MushroomType ~= nil then
        local Pivot = p16:FindFirstChild("Pivot")

        if Pivot ~= nil then
            Pivot = Pivot:FindFirstChild("MushroomTop")
        end

        if Pivot then
            if MushroomType == ForestEnvironmentMushroomType.Heal then
                Pivot.Color = Color3.new(1, 0.31, 0.31)
            elseif MushroomType == ForestEnvironmentMushroomType.Shield then
                Pivot.Color = Color3.new(0.27, 0.71, 1)
            elseif MushroomType == ForestEnvironmentMushroomType.Speed then
                Pivot.Color = Color3.new(0.95, 1, 0.27)
            elseif MushroomType == ForestEnvironmentMushroomType.Dizzy then
                Pivot.Color = Color3.new(0.7, 0.16, 0.71)
            end
        end
    end

    return nil
end

function self.canPickupEntity(_, p18, p19) -- line: 113
    -- upvalues: EntityUtil (copy), ForestEnvironmentMushroomType (copy)
    local MushroomType = p19:GetAttribute("MushroomType")

    if MushroomType == nil or MushroomType ~= ForestEnvironmentMushroomType.Heal then
        return true
    end

    local v7 = EntityUtil:getEntity(p18)

    if not v7 then
        return true
    end

    if v7:isDead() then
        return false
    end

    return not (v7:getHealth() >= v7:getMaxHealth())
end

KnitClient.CreateController(self.new())

return nil
