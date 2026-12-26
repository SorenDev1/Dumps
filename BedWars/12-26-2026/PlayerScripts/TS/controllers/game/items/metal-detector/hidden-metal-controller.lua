-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, ExpireList, GameQueryUtil, AudioManager = out.DeviceUtil, out.ExpireList, out.GameQueryUtil, out.AudioManager
local WatchCharacterAnimation, WatchCollectionTag = out.WatchCharacterAnimation, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "base-kit-controller").BaseKitController
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "HiddenMetalController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: ExpireList (copy), BaseKitController (copy), BedwarsKit (copy)
    BaseKitController.constructor(p1, BedwarsKit.METAL_DETECTOR)
    p1.Name = "HiddenMetalController"
    p1.animationPlayingCooldowns = ExpireList.new(2)
end

function self.onKitLocalActivated(p2, p3) -- line: 47
    -- upvalues: DeviceUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), CollectableEntityType (copy), default (copy), GameSound (copy)
    default.Client:OnEvent("CollectableEntitySpawn", function(p4) -- line: 48
        -- upvalues: p2 (copy), CollectableEntityType (copy)
        if p4.entityType ~= CollectableEntityType.HIDDEN_METAL then
            return nil
        end

        p2:createLocalModel({
            id = p4.id,
            origin = p4.position
        })
    end)
    default.Client:OnEvent("CollectableEntityRemoved", function(p5) -- line: 57
        -- upvalues: CollectionService (copy)
        local v4

        for v5, v6 in (CollectionService:GetTagged("hidden-metal")) do
            local _ = v5 - 1

            if v6:GetAttribute("Id") == p5.id == true then
                v4 = v6
                break
            end

            v4 = nil
        end

        if v4 ~= nil then
            v4:Destroy()
        end
    end)
    p3:GiveTask(WatchCollectionTag("hidden-metal", function(p6) -- line: 78
        -- upvalues: CollectionService (copy)
        CollectionService:AddTag(p6, "hidden-metal-prompt")
    end))
    p3:GiveTask(KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Collect",
        interactionTag = "hidden-metal-prompt",
        holdDuration = 1,
        maxActivationDistance = 8,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p7, p8, _) -- onInteracted | line: 90
            -- upvalues: AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
            local Id = p8:GetAttribute("Id")

            if Id == nil then
                return nil
            end

            GameAnimationUtil:playAnimation(p7, AnimationType.SHOVEL_DIG)
            AudioManager:playAudio(GameSound.SNAP_TRAP_CONSUME_MARK)
            default.Client:Get("CollectCollectableEntity"):SendToServer({
                id = Id
            })
        end
    }))
end

function self.onKitLocalDeactivated(_) -- line: 103
end

function self.onKitReplicationActivated(p11, p12) -- line: 105
    -- upvalues: WatchCharacterAnimation (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), WeldUtil (copy)
    p12:GiveTask(WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.SHOVEL_DIG) }, function(p13, p14) -- line: 106
        -- upvalues: p11 (copy), Players (copy), ReplicatedStorage (copy), WeldUtil (copy)
        local Character = p13.Character

        if not Character or p11.animationPlayingCooldowns:has(p13.UserId) and p13.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        p11.animationPlayingCooldowns:add(p13.UserId)

        local clone = ReplicatedStorage.Assets.Effects.Shovel:Clone()

        clone.Parent = Character
        WeldUtil:weldCharacterAccessories(Character)

        local metal_detector = Character:FindFirstChild("metal_detector")

        if metal_detector then
            for _, child in metal_detector:GetChildren() do
                if child:IsA("BasePart") then
                    child.Transparency = 1
                end
            end
        end

        p14.Stopped:Connect(function() -- line: 126
            -- upvalues: p14 (copy), clone (copy)
            clone:Destroy()
            p14:Destroy()
        end)
        p14.Destroying:Connect(function() -- line: 130
            -- upvalues: clone (copy), metal_detector (copy)
            clone:Destroy()

            if metal_detector then
                for _, child in metal_detector:GetChildren() do
                    if child:IsA("BasePart") then
                        child.Transparency = 0
                    end
                end
            end
        end)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 142
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 144
end

function self.onAbilityUsed(_, _, _) -- line: 146
end

function self.KnitStart(p22) -- line: 148
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p22)
end

function self.createLocalModel(_, p24) -- line: 151
    -- upvalues: GameQueryUtil (copy), make (copy), CollectionService (copy), Workspace (copy)
    local v7 = make("Model", {})

    v7.PrimaryPart = make("Part", {
        Anchored = true,
        CanCollide = false,
        Transparency = 1,
        Parent = v7
    })
    v7.Parent = Workspace
    v7:PivotTo(CFrame.new(p24.origin))
    v7:SetAttribute("Id", p24.id)

    for _, descendant in v7:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    CollectionService:AddTag(v7, "hidden-metal")

    return v7
end

KnitClient.CreateController(self.new())

return nil
