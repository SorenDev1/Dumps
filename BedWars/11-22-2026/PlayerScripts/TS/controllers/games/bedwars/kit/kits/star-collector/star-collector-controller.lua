-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "StarCollectorController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "StarCollectorController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 41
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.STARS }
end

function self.pickDisplayModel(p4, p5, _) -- line: 44
    -- upvalues: default (copy), ReplicatedStorage (copy), InteractionCategory (copy), InteractionPriority (copy)
    local v4 = p4:getRandomStar()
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

    local v7 = v6:WaitForChild(v4, 10)

    if v7 then
        return {
            repStorageModel = v7,
            collectionTag = p5,
            proximityPrompt = {
                interactionLabel = "Collect",
                interactionObjectText = function(p7) -- interactionObjectText | line: 65
                    return string.gsub(p7.Name, "Star", "") .. " Star"
                end,
                category = InteractionCategory.ABILITY,
                priority = InteractionPriority.ABILITY
            }
        }
    end

    default.Warn("Timed out waiting for " .. v6:GetFullName() .. "." .. v4)

    return nil
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 75
end

function self.onCreatedEntity(_, _, _, p16) -- line: 77
    -- upvalues: RuntimeLib (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    p16:PivotTo(CFrame.new(p16:GetPrimaryPartCFrame().Position + Vector3.new(0, 3, 0)) * CFrame.Angles(0, math.random(0, 3) / 2 * 3.141592653589793, 0))
    AudioManager:playAudio(GameSound.STAR_IDLE, {
        looped = true,
        parent = p16.PrimaryPart,
        position = p16.PrimaryPart.Position
    })

    local AnimationController = p16:FindFirstChildWhichIsA("AnimationController")

    if AnimationController ~= nil then
        AnimationController = AnimationController:WaitForChild("Animator", 5)
    end

    if not AnimationController then
        return
    end

    GameAnimationUtil:playAnimation(AnimationController, AnimationType.STAR_IDLE)
    task.spawn(function() -- line: 95
        -- upvalues: p16 (copy), AnimationController (ref), RuntimeLib (copy), AnimationType (copy), GameAnimationUtil (copy)
        while RuntimeLib.Promise.delay(math.random(15, 25)):await() and p16.Parent do
            GameAnimationUtil:playAnimation(AnimationController, AnimationType.STAR_RANDOM_SPIN)
        end
    end)
end

function self.collectEntity(_, p18, p19, p20) -- line: 102
    -- upvalues: AudioManager (copy), Players (copy), default2 (copy), GameSound (copy)
    if p18 == Players.LocalPlayer then
        AudioManager:playAudio(GameSound.STAR_PICKUP)
        default2.Client:Get("CollectCollectableEntity"):SendToServer({
            id = p19:GetAttribute("Id"),
            collectableName = p20
        })
    end
end

function self.getRandomStar(_) -- line: 111
    -- upvalues: RandomUtil (copy)
    local t4 = {
        "VitalityStar",
        "CritStar"
    }

    return RandomUtil.fromList(unpack(t4))
end

KnitClient.CreateController(self.new())

return nil
