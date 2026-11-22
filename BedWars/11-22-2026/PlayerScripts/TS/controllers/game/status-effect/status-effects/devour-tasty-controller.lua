-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil = out.AnimationUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local DevourStatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "effects", "devour-status-effect-util").DevourStatusEffectUtil
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "DevourTastyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DevourController"
    p1.maidMap = {}
    p1.speedMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: AnimationUtil (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), InteractionCategory (copy), InteractionPriority (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default (copy), DevourStatusEffectUtil (copy), StatusEffectMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectChanged:connect(function(p3) -- line: 50
        -- upvalues: p2 (copy), KnitClient (copy), DevourStatusEffectUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3.statusEffect ~= StatusEffectType.TASTY then
            return nil
        end

        local v4 = StatusEffectUtil:getActive(p3.entityInstance, p3.statusEffect)

        if not v4 or v4.stacks <= 0 then
            return nil
        end

        local v5 = p2.maidMap[p3.entityInstance]

        if v5 ~= nil then
            v5 = v5.effectPart
        end

        if not v5 then
            return nil
        end

        local v6 = DevourStatusEffectUtil.DEVOUR_STATUS_STACKS_SCALING_FUNCTION(v4.stacks)
        local _, Beam = v5.Trail, v5.Beam

        Beam.Enabled = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() ~= 0
        Beam.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1 - v6 / DevourStatusEffectUtil.MAX_STACKS),
            NumberSequenceKeypoint.new(0.9, 0.5),
            NumberSequenceKeypoint.new(1, 1)
        })
        Beam.TextureSpeed = 0.25 * v6 / DevourStatusEffectUtil.MAX_STACKS
        Beam:SetAttribute("FirstPersonVisible", false)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 83
        -- upvalues: p2 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.TASTY then
            return nil
        end

        local PrimaryPart = p4.entityInstance.PrimaryPart

        if not PrimaryPart or p2.maidMap[p4.entityInstance] ~= nil then
            return nil
        end

        local v7 = Maid.new()
        local clone = ReplicatedStorage.Assets.Effects.TastyStatusEffect:Clone()

        clone.CFrame = PrimaryPart.CFrame
        clone.Parent = PrimaryPart

        local v8 = make("WeldConstraint", {
            Parent = clone,
            Part0 = PrimaryPart,
            Part1 = clone
        })

        v7:GiveTask(clone)
        v7:GiveTask(v8)
        p2.maidMap[p4.entityInstance] = {
            effectPart = clone,
            maid = v7
        }
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 115
        -- upvalues: p2 (copy), KnitClient2 (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.DEVOURER_SPEED then
            p2.speedMaid:DoCleaning()
        elseif p5.statusEffect == StatusEffectType.TASTY then
            local v9 = p2.maidMap[p5.entityInstance]

            if not v9 then
                return nil
            end

            task.delay(1, function() -- line: 125
                -- upvalues: p5 (copy), v9 (copy), p2 (copy)
                v9.maid:DoCleaning()
                p2.maidMap[p5.entityInstance] = nil
            end)

            local v10 = p5.entityInstance:FindFirstChild("Devour Stacks")

            if v10 then
                v10:Destroy()
            end

            KnitClient2.Controllers.InteractionRegistryController:removePrompt(p5.entityInstance, "Devour")
        end
    end)
    default.Client:Get("DevourerSpeed"):Connect(function(p6) -- line: 138
        -- upvalues: p2 (copy), KnitClient (copy)
        p2.speedMaid:DoCleaning()
        p2.speedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = p6.speedMultiplier
        }))
    end)
    default.Client:Get("DevourStacked"):Connect(function(p7) -- line: 144
        -- upvalues: make (copy), CollectionService (copy), Players (copy), EntityUtil (copy), DevourStatusEffectUtil (copy), StatusEffectMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7.entity)

        if not PlayerFromCharacter or PlayerFromCharacter == Players.LocalPlayer then
            return nil
        end

        local v11 = EntityUtil:getLocalPlayerEntity()
        local v12 = EntityUtil:getEntity(p7.entity)

        if v11 and v12 and not v11:canAttack(v12) then
            return nil
        end

        local v13 = p7.entity:FindFirstChild("Devour Stacks")
        local v14 = StatusEffectUtil:getStacks(p7.entity, StatusEffectType.TASTY)
        local image = StatusEffectMeta[StatusEffectType.TASTY].image

        if DevourStatusEffectUtil.SHOULD_DEVOUR(v14) then
            CollectionService:AddTag(p7.entity, "Devour")
            image = StatusEffectMeta[StatusEffectType.DEVOURER_SPEED].image
        end

        if v13 then
            local ImageLabel = v13:FindFirstChildWhichIsA("ImageLabel")

            if ImageLabel then
                ImageLabel.Image = image
            end
        else
            make("BillboardGui", {
                Name = "Devour Stacks",
                AlwaysOnTop = true,
                MaxDistance = 100,
                StudsOffset = Vector3.new(-1.5, 7, 0),
                Parent = p7.entity,
                Adornee = p7.entity.Head,
                Size = UDim2.fromScale(1, 1),
                Children = {
                    make("ImageLabel", {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = image,
                        Size = UDim2.fromScale(3, 3),
                        ScaleType = Enum.ScaleType.Fit
                    })
                }
            })
        end
    end)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Devour",
        interactionTag = "Devour",
        instantActivation = true,
        maxActivationDistance = 10,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p8, p9, _) -- onInteracted | line: 194
            -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default (copy), StatusEffectType (copy), StatusEffectUtil (copy)
            if not p9:IsA("Model") or not Players:GetPlayerFromCharacter(p9) then
                return nil
            end

            local v15 = EntityUtil:getEntity(p8)

            if v15 ~= nil then
                v15 = v15:getInstance()
            end

            if v15 and StatusEffectUtil:isActive(v15, StatusEffectType.GROUNDED) or v15 and StatusEffectUtil:isActive(v15, StatusEffectType.FROSTED) or not default.Client:Get("DevourAction"):CallServer({
                devourer = Players.LocalPlayer,
                devouredEntity = p9
            }) then
                return nil
            end

            local v16 = p9:FindFirstChild("Devour Stacks")

            if v16 then
                v16:Destroy()
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            local PrimaryPart = p9.PrimaryPart

            if Character and PrimaryPart then
                Character.CFrame = CFrame.lookAt(Character.Position, PrimaryPart.Position)
            end

            AnimationUtil:playAnimation(p8, GameAnimationUtil:getAssetId(AnimationType.DEVOUR_ACTION))
        end
    })
    KnitClient.Controllers.CombatController:onEntityDeath(function(p11) -- line: 235
        -- upvalues: KnitClient2 (copy)
        local v17 = p11.entityInstance:FindFirstChild("Devour Stacks")

        if v17 then
            v17:Destroy()
        end

        KnitClient2.Controllers.InteractionRegistryController:removePrompt(p11.entityInstance, "Devour")
    end)
end

KnitClient.CreateController(self.new())

return nil
