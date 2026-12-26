-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalloonUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balloon", "balloon-util").BalloonUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local MountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").MountMeta
local PetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-meta").PetMeta
local VehicleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-meta").VehicleMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "LobbyGadgetPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyGadgetPreviewController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewLobbyGadget(p3, p4, p5, p6) -- line: 43
    -- upvalues: KnitClient (copy), Maid (copy), AnimationType (copy), GameAnimationUtil (copy), ArmorSlot (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy)
    local v3 = Maid.new()
    local v4 = LobbyGadgetMeta[p4]
    local LockerPreviewController = KnitClient.Controllers.LockerPreviewController
    local preview = v4.preview

    if preview ~= nil then
        preview = preview.customAngle
    end

    if preview == nil then
        preview = CFrame.Angles(0, 4.101523742186674, 0)
    end

    LockerPreviewController:setPreviewAngle(preview)

    if p6 ~= nil then
        p6:unequipArmorSlot(ArmorSlot.HELMET)
    end

    if p6 ~= nil then
        p6:unequipArmorSlot(ArmorSlot.CHESTPLATE)
    end

    if p6 ~= nil then
        p6:unequipArmorSlot(ArmorSlot.BOOTS)
    end

    if p6 ~= nil then
        p6:unequipItemInHand()
    end

    if p6 ~= nil then
        p6:unequipBackpackSlot()
    end

    local HumanoidRootPart = p5:FindFirstChild("HumanoidRootPart")

    if p5 ~= nil then
        p5:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
    end

    v3:GiveTask(function() -- line: 83
        -- upvalues: p5 (copy), KnitClient (copy)
        local v5 = p5

        if p5 ~= nil then
            v5 = p5:PivotTo(KnitClient.Controllers.LockerPreviewController:getBackstageWorldPosition())
        end

        return v5
    end)

    local idle = GameAnimationUtil:getAnimationFromCharacter(p5, "idle")

    if idle then
        p5.Humanoid.Animator:LoadAnimation(idle):Play()
    end

    if v4.items and not v4.vehicle then
        v3:GiveTask(p3:previewLobbyGadgetItem(p5, p6, v4))
    end

    if v4.pet then
        v3:GiveTask(p3:previewLobbyGadgetPet(v4.pet, p5))
    end

    if v4.mount then
        v3:GiveTask(p3:previewLobbyGadgetMount(v4.mount, p5))
    end

    if v4.vehicle then
        v3:GiveTask(p3:previewLobbyGadgetVehicle(v4.vehicle, p5, HumanoidRootPart))
    end

    if p4 == LobbyGadgetType.ANGEL_WINGS then
        HumanoidRootPart.Anchored = false

        local v6 = KnitClient.Controllers.AngelWingsBackpackController:getAngelWingType()

        KnitClient.Controllers.AngelWingsBackpackController:equipCharacter(p5, v6, true):andThen(function(p7) -- line: 116
            -- upvalues: v3 (copy), HumanoidRootPart (copy)
            v3:GiveTask(p7)
            v3:GiveTask(function() -- line: 118
                -- upvalues: HumanoidRootPart (copy)
                HumanoidRootPart.Anchored = true

                return HumanoidRootPart.Anchored
            end)
        end)
    elseif p4 == LobbyGadgetType.CLOAK then
        v3:GiveTask(KnitClient.Controllers.CloakLobbyGadgetController:equipCharacter(p5))
    elseif p4 == LobbyGadgetType.POGO_STICK then
        local v7 = GameAnimationUtil:playAnimation(p5, AnimationType.POGO_STICK_MOUNT, {
            looped = true
        })

        if v7 then
            v7.Priority = Enum.AnimationPriority.Action4
        end

        if v7 ~= nil then
            v7:GetMarkerReachedSignal("Pause"):Once(function() -- line: 134
                -- upvalues: v7 (copy)
                return v7:AdjustSpeed(0)
            end)
        end

        v3:GiveTask(function() -- line: 138
            -- upvalues: v7 (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)

        local Humanoid = p5.Humanoid

        if Humanoid then
            v3:GiveTask(function() -- line: 151
                -- upvalues: Humanoid (copy)
                Humanoid.HipHeight -= 1.3
            end)
            Humanoid.HipHeight += 1.3

            return v3
        end
    elseif p4 == LobbyGadgetType.VIP_HOVER_BOARD then
        v3:GiveTask(KnitClient.Controllers.VipHoverboardController:mountHoverboard(p5))
    end

    return v3
end

function self.setIdleAnimation(_, p9, p10, p11) -- line: 161
    -- upvalues: GameAnimationUtil (copy)
    local v8 = GameAnimationUtil:playAnimation(p10, p9, {
        looped = true
    })

    p11:GiveTask(function() -- line: 165
        -- upvalues: v8 (copy)
        local v9 = v8

        if v8 ~= nil then
            v9 = v8:Stop()
        end

        return v9
    end)
end

function self.previewLobbyGadgetItem(p12, p13, p14, p15) -- line: 173
    -- upvalues: KnitClient (copy), Maid (copy), BalloonUtil (copy), getItemMeta (copy), ItemUtil (copy)
    local v10 = Maid.new()

    local function v11(p16) -- line: 175
        -- upvalues: p12 (copy), p13 (copy), p14 (copy), p15 (copy), v10 (copy), KnitClient (copy), BalloonUtil (copy), getItemMeta (copy), ItemUtil (copy)
        local v12 = getItemMeta(p16)
        local v13 = ItemUtil.createItemInstance(p16)

        if v12.armor then
            if p14 ~= nil then
                p14:equipArmorItem(v13, v12.armor.slot)
            end
        else
            local preview = p15.preview

            if preview ~= nil then
                preview = preview.hideItemInHand
            end

            if not preview and p14 ~= nil then
                p14:equipItem(v13)
            end
        end

        local preview = p15.preview

        if preview ~= nil then
            preview = preview.disableIdleAnimation
        end

        if not preview then
            local preview = p15.preview

            if preview ~= nil then
                preview = preview.idleAnimation
            end

            if preview ~= 0 and preview == preview and preview then
                p12:setIdleAnimation(p15.preview.idleAnimation, p13, v10)
            else
                local sword = v12.sword

                if sword ~= nil then
                    sword = sword.idleAnimation
                end

                if sword ~= 0 and sword == sword and sword then
                    p12:setIdleAnimation(v12.sword.idleAnimation, p13, v10)
                end

                local thirdPerson = v12.thirdPerson

                if thirdPerson ~= nil then
                    thirdPerson = thirdPerson.holdAnimation
                end

                if thirdPerson ~= 0 and thirdPerson == thirdPerson and thirdPerson then
                    p12:setIdleAnimation(v12.thirdPerson.holdAnimation, p13, v10)
                end

                local projectileSource = v12.projectileSource

                if projectileSource ~= nil then
                    projectileSource = projectileSource.thirdPerson

                    if projectileSource ~= nil then
                        projectileSource = projectileSource.aimAnimation
                    end
                end

                local v14, projectileSource2

                if projectileSource ~= 0 and projectileSource == projectileSource and projectileSource then
                    v14 = p12
                    projectileSource2 = v12.projectileSource

                    if projectileSource2 ~= nil then
                        projectileSource2 = projectileSource2.thirdPerson

                        if projectileSource2 ~= nil then
                            projectileSource2 = projectileSource2.aimAnimation
                        end
                    end

                    v14:setIdleAnimation(projectileSource2, p13, v10)
                end
            end
        end

        if v12.balloon then
            local n1 = 0
            local v15 = false

            while true do
                if v15 then
                    n1 += 1
                else
                    v15 = true
                end

                if n1 < BalloonUtil.MAX_INFLATED_BALLOONS then
                    v10:GiveTask((KnitClient.Controllers.BalloonController:inflateBalloonFromCharacter(p13)))
                    continue
                end

                break
            end
        end
    end

    local preview = p15.preview

    if preview ~= nil then
        preview = preview.featuredItem
    end

    if preview then
        v11(p15.preview.featuredItem)
    elseif p15.items then
        for _, v17 in p15.items do
            v11(v17.itemType)
        end
    end

    return v10
end

function self.previewLobbyGadgetPet(_, p18, p19) -- line: 273
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Maid (copy), Workspace (copy), GameAnimationUtil (copy), PetMeta (copy)
    local v18 = Maid.new()

    p19:PivotTo(p19:GetPivot() + Vector3.new(1.5, 0, -1.5))

    local v19 = PetMeta[p18]
    local clone = v19.model:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))

    local scaleMultiplier = v19.scaleMultiplier

    if scaleMultiplier ~= 0 and scaleMultiplier == scaleMultiplier and scaleMultiplier then
        clone:ScaleTo(v19.scaleMultiplier * clone:GetScale())
    end

    if clone.PrimaryPart then
        clone.PrimaryPart.Anchored = true
    end

    v18:GiveTask(clone)

    local v20 = -p19.Humanoid.HipHeight - clone:GetExtentsSize().Y / 2
    local heightOffset = v19.heightOffset

    if heightOffset == nil then
        heightOffset = 0
    end

    local v21 = v20 + heightOffset
    local spawnHeightOffset = v19.spawnHeightOffset

    if spawnHeightOffset == nil then
        spawnHeightOffset = 0
    end

    local v22 = CFrame.new(-3, v21 + spawnHeightOffset, 3)

    clone:PivotTo(p19:GetPivot() * v22)

    local v23 = clone:FindFirstChildWhichIsA("Animator", true)

    if v23 then
        local v24 = AnimationUtil:playAnimation(v23, GameAnimationUtil:getAssetId(v19.animations.idle), {
            looped = true
        })

        v18:GiveTask(KnitClient.Controllers.PetController:setupPetPassiveAnims(v19, v23, function() -- line: 309
            -- upvalues: v24 (copy)
            return {
                idle = v24
            }
        end))
    end

    return v18
