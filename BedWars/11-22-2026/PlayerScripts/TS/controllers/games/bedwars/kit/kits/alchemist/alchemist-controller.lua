-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "AlchemistController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "AlchemistController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 35
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.ALCHEMIST_INGREDIENTS }
end

function self.pickDisplayModel(p4, p5, _) -- line: 38
    -- upvalues: ReplicatedStorage (copy)
    local v3 = p4:getRandomIngredient()
    local v4 = ReplicatedStorage:WaitForChild("Assets", 10)

    if v4 then
        local v5 = v4:WaitForChild("Misc", 3)

        if v5 then
            local v6 = v5:WaitForChild(v3, 3)

            if v6 then
                return {
                    repStorageModel = v6,
                    collectionTag = p5
                }
            end
        end
    end

    return nil
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 57
    return nil
end

function self.onCreatedEntity(p12, p13, _, p15) -- line: 60
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    p15:PivotTo(CFrame.new(p15:GetPrimaryPartCFrame().Position + Vector3.new(0, -1, 0)))

    local v7 = p12:getEntityMaid(p13)

    if not v7 then
        return nil
    end

    local n1 = 0

    local function v8(p16) -- line: 69
        -- upvalues: p12 (copy), p15 (copy), n1 (ref), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character

        if not (Character and p16:IsDescendantOf(Character)) then
            return nil
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()

        if ServerTimeNow - n1 < 0.35 then
            return nil
        end

        n1 = ServerTimeNow

        if not p12:canPickupEntity(LocalPlayer, p15) then
            return nil
        end

        GameAnimationUtil:playAnimation(LocalPlayer, AnimationType.PUNCH)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
        AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)
        p12:collectEntity(LocalPlayer, p15, p15.Name)
    end

    for _, descendant in p15:GetDescendants() do
        if descendant:IsA("BasePart") then
            v7:GiveTask(descendant.Touched:Connect(v8))
        end
    end
end

function self.getRandomIngredient(_) -- line: 94
    local v9 = math.random(0, 2)

    if v9 == 0 then
        return "Flower"
    end

    if v9 == 1 then
        return "Mushrooms"
    end

    if v9 == 2 then
        return "Thorns"
    end

    return "None"
end

KnitClient.CreateController(self.new())

return nil
