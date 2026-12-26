-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local NecromancerStaffDisplay = RuntimeLib.import(script, script.Parent, "ui", "necromancer-staff-ui").NecromancerStaffDisplay
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "NecromancerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.NECROMANCER)
    p1.Name = "NecromancerController"
    p1.settingUpStackTree = false
    p1.gravestoneSecretsMap = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 52
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy), WeldUtil (copy)
    p2:setUpStackTree(p3)
    default2.Client:Get("NecromancerNewTarget"):Connect(function(p4) -- line: 54
        -- upvalues: p2 (copy)
        p2:newTarget(p4.entityInstance)
    end)
    default2.Client:OnEvent("SpawnGravestone", function(p5) -- line: 57
        -- upvalues: p2 (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Misc.Gravestone:Clone()

        clone.Parent = Workspace
        clone:SetAttribute("GravestoneSecret", p5.secret)
        clone:SetAttribute("GravestonePosition", p5.position)
        clone:SetAttribute("GravestonePlayerUserId", p5.skeletonData.associatedPlayerUserId)
        clone:SetAttribute("ArmorType", p5.skeletonData.armorType)
        clone:SetAttribute("SwordType", p5.skeletonData.weaponType)
        clone:SetAttribute("BowType", p5.skeletonData.bowType)
        clone:PivotTo(CFrame.new(p5.position))
        p2.gravestoneSecretsMap[p5.secret] = clone
        CollectionService:AddTag(clone, "Gravestone")
    end):andThen(function(p6) -- line: 72
        -- upvalues: p3 (copy)
        p3:GiveTask(p6)
    end)
    p3:GiveTask((default2.Client:Get("UseGravestone"):Connect(function(p7) -- line: 75
        -- upvalues: p2 (copy)
        local v3 = p2.gravestoneSecretsMap[p7.secret]

        if not v3 then
            return nil
        end

        p2:lowerGravestone(v3, p7.secret)
    end)))
    p3:GiveTask(WatchCollectionTag("Gravestone", function(p8) -- line: 85
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy), WeldUtil (copy)
        local v4 = p8:WaitForChild("Root", 5)

        if not (if v4 == nil then v4 else v4:IsA("BasePart")) then
            default.Warn("[NecromancerController] Missing Root on " .. p8:GetFullName())

            return nil
        end

        local v5 = v4:WaitForChild("GravestoneModel", 5)

        if not (if v5 == nil then v5 else v5:IsA("Model")) then
            default.Warn("[NecromancerController] Missing GravestoneModel on " .. p8:GetFullName())

            return nil
        end

        local v6 = v5:WaitForChild("Gravestone", 5)

        if not (if v6 == nil then v6 else v6:IsA("BasePart")) then
            default.Warn("[NecromancerController] Missing Gravestone part on " .. p8:GetFullName())

            return nil
        end

        local v7 = v6:WaitForChild("PromptAttachment", 5)

        if if v7 == nil then v7 else v7:IsA("Attachment") then
            local v8 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                ActionText = "Claim Skeleton",
                ObjectText = "Gravestone",
                HoldDuration = 0.1,
                RequiresLineOfSight = false,
                MaxActivationDistance = 12,
                ClickablePrompt = true,
                Parent = v7
            })
            local PlayerByUserId = Players:GetPlayerByUserId(p8:GetAttribute("GravestonePlayerUserId"))

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Name
            end

            if PlayerByUserId ~= "" and PlayerByUserId then
                p8.Root.GravestoneModel.Gravestone.SurfaceGui.GravestoneText.Text = PlayerByUserId
                p8.Root.GravestoneModel.Gravestone.SurfaceGui.AlwaysOnTop = false
            end

            local ArmorType = p8:GetAttribute("ArmorType")
            local v9 = ReplicatedStorage.Assets.Armor:WaitForChild(ArmorType, 10)

            if not v9 then
                return nil
            end

            local clone = v9:Clone()

            if clone then
                for _, descendant in clone:GetDescendants() do
                    if descendant:IsA("Accessory") then
                        descendant.Parent = p8.Root.GravestoneModel
                        WeldUtil:weldCharacterAccessories(p8.Root.GravestoneModel)
                    end
                end
            end

            v8.PromptButtonHoldEnded:Connect(function(p9) -- line: 154
                -- upvalues: p8 (copy), v8 (copy), p2 (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
                if p9 ~= Players.LocalPlayer then
                    return
                end

                v8.Enabled = false
                GameAnimationUtil:playAnimation(p9, AnimationType.PUNCH)
                KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)

                local GravestoneSecret = p8:GetAttribute("GravestoneSecret")
                local t4 = {
                    associatedPlayerUserId = p8:GetAttribute("GravestonePlayerUserId"),
                    armorType = p8:GetAttribute("ArmorType"),
                    weaponType = p8:GetAttribute("SwordType"),
                    bowType = p8:GetAttribute("BowType")
                }
                local v10 = default2.Client:Get("ActivateGravestone"):CallServer({
                    secret = GravestoneSecret,
                    position = p8:GetAttribute("GravestonePosition"),
                    skeletonData = t4
                })

                if v10 ~= nil then
                    v10 = v10.success
                end

                if v10 then
                    v8:Destroy()
                    p2:useGravestone(p9, p8)
                end

                if v8 then
                    v8.Enabled = true
                end
            end)

            return
        end

        default.Warn("[NecromancerController] Missing PromptAttachment on " .. p8:GetFullName())

        return nil
    end))
