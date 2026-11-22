-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, AudioManager = out.AudioCategory, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local HannahCombo = RuntimeLib.import(script, script.Parent, "ui", "hannah-combo").HannahCombo
local t1 = {
    [BedwarsKitSkin.HANNAH_GHOST] = {
        swordSkin = "ghost",
        slashColor = Color3.fromRGB(5, 161, 107)
    },
    [BedwarsKitSkin.HANNAH_VICTORIOUS] = {
        swordSkin = "victorious",
        slashColor = Color3.fromRGB(255, 250, 33),
        executeSound = GameSound.HANNAH_EXECUTE_VICTORIOUS
    },
    [BedwarsKitSkin.HANNAH_BUNNY] = {
        swordSkin = "bunny",
        slashColor = Color3.fromRGB(255, 140, 40),
        executeSound = GameSound.HANNAH_EXECUTE_BUNNY
    },
    [BedwarsKitSkin.HANNAH_LUNAR] = {
        swordSkin = "lunar",
        slashColor = Color3.fromRGB(255, 41, 41),
        executeSound = GameSound.HANNAH_EXECUTE_LUNAR
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 65
        return "HannahController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 71
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 75
    -- upvalues: AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.HANNAH, {
        sounds = {
            GameSound.HANNAH_EXECUTE,
            GameSound.HANNAH_UNSHEATH_SWORD,
            GameSound.HANNAH_EXECUTE_VICTORIOUS
        },
        animations = {
            AnimationType.HANNAH_ATTACK,
            AnimationType.FP_HANNAH_ATTACK
        }
    })
    p1.Name = "HannahController"
end

function self.onKitLocalActivated(p2, p3) -- line: 82
    -- upvalues: Flamework (copy), Players (copy), HannahCombo (copy)
    p3:GiveTask(p2:registerExecuteInteractions())
    Players.LocalPlayer:SetAttribute("UseKitAbility", true)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addApp({
        appId = "HannahCombo",
        app = HannahCombo
    }, {})
end

function self.onKitLocalDeactivated(_) -- line: 90
end

function self.onKitReplicationActivated(p5, p6) -- line: 92
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), make (copy), CollectionService (copy), Players (copy), ClientStore (copy), BalanceFile (copy), EntityUtil (copy), BedwarsImageId (copy), default2 (copy), GameSound (copy), t1 (copy)
    p6:GiveTask((default2.Client:Get("HealthDropBelowThresholdHannah"):Connect(function(p7) -- line: 93
        -- upvalues: make (copy), CollectionService (copy), Players (copy), EntityUtil (copy), BedwarsImageId (copy)
        if Players:GetPlayerFromCharacter(p7.entity) == Players.LocalPlayer then
            return nil
        end

        local v4 = EntityUtil:getLocalPlayerEntity()
        local v5 = EntityUtil:getEntity(p7.entity)

        if v4 and v5 and not v4:canAttack(v5) then
            return nil
        end

        make("BillboardGui", {
            Name = "Hannah Execution Icon",
            AlwaysOnTop = true,
            MaxDistance = 100,
            StudsOffset = Vector3.new(-1.5, 7, 0),
            Parent = p7.entity,
            Adornee = p7.entity.Head,
            Size = UDim2.fromScale(1, 1),
            Children = {
                make("ImageLabel", {
                    BackgroundTransparency = 1,
                    Image = BedwarsImageId.PIRATE_SKULL_ICON,
                    Size = UDim2.fromScale(3, 3),
                    ScaleType = Enum.ScaleType.Fit
                })
            }
        })
        CollectionService:AddTag(p7.entity, "HannahExecuteInteraction")
    end)))
    p6:GiveTask((default2.Client:Get("HealthHealAboveThresholdHannah"):Connect(function(p8) -- line: 121
        -- upvalues: KnitClient2 (copy), CollectionService (copy)
        local v6 = p8.entity:FindFirstChild("Hannah Execution Icon")

        if v6 then
            v6:Destroy()
        end

        KnitClient2.Controllers.InteractionRegistryController:removePrompt(p8.entity, "HannahExecuteInteraction")
        CollectionService:RemoveTag(p8.entity, "HannahExecuteInteraction")
    end)))
    p6:GiveTask((KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 131
        -- upvalues: KnitClient2 (copy), CollectionService (copy)
        local v7 = p9.entityInstance:FindFirstChild("Hannah Execution Icon")

        if v7 then
            v7:Destroy()
        end

        KnitClient2.Controllers.InteractionRegistryController:removePrompt(p9.entityInstance, "HannahExecuteInteraction")
        CollectionService:RemoveTag(p9.entityInstance, "HannahExecuteInteraction")
    end)))

    local v8 = tick()

    p6:GiveTask((default2.Client:Get("HannahTeleport"):Connect(function(p10) -- line: 142
        -- upvalues: p5 (copy), v8 (ref), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientStore (copy), BalanceFile (copy), GameSound (copy), t1 (copy)
        local v9 = p10.player == Players.LocalPlayer

        if v9 then
            local v10 = tick()

            v8 = v10
            ClientStore:dispatch({
                type = "KitHannahSetCombo",
                combo = p10.comboSize
            })
            task.delay(BalanceFile.HANNAH_COMBO_EXPIRATION_SEC, function() -- line: 151
                -- upvalues: v10 (copy), v8 (ref), ClientStore (copy)
                if v8 == v10 then
                    ClientStore:dispatch({
                        type = "KitHannahSetCombo",
                        combo = 0
                    })
                end
            end)
        end

        local v11 = KnitClient.Controllers.KitController:getKitSkin(p10.player.Character)
        local v12 = t1[v11]

        if v12 ~= nil then
            v12 = v12.executeSound
        end

        local v13 = v12
        local v14 = t1[v11]

        if v14 ~= nil then
            v14 = v14.soundDelay
        end

        if v14 == nil then
            v14 = 0.3
        end

        if v12 == "" or not v12 then
            v13 = GameSound.HANNAH_EXECUTE
        end

        local HANNAH_UNSHEATH_SWORD = GameSound.HANNAH_UNSHEATH_SWORD
        local Character

        if not v9 then
            Character = p10.player.Character

            if Character ~= nil then
                Character = Character:GetPrimaryPartCFrame().Position
            end
        end

        local t5 = {
            position = Character,
            rollOffMaxDistance = 45
        }

        t5.volumeMultiplier = 0.7
        AudioManager:playAudio(HANNAH_UNSHEATH_SWORD, t5)
        task.delay(v14, function() -- line: 198
            -- upvalues: p10 (copy), v9 (copy), v13 (ref), AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy)
            local Character = p10.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            local v15 = p10.player == Players.LocalPlayer

            if not (Character or v15) then
                return
            end

            if v13 == "" then
                v13 = GameSound.HANNAH_EXECUTE
            elseif not v13 then
                v13 = GameSound.HANNAH_EXECUTE
            end

            AudioManager:playAudio(v13, {
                position = if v9 then nil elseif Character == nil then Character else Character.Position,
                rollOffMaxDistance = 80,
                volumeMultiplier = 0.7,
                category = AudioCategory.EFFECTS
            })
        end)
        p5:pullOutSword(p10.player, p10.targetPosition)
    end)))
