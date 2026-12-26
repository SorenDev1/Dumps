-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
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
    __tostring = function() -- __tostring | line: 29
        return "GhostController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 39
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1, ...)
    p1.Name = "GhostController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 45
        -- upvalues: p2 (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p3.projectileType ~= "ghost" then
            return nil
        end

        p2:animateVoidCrown(p3.projectile)
        p3.projectile:FindFirstChildOfClass("AnimationController"):LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_SPIN)):Play(0.05)
    end)
end

function self.animateVoidCrown(_, p5) -- line: 55
    -- upvalues: RunService (copy)
    local PrimaryPart = p5.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local GhostVoidCrownJoint = PrimaryPart:FindFirstChild("GhostVoidCrownJoint")

    if not (if GhostVoidCrownJoint == nil then GhostVoidCrownJoint else GhostVoidCrownJoint:IsA("Motor6D")) then
        return nil
    end

    local master_bone = PrimaryPart:FindFirstChild("master_bone")

    if master_bone ~= nil then
        master_bone = master_bone:FindFirstChild("torso.001")

        if master_bone ~= nil then
            master_bone = master_bone:FindFirstChild("head")
        end
    end

    if not (if master_bone == nil then master_bone else master_bone:IsA("Bone")) then
        return nil
    end

    local connection = RunService.PreSimulation:Connect(function() -- line: 84
        -- upvalues: PrimaryPart (copy), GhostVoidCrownJoint (copy), master_bone (ref)
        GhostVoidCrownJoint.Transform = (PrimaryPart.CFrame * GhostVoidCrownJoint.C0):ToObjectSpace(master_bone.TransformedWorldCFrame)
    end)

    p5.Destroying:Once(function() -- line: 90
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
end

function self.validCollectableEntityTypes(_) -- line: 94
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.GHOST }
end

function self.pickDisplayModel(_, p8, _) -- line: 97
    -- upvalues: KnitClient (copy), default (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkinMeta (copy)
    local ghostCatcher = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].ghostCatcher

    if ghostCatcher ~= nil then
        ghostCatcher = ghostCatcher.ghost
    end

    if not ghostCatcher then
        local v6 = ReplicatedStorage:WaitForChild("Assets", 10)

        if not v6 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

            return nil
        end

        local v7 = v6:WaitForChild("Misc", 3)

        if not v7 then
            default.Warn("Timed out waiting for " .. v6:GetFullName() .. ".Misc")

            return nil
        end

        ghostCatcher = v7:WaitForChild("Ghost", 3)

        if not ghostCatcher then
            default.Warn("Timed out waiting for " .. v7:GetFullName() .. ".Ghost")

            return nil
        end
    end

    return {
        repStorageModel = ghostCatcher,
        collectionTag = p8
    }
end

function self.onWillRemoveEntity(_, _, p12, p13, p14) -- line: 126
    -- upvalues: KnitClient (copy), InQuad (copy), CollectionService (copy), Players (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
    CollectionService:RemoveTag(p14, p12)

    local v8 = if p13 == Players.LocalPlayer then KnitClient.Controllers.VacuumController:beginGhostCapture() else nil
    local v9 = if p13 == nil then p13 else p13.Character
    local Pivot = p14:GetPivot()

    if p13 then
        local track = p14:FindFirstChildOfClass("AnimationController"):LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_SPIN))

        track:Play(0.3, nil, 0.2)
        default2(1.4, InQuad, function(p15) -- line: 139
            -- upvalues: p14 (copy), v9 (copy), Pivot (copy), track (copy)
            local v10 = v9

            if v9 ~= nil then
                v10 = v9.Parent
            end

            local v11 = if v10 then v9:GetPivot() else nil

            if not v11 then
                return nil
            end

            p14:PivotTo(Pivot:Lerp(v11 * CFrame.Angles(0, 3.141592653589793, 0), p15))
            track:AdjustSpeed(0.2 + p15)
        end):Wait()
    end

    if v8 ~= nil then
        v8()
    end

    return nil
end

function self.onCreatedEntity(p16, _, _, p19) -- line: 161
    -- upvalues: RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), CollectionService (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AnimationType (copy), GameAnimationUtil (copy), GompyConstants (copy)
    p19:PivotTo(p19:GetPivot() + Vector3.new(0, 3, 0))
    p16:animateVoidCrown(p19)

    local AnimationController = p19:FindFirstChildOfClass("AnimationController")

    if AnimationController ~= nil then
        AnimationController:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GHOST_IDLE)):Play()
        task.spawn(function() -- line: 171
            -- upvalues: p19 (copy), AnimationController (copy), RuntimeLib (copy), AnimationType (copy), GameAnimationUtil (copy)
            while RuntimeLib.Promise.delay(math.random(15, 25)):await() and p19.Parent do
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
            onInteracted = function(p20, p21, _) -- onInteracted | line: 190
                -- upvalues: p16 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
                if not p16:canPickupEntity(p20, p21) then
                    return nil
                end

                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.VACUUM_GHOST_CAPTURED, {
                    looped = false
                })
                p16:collectEntity(p20, p21, p21.Name)
            end
        })
    end

    CollectionService:AddTag(p19, "GompyGhost_ProximityPrompt")

    return nil
end

function self.canPickupEntity(_, p24, _) -- line: 204
    -- upvalues: EctoplasmAmount (copy), GetAttribute (copy)
    local v12 = GetAttribute(p24, EctoplasmAmount)

    if v12 == nil then
        v12 = 0
    end

    return v12 < 100
end

KnitClient.CreateController(self.new())

return nil