end

function self.setUpStackTree(p10, p11) -- line: 189
    -- upvalues: KnitClient (copy), src2 (copy), Players (copy), NecromancerStaffDisplay (copy)
    if not (p10.skeletonStackTree or p10.settingUpStackTree) then
        p10.settingUpStackTree = true

        local SkeletonCount = Players.LocalPlayer:GetAttribute("SkeletonCount")
        local StatusInfoListController = KnitClient.Controllers.StatusInfoListController

        if SkeletonCount == nil then
            SkeletonCount = 0
        end

        local t5 = {
            skeletonStacks = SkeletonCount
        }

        p10.skeletonStackTree = StatusInfoListController:waitForSetupAddElement(src2.createElement(NecromancerStaffDisplay, t5))
    end

    Players.LocalPlayer:GetAttributeChangedSignal("SkeletonCount"):Connect(function(_) -- line: 202
        -- upvalues: p10 (copy)
        p10:updateTree()
    end)
    p11:GiveTask(function() -- line: 205
        -- upvalues: p10 (copy), src2 (copy)
        if p10.skeletonStackTree then
            src2.unmount(p10.skeletonStackTree)
        end
    end)
end

function self.updateTree(p13) -- line: 211
    -- upvalues: src2 (copy), Players (copy), NecromancerStaffDisplay (copy)
    if p13.skeletonStackTree then
        local SkeletonCount = Players.LocalPlayer:GetAttribute("SkeletonCount")
        local skeletonStackTree = p13.skeletonStackTree

        if SkeletonCount == nil then
            SkeletonCount = 0
        end

        local t6 = {
            skeletonStacks = SkeletonCount
        }

        src2.update(skeletonStackTree, src2.createElement(NecromancerStaffDisplay, t6))
    end
end