end

function self.onKitReplicationDeactivated(_) -- line: 237
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 239
end

function self.onAbilityUsed(_, _, _) -- line: 241
end

function self.pullOutSword(p18, p19, p20) -- line: 243
    -- upvalues: KnitClient2 (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy), ItemUtil (copy), WeldUtil (copy)
    if not p19.Character then
        return nil
    end

    task.delay(0.5, function() -- line: 247
        -- upvalues: p18 (copy), p19 (copy)
        local Character = p19.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame()
        end

        if Character then
            p18:playSlashEffect(Character, p19)
        end
    end)

    local v18 = GameAnimationUtil:playAnimation(p19, AnimationType.HANNAH_ATTACK, {
        looped = false
    })

    if p19 == Players.LocalPlayer then
        local v19 = ItemUtil.createItemInstance(ItemType.PIRATE_SWORD_FP)

        KnitClient2.Controllers.ViewmodelController:setHeldItem(v19)
        KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HANNAH_ATTACK)
    end

    local Character = p19.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("pirate_sword_back")
    end

    local v20 = EntityUtil:getEntity(p19)

    if v20 ~= nil then
        v20 = v20:getHandItemInstanceFromCharacter()
    end

    local v21

    if v20 then
        v21 = v20:WaitForChild("Handle", 3)

        if not v21 then
            v21 = nil
            default.Warn("Timed out waiting for " .. v20:GetFullName() .. ".Handle")
        end
    end

    if v21 then
        v21.Transparency = 1
    end

    local clone, start, MarkerReachedSignal, Destroying

    if Character and p19.Character then
        local v22 = p19.Character:WaitForChild("pirate_sword_back", 5)

        if v22 then
            local clone2 = v22:Clone()

            clone = clone2

            for _, child in Character:GetChildren() do
                if child:IsA("BasePart") then
                    child.Transparency = 1
                end
            end

            local v23 = clone2:WaitForChild("Handle", 5)

            if not v23 then
                default.Warn("Timed out waiting for " .. clone2:GetFullName() .. ".Handle")

                return nil
            end

            local Handle = clone2:FindFirstChild("Handle")

            if Handle ~= nil then
                Handle = Handle:FindFirstChild("SwordAttachment")
            end

            local v24 = Handle.CFrame * CFrame.Angles(0, 3.141592653589793, 0)

            v23:ClearAllChildren()
            make("Attachment", {
                Name = "RightGripAttachment",
                Parent = v23,
                CFrame = v24
            })
            clone2.Parent = p19.Character
            WeldUtil:weldCharacterAccessories(p19.Character)

            if v18 then
                start = v18:GetMarkerReachedSignal("start")
                start:Connect(function() -- line: 329
                    -- upvalues: p18 (copy), p19 (copy), p20 (copy)
                    p18:createTrail(p19, p20)
                end)
                MarkerReachedSignal = v18:GetMarkerReachedSignal("end")
                MarkerReachedSignal:Connect(function() -- line: 332
                    -- upvalues: p18 (copy), p19 (copy), v18 (copy), clone (ref)
                    if clone then
                        p18:putSwordBack(p19, clone)
                    end

                    if v18 ~= nil then
                        v18:Stop()
                    end

                    if v18 ~= nil then
                        v18:Destroy()
                    end
                end)
                Destroying = v18.Destroying
                Destroying:Connect(function() -- line: 345
                    -- upvalues: p18 (copy), p19 (copy), clone (ref)
                    if not clone then
                        return
                    end

                    p18:putSwordBack(p19, clone)
                end)
            end

            return
        end

        default.Warn("Timed out waiting for " .. p19.Character:GetFullName() .. ".pirate_sword_back")

        return nil
    end

    local clone2 = ReplicatedStorage.Assets.Effects.PirateSword:Clone()

    clone = clone2
    clone2.Parent = p19.Character
    WeldUtil:weldCharacterAccessories(p19.Character)

    if not v18 then
        return
    end

    v18:GetMarkerReachedSignal("start"):Connect(function() -- line: 329
        -- upvalues: p18 (copy), p19 (copy), p20 (copy)
        p18:createTrail(p19, p20)
    end)
    v18:GetMarkerReachedSignal("end"):Connect(function() -- line: 332
        -- upvalues: p18 (copy), p19 (copy), v18 (copy), clone (ref)
        if clone then
            p18:putSwordBack(p19, clone)
        end

        if v18 ~= nil then
            v18:Stop()
        end

        if v18 ~= nil then
            v18:Destroy()
        end
    end)
    v18.Destroying:Connect(function() -- line: 345
        -- upvalues: p18 (copy), p19 (copy), clone (ref)
        if not clone then
            return
        end

        p18:putSwordBack(p19, clone)
    end)
