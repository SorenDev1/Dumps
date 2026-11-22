-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EctoplasmAmount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").EctoplasmAmount
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GompyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "gompy", "gompy-constants").GompyConstants
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "GhostController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 38
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1, ...)
    p1.Name = "GhostController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 44
        -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
        if p3.projectileType ~= "ghost" then
            return nil
        end

        p3.projectile:FindFirstChildOfClass("AnimationController"):LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_SPIN)):Play(0.05)
    end)
end

function self.validCollectableEntityTypes(_) -- line: 53
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.GHOST }
end

function self.pickDisplayModel(_, p6, _) -- line: 56
    -- upvalues: KnitClient (copy), default (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy)
    local ghostCatcher = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].ghostCatcher

    if ghostCatcher ~= nil then
        ghostCatcher = ghostCatcher.ghost
    end

    if not ghostCatcher then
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

        ghostCatcher = v6:WaitForChild("Ghost", 3)

        if not ghostCatcher then
            default.Warn("Timed out waiting for " .. v6:GetFullName() .. ".Ghost")

            return nil
        end
    end

    return {
        repStorageModel = ghostCatcher,
        collectionTag = p6
    }
end

function self.onWillRemoveEntity(_, _, p10, p11, p12) -- line: 85
    -- upvalues: KnitClient (copy), InQuad (copy), CollectionService (copy), Players (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
    CollectionService:RemoveTag(p12, p10)

    local v7 = if p11 == Players.LocalPlayer then KnitClient.Controllers.VacuumController:beginGhostCapture() else nil
    local v8 = if p11 == nil then p11 else p11.Character
    local Pivot = p12:GetPivot()

    if p11 then
        local track = p12:FindFirstChildOfClass("AnimationController"):LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_SPIN))

        track:Play(0.3, nil, 0.2)
        default2(1.4, InQuad, function(p13) -- line: 98
            -- upvalues: p12 (copy), v8 (copy), Pivot (copy), track (copy)
            local v9 = v8

            if v8 ~= nil then
                v9 = v8.Parent
            end

            local v10 = if v9 then v8:GetPivot() else nil

            if not v10 then
                return nil
            end

            p12:PivotTo(Pivot:Lerp(v10 * CFrame.Angles(0, 3.141592653589793, 0), p13))
            track:AdjustSpeed(0.2 + p13)
        end):Wait()
    end

    if v7 ~= nil then
        v7()
    end

    return nil
end

function self.onCreatedEntity(p14, _, _, p17) -- line: 120
    -- upvalues: RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), CollectionService (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), GompyConstants (copy)
    p17:PivotTo(p17:GetPivot() + Vector3.new(0, 3, 0))

    local AnimationController = p17:FindFirstChildOfClass("AnimationController")

    if AnimationController ~= nil then
        AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_IDLE)):Play()
        task.spawn(function() -- line: 129
            -- upvalues: p17 (copy), AnimationController (copy), RuntimeLib (copy), AnimationType (copy), GameAnimationUtil (copy)
            while RuntimeLib.Promise.delay(math.random(15, 25)):await() and p17.Parent do
                AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_FLIP)):Play()
            end
        end)
    end

    if not KnitClient.Controllers.InteractionRegistryController:getInteractionDefinition("GompyGhost_ProximityPrompt") then
        KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
            interactionLabel = "Collect",
            interactionTag = "GompyGhost_ProximityPrompt",
            removePromptOnInteract = true,
            holdDuration = GompyConstants.ghostCapturePromptHoldSeconds,
            maxActivationDistance = GompyConstants.ghostCapturePromptActivationDistance,
            clickablePrompt = DeviceUtil.isMobileControls(),
            priority = InteractionPriority.OTHER,
            category = InteractionCategory.OTHER,
            onInteracted = function(p18, p19, _) -- onInteracted | line: 148
                -- upvalues: p14 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
                if not p14:canPickupEntity(p18, p19) then
                    return nil
                end

                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.VACUUM_GHOST_CAPTURED, {
                    looped = false
                })
                p14:collectEntity(p18, p19, p19.Name)
            end
        })
    end

    CollectionService:AddTag(p17, "GompyGhost_ProximityPrompt")

    return nil
end

function self.canPickupEntity(_, p22, _) -- line: 162
    -- upvalues: EctoplasmAmount (copy), GetAttribute (copy)
    local v11 = GetAttribute(p22, EctoplasmAmount)

    if v11 == nil then
        v11 = 0
    end

    return v11 < 100
end

KnitClient.CreateController(self.new())

return nil