end

function self.previewLobbyGadgetMount(_, p21, p22) -- line: 317
    -- upvalues: KnitClient (copy), Maid (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), MountMeta (copy)
    local v25 = Maid.new()
    local v26 = MountMeta[p21]
    local v27 = KnitClient.Controllers.MountController:weldMountToCharacter(p21, p22)
    local track = p22.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SIT_ON_DODO_BIRD))

    track.Priority = Enum.AnimationPriority.Movement
    track:Play()
    v25:GiveTask(function() -- line: 324
        -- upvalues: p22 (copy), v26 (copy), v27 (copy), track (copy)
        local v28

        if p22 then
            local v29 = v27

            if v27 ~= nil then
                v29 = v27.PrimaryPart
            end

            v28 = v29
        else
            v28 = p22
        end

        if v28 then
            local mountHipYOffset = v26.mountHipYOffset

            if mountHipYOffset == nil then
                mountHipYOffset = v27.PrimaryPart.Size.Y / 2 - 0.1
            end

            p22.Humanoid.HipHeight -= mountHipYOffset
        end

        if v27 ~= nil then
            v27:Destroy()
        end

        track:Stop()
    end)

    if v27 then
        v25:GiveTask((RunService.Stepped:Connect(function() -- line: 347
            -- upvalues: p22 (copy), v26 (copy), v27 (copy), KnitClient (copy)
            if p22 then
                KnitClient.Controllers.MountSittingController:performStep(v27, v26, p22)
            end
        end)))
        KnitClient.Controllers.MountAnimationController:playAnimationInMount(v27, v26.animations.idle, 1, true)
    end

    return v25