end

function self.putSwordBack(_, p22, p23) -- line: 352
    -- upvalues: KnitClient2 (copy), Players (copy), EntityUtil (copy), InventoryUtil (copy), ItemUtil (copy)
    p23:Destroy()

    local v25 = EntityUtil:getEntity(p22)

    if v25 ~= nil then
        v25 = v25:getHandItemInstanceFromCharacter()

        if v25 ~= nil then
            v25 = v25:WaitForChild("Handle", 3)
        end
    end

    if v25 then
        v25.Transparency = 0
    end

    local Character = p22.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("pirate_sword_back")
    end

    if Character then
        for _, child in Character:GetChildren() do
            if child:IsA("BasePart") then
                child.Transparency = 0
            end
        end
    end

    if p22 ~= Players.LocalPlayer then
        return
    end

    local v26 = InventoryUtil.getHandItem(p22)

    if v26 ~= nil then
        v26 = v26.itemType
    end

    if not v26 then
        return nil
    end

    local v27 = ItemUtil.createItemInstance(v26)

    KnitClient2.Controllers.ViewmodelController:setHeldItem(v27)
end

function self.createTrail(_, p25, p26) -- line: 391
    -- upvalues: make (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p25.Character then
        p25.Character.Archivable = true
    end

    local Character = p25.Character

    if Character ~= nil then
        Character = Character:Clone()
    end

    if not Character then
        return nil
    end

    local Animator = Character.Humanoid.Animator
    local Character2 = p25.Character

    if not Character.PrimaryPart then
        return nil
    end

    if p25 == Players.LocalPlayer then
        if Character.Humanoid == nil or not Character2 then
            return nil
        end

        Workspace.CurrentCamera.CameraSubject = Character.Humanoid
    end

    local Character3 = p25.Character

    if Character3 ~= nil then
        Character3:SetAttribute("Transparency", 1)
    end

    Character:PivotTo(CFrame.new(Character2:GetPrimaryPartCFrame().Position, p26))
    Character.Parent = Workspace
    Animator:LoadAnimation(make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.HANNAH_ATTACK)
    })):Play()

    local v28 = TweenInfo.new(0.6)
    local v29 = TweenService:Create(Character.PrimaryPart, v28, {
        CFrame = CFrame.new(p26)
    })

    v29:Play()
    v29.Completed:Connect(function() -- line: 430
        -- upvalues: p25 (copy), Character (ref), Players (copy), Workspace (copy)
        Character:Destroy()

        if p25.Character then
            p25.Character:SetAttribute("Transparency", 0)
            p25.Character.Archivable = false
        end

        if p25 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = p25.Character.Humanoid
        end
    end)
