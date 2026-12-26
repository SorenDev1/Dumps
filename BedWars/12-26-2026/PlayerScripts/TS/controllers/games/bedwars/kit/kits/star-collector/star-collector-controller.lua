-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, RandomUtil = out.AudioManager, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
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
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), InteractionCategory (copy), InteractionPriority (copy), BedwarsKitSkinMeta (copy)
    local v4 = p4:getRandomStar()
    local v6 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)]
    local t4 = {
        crit = ReplicatedStorage.Assets.Misc.CritStar,
        vitality = ReplicatedStorage.Assets.Misc.VitalityStar
    }

    if v6.starCollector then
        if v6.starCollector.critStarModel then
            t4.crit = v6.starCollector.critStarModel
        end

        if v6.starCollector.vitalityStarModel then
            t4.vitality = v6.starCollector.vitalityStarModel
        end
    end

    return {
        repStorageModel = if v4 == "VitalityStar" then t4.vitality else t4.crit,
        collectionTag = p5,
        proximityPrompt = {
            interactionLabel = "Collect",
            interactionObjectText = function(p7) -- interactionObjectText | line: 65
                return string.gsub(p7.Name, "Star", "") .. " Star"
            end,
            category = InteractionCategory.ABILITY,
            priority = InteractionPriority.ABILITY
        },
        customModelName = v4
    }
end

function self.onWillRemoveEntity(_, _, _, _, _) -- line: 76
end

function self.onCreatedEntity(_, _, _, p16) -- line: 78
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    p16:PivotTo(CFrame.new(p16:GetPrimaryPartCFrame().Position + Vector3.new(0, 3, 0)) * CFrame.Angles(0, math.random(0, 3) / 2 * 3.141592653589793, 0))

    local STAR_IDLE = GameSound.STAR_IDLE
    local starCollector = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].starCollector

    if starCollector ~= nil then
        starCollector = starCollector.starIdleSound
    end

    if starCollector ~= "" then
        STAR_IDLE = starCollector or STAR_IDLE
    end

    AudioManager:playAudio(STAR_IDLE, {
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
    task.spawn(function() -- line: 106
        -- upvalues: p16 (copy), AnimationController (ref), RuntimeLib (copy), AnimationType (copy), GameAnimationUtil (copy)
        while RuntimeLib.Promise.delay(math.random(15, 25)):await() and p16.Parent do
            GameAnimationUtil:playAnimation(AnimationController, AnimationType.STAR_RANDOM_SPIN)
        end
    end)
end

function self.collectEntity(_, p18, p19, p20) -- line: 113
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), default (copy), GameSound (copy)
    if p18 ~= Players.LocalPlayer then
        return
    end

    local STAR_PICKUP = GameSound.STAR_PICKUP
    local starCollector = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].starCollector

    if starCollector ~= nil then
        starCollector = starCollector.starCollectSound
    end

    if starCollector ~= "" then
        STAR_PICKUP = starCollector or STAR_PICKUP
    end

    AudioManager:playAudio(STAR_PICKUP)
    default.Client:Get("CollectCollectableEntity"):SendToServer({
        id = p19:GetAttribute("Id"),
        collectableName = p20
    })
end

function self.getRandomStar(_) -- line: 132
    -- upvalues: RandomUtil (copy)
    local t5 = {
        "VitalityStar",
        "CritStar"
    }

    return RandomUtil.fromList(unpack(t5))
end

KnitClient.CreateController(self.new())

return nil