function self.useGravestone(_, p15, p16) -- line: 225
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), BedwarsKitSkin (copy), GameSound (copy)
    task.spawn(function() -- line: 226
        -- upvalues: p15 (copy), p16 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), BedwarsKitSkin (copy), GameSound (copy)
        local Character = p15.Character
        local GRAVESTONE_USE, v11

        if p15.Parent ~= nil then
            if Character then
                local v12 = KnitClient2.Controllers.KitSkinController:getKitSkin(p15)

                GRAVESTONE_USE = GameSound.GRAVESTONE_USE

                if v12 == BedwarsKitSkin.CRYPTWRECKED then
                    GRAVESTONE_USE = GameSound.GRAVESTONE_USE_CRYPTWRECKED
                end

                v11 = false
            else
                v11 = true
            end
        else
            v11 = true
        end

        if v11 then
            return
        end

        AudioManager:playAudio(GRAVESTONE_USE, {
            position = p16:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })

        local clone = ReplicatedStorage.Assets.Effects.GravestoneBeams:Clone()

        clone.CFrame = p16:GetPivot()
        clone.Parent = Workspace

        local v13 = Character:WaitForChild("LeftHand", 3)

        if not (if v13 == nil then v13 else v13:IsA("BasePart")) then
            clone:Destroy()

            return nil
        end

        local v14 = v13:WaitForChild("LeftGripAttachment", 3)

        if not (if v14 == nil then v14 else v14:IsA("Attachment")) then
            clone:Destroy()

            return nil
        end

        for _, child in clone:GetChildren() do
            if child:IsA("Beam") then
                child.Attachment0 = p16.Root.GravestoneModel.Gravestone.BeamAttachment
                child.Attachment1 = v14
                child.Enabled = true
            end
        end

        AnimationUtil:playAnimation(p15, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
            looped = false
        })
        task.delay(BalanceFile.NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION, function() -- line: 269
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.lowerGravestone(p17, p18, p19) -- line: 275
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), BalanceFile (copy), GameSound (copy)
    local NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION = BalanceFile.NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION
    local PrimaryPart = p18.PrimaryPart

    if PrimaryPart == nil then
        local Descendants = p18:GetDescendants()

        local function v15(p20) -- line: 280
            return p20:IsA("BasePart")
        end

        PrimaryPart = nil

        for v16, v17 in Descendants do
            local _ = v16 - 1

            if v17:IsA("BasePart") == true then
                PrimaryPart = v17
                break
            end

            PrimaryPart = nil
        end
    end

    AudioManager:playAudio(GameSound.GRAVESTONE_LOWER, {
        position = PrimaryPart.Position
    })
    task.spawn(function() -- line: 298
        -- upvalues: p17 (copy), p18 (copy), p19 (copy), NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
        local v18 = TweenInfo.new(NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)

        for _, descendant in p18:GetDescendants() do
            task.spawn(function() -- line: 301
                -- upvalues: p18 (copy), ReplicatedStorage (copy), Workspace (copy)
                local clone = ReplicatedStorage.Assets.Effects.GravestoneLower:Clone()

                clone.Parent = Workspace
                clone:PivotTo(p18:GetPivot() - Vector3.new(0, 3, 0))

                local v19 = clone:WaitForChild("Bits", 5)

                if not (if v19 == nil then v19 else v19:IsA("ParticleEmitter")) then
                    clone:Destroy()

                    return nil
                end

                v19:Emit(10)
                task.wait(1)
                clone:Destroy()
            end)
            task.spawn(function() -- line: 321
                -- upvalues: v18 (copy), descendant (copy), TweenService (copy)
                if not descendant:IsA("BasePart") then
                    return
                end

                TweenService:Create(descendant, v18, {
                    CFrame = descendant:GetPivot() - Vector3.new(0, 5, 0)
                }):Play()
            end)
        end

        task.wait(NECROMANCER_CLAIM_SKELETON_EFFECT_DURATION)
        p18:Destroy()
        p17.gravestoneSecretsMap[p19] = nil
    end)
end

function self.onKitLocalDeactivated(_) -- line: 341
end

function self.onKitReplicationActivated(_, _) -- line: 343
end

function self.onKitReplicationDeactivated(_) -- line: 345
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 347
end

function self.onAbilityUsed(_, _, _) -- line: 349
end

function self.newTarget(p31, p32) -- line: 351
    -- upvalues: ColorUtil (copy), make (copy), images (copy)
    if not p32 then
        local targetIcon = p31.targetIcon

        if targetIcon ~= nil then
            targetIcon:Destroy()
        end

        p31.targetIcon = nil

        return nil
    end

    if p31.targetIcon then
        p31.targetIcon.Parent = p32
    else
        p31.targetIcon = make("BillboardGui", {
            ResetOnSpawn = false,
            AlwaysOnTop = true,
            Parent = p32.PrimaryPart,
            Size = UDim2.fromScale(3, 3),
            Children = {
                make("ImageLabel", {
                    ImageTransparency = 0.25,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1.5, 0, 1.5, 0),
                    Image = images.kits.necromancer.necromancer_skeleton_target_icon,
                    ImageColor3 = ColorUtil.WHITE
                })
            }
        })
    end
end

KnitClient.CreateController(self.new())

return nil