end

function self.playSlashEffect(_, p28, p29) -- line: 441
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkin (copy)
    if not (p28 and p29.Character) then
        return nil
    end

    local v30 = KnitClient.Controllers.KitController:getKitSkin(p29.Character)
    local clone = ReplicatedStorage.Assets.Effects.HannahSwordSwing:Clone()
    local Main = clone:FindFirstChild("Main")

    if Main ~= nil then
        Main = Main:FindFirstChild("Color")
    end

    if Main and v30 == BedwarsKitSkin.HANNAH_GHOST then
        Main.Color = Color3.fromRGB(5, 161, 107)
    end

    clone:PivotTo(p28)
    clone.Parent = Workspace
    clone:PivotTo(p28 * CFrame.new(0, 0, -2))
    task.delay(0.15, function() -- line: 461
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.registerExecuteInteractions(_) -- line: 465
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), BalanceFile (copy), EntityUtil (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    return KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Blood For Blood!",
        interactionObjectText = "Execute",
        interactionTag = "HannahExecuteInteraction",
        instantActivation = true,
        removePromptOnInteract = true,
        maxActivationDistance = BalanceFile.HANNAH_EXECUTE_MAX_DISTANCE,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p31, p32, _) -- onInteracted | line: 476
            -- upvalues: Players (copy), EntityUtil (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
            if not p32:IsA("Model") then
                return nil
            end

            local v31 = EntityUtil:getEntity(p31)

            if v31 ~= nil then
                v31 = v31:getInstance()
            end

            if v31 and StatusEffectUtil:isActive(v31, StatusEffectType.GROUNDED) or v31 and StatusEffectUtil:isActive(v31, StatusEffectType.FROSTED) then
                return nil
            end

            if default2.Client:Get("HannahPromptTrigger"):CallServer({
                user = Players.LocalPlayer,
                victimEntity = p32
            }) then
                local v32 = p32:FindFirstChild("Hannah Execution Icon")

                if v32 then
                    v32:Destroy()
                end
            end
        end
    })
end

KnitClient.CreateController(self.new())

return nil