end

function self.previewLobbyGadgetVehicle(_, p24, p25, p26) -- line: 357
    -- upvalues: KnitClient (copy), Maid (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), VehicleMeta (copy)
    local v30 = Maid.new()
    local v31 = VehicleMeta[p24]
    local v32 = KnitClient.Controllers.VehicleController:getVehicleModel(p24)

    p26.Anchored = false
    v30:GiveTask(function() -- line: 362
        -- upvalues: p26 (copy)
        p26.Anchored = true

        return p26.Anchored
    end)

    if v32 then
        v32.Parent = Workspace
        v32:PivotTo(p25:GetPivot())

        if v32.PrimaryPart then
            v32.PrimaryPart.Anchored = true
        end

        v30:GiveTask(v32)

        local Driver = v32:FindFirstChild("Driver")

        p25:PivotTo(Driver:GetPivot())

        local Animator = p25.Humanoid.Animator
        local sitAnimation = v31.sitAnimation

        if sitAnimation == nil then
            sitAnimation = AnimationType.SIT_ON_DODO_BIRD
        end

        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(sitAnimation))

        track.Priority = Enum.AnimationPriority.Movement
        track:Play()
        v30:GiveTask(function() -- line: 384
            -- upvalues: track (copy)
            return track:Stop()
        end)

        local t4 = {
            C0 = CFrame.new((Vector3.new(0, Driver.Size.Y / 2, 0))) * CFrame.Angles(1.5707963267948966, 0, 0),
            C1 = CFrame.new((Vector3.new(0, -1.5, 0))) * CFrame.Angles(1.5707963267948966, 0, 0),
            Part0 = Driver,
            Part1 = p26
        }

        t4.Parent = Driver
        make("Weld", t4)
    end

    return v30
end

KnitClient.CreateController(self.new())

return nil
