-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance")
local SpiritGardenerKitBalance, SpiritGardenerUtil = v1.SpiritGardenerKitBalance, v1.SpiritGardenerUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v2 = Color3.fromRGB(34, 112, 134)
local v3 = Color3.fromRGB(128, 187, 219)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "SpiritGardenerSeedHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Maid (copy), Workspace (copy), HandKnitController (copy), default (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SpiritGardenerSeedHandController"
    p1.maid = Maid.new()
    p1.camera = Workspace.CurrentCamera
    p1.targetPosition = nil
    p1.requestPlaceSpiritGardenerFlowerRemote = default.Client:Get("RequestPlaceSpiritGardenerFlower")
end

function self.KnitStart(p2) -- line: 53
    -- upvalues: ClientSyncEvents (copy), HandKnitController (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:connect(function(p3) -- line: 55
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.blockType == ItemType.SOULVINE_FLOWER or p3.blockType == ItemType.TEARBLOOM_FLOWER or p3.blockType == ItemType.CRYSTALHEART_FLOWER then
            p3:setCancelled(true)
            p2:requestFlowerPlacement()
        end
    end)
end

function self.enableHandHighlight(p4) -- line: 62
    -- upvalues: BlockEngine (copy), DeviceUtil (copy), Players (copy), RunService (copy), Workspace (copy), SpiritGardenerKitBalance (copy)
    local v6 = p4:getFlowerIndicator()

    if not v6 then
        return nil
    end

    local Descendants = v6:GetDescendants()

    local function v7(p5) -- line: 68
        if not p5:IsA("BasePart") then
            return
        end

        p5.Anchored = true
        p5.CanCollide = false
        p5.CanQuery = false
        p5.CanTouch = false
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9:IsA("BasePart") then
            v9.Anchored = true
            v9.CanCollide = false
            v9.CanQuery = false
            v9.CanTouch = false
        end
    end

    v6.Parent = Workspace
    p4.maid:GiveTask(v6)

    local function v10() -- line: 81
        -- upvalues: v6 (copy)
        local Descendants = v6:GetDescendants()

        local function v11(p6) -- line: 83
            if p6:IsA("BasePart") then
                p6.LocalTransparencyModifier = 1
            end

            if p6:IsA("Beam") then
                p6.Enabled = false
            end
        end

        for v12, v13 in Descendants do
            local _ = v12 - 1

            if v13:IsA("BasePart") then
                v13.LocalTransparencyModifier = 1
            end

            if v13:IsA("Beam") then
                v13.Enabled = false
            end
        end
    end

    local function v14() -- line: 95
        -- upvalues: v6 (copy)
        local Descendants = v6:GetDescendants()

        local function v15(p7) -- line: 97
            if p7:IsA("BasePart") then
                p7.LocalTransparencyModifier = 0
            end

            if p7:IsA("Beam") then
                p7.Enabled = true
            end
        end

        for v16, v17 in Descendants do
            local _ = v16 - 1

            if v17:IsA("BasePart") then
                v17.LocalTransparencyModifier = 0
            end

            if v17:IsA("Beam") then
                v17.Enabled = true
            end
        end
    end

    p4.maid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 109
        -- upvalues: p4 (copy), v6 (copy), v10 (copy), v14 (copy), BlockEngine (copy), DeviceUtil (copy), Players (copy), SpiritGardenerKitBalance (copy)
        if p4:isEnabled() and p4.camera then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if Character then
                local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
                local v18 = if DeviceUtil.isMobileControls() then p4.camera.CFrame.LookVector.Unit else UnitRay.Direction
                local v19 = p4:getSnappedPosition(p4.camera.CFrame.Position, v18, SpiritGardenerKitBalance.DISTANCE_CAN_PLACE_FLOWERS * 1.5, Character)

                if v19 then
                    if (v19 - Character).Magnitude > SpiritGardenerKitBalance.DISTANCE_CAN_PLACE_FLOWERS or p4:checkIsInvalidPlacement(BlockEngine:getBlockPosition(v19)) then
                        p4.targetPosition = nil
                        v10()

                        return nil
                    end

                    p4.targetPosition = v19
                    v14()
                    v6:PivotTo(CFrame.new(p4.targetPosition))

                    return
                end

                p4.targetPosition = nil
                v10()
            end

            return nil
        end

        v6:Destroy()
        p4.maid:DoCleaning()

        return nil
    end))
end

function self.getFlowerIndicator(p9) -- line: 147
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), getItemSkinMeta (copy), BedwarsKitSkinMeta (copy), ItemType (copy), v2 (copy), v3 (copy)
    if not p9.currentItemType then
        return nil
    end

    local currentItemType = p9.currentItemType
    local SOULVINE_FLOWER, v20

    if currentItemType == ItemType.SOULVINE_SEED then
        SOULVINE_FLOWER = ItemType.SOULVINE_FLOWER
        v20 = ReplicatedStorage.Assets.Misc.SoulvineFlowerIndicator
    elseif currentItemType == ItemType.TEARBLOOM_SEED then
        SOULVINE_FLOWER = ItemType.TEARBLOOM_FLOWER
        v20 = ReplicatedStorage.Assets.Misc.TearbloomFlowerIndicator
    else
        if currentItemType ~= ItemType.CRYSTALHEART_SEED then
            return nil
        end

        SOULVINE_FLOWER = ItemType.CRYSTALHEART_FLOWER
        v20 = ReplicatedStorage.Assets.Misc.CrystalheartFlowerIndicator
    end

    local v22 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)]
    local itemSkins = v22.itemSkins

    if itemSkins ~= nil then
        local v23

        for v24, v25 in itemSkins do
            local _ = v24 - 1

            if getItemSkinMeta(v25).itemType == SOULVINE_FLOWER == true then
                v23 = v25
                break
            end

            v23 = nil
        end

        itemSkins = v23
    end

    local clone = v20:Clone()
    local v26

    if itemSkins then
        v26 = ReplicatedStorage.Assets.Blocks:FindFirstChild(itemSkins)

        if v26 ~= nil then
            v26 = v26:FindFirstChild("Root")

            if v26 ~= nil then
                v26 = v26:FindFirstChild("stage_1")

                if v26 ~= nil then
                    v26 = v26:Clone()
                end
            end
        end
    end

    if if v26 == nil then v26 else v26:IsA("BasePart") then
        local Children = clone:GetChildren()

        local function v27(p10) -- line: 215
            if p10:IsA("MeshPart") then
                p10:Destroy()
            end
        end

        for v28, v29 in Children do
            local _ = v28 - 1

            if v29:IsA("MeshPart") then
                v29:Destroy()
            end
        end

        local Model = Instance.new("Model")

        Model.Name = "SkinnedFlowerPreview"
        v26.Parent = Model
        Model.PrimaryPart = v26

        local Descendants = v26:GetDescendants()

        local function v30(p11) -- line: 228
            if p11:IsA("MeshPart") then
                p11.TextureID = ""
            end

            if p11:IsA("Texture") then
                p11:Destroy()
            elseif p11:IsA("Decal") then
                p11:Destroy()
            elseif p11:IsA("SurfaceAppearance") then
                p11:Destroy()
            end
        end

        for v31, v32 in Descendants do
            v30(v32, v31 - 1, Descendants)
        end

        local Root = clone:FindFirstChild("Root")

        Model:PivotTo(if if Root == nil then Root else Root:IsA("BasePart") then Root.CFrame else clone:GetPivot())
        Model.Parent = clone
    end

    local grove = v22.grove

    if grove ~= nil then
        grove = grove.indicatorRingColor
    end

    if grove == nil then
        grove = v2
    end

    local grove2 = v22.grove

    if grove2 ~= nil then
        grove2 = grove2.indicatorPreviewTint
    end

    if grove2 == nil then
        grove2 = v3
    end

    p9:applyFlowerIndicatorStyle(clone, grove, grove2)

    return clone
end

function self.applyFlowerIndicatorStyle(_, p13, p14, p15) -- line: 268
    for v33, descendant in (p13:GetDescendants()) do
        local _ = v33 - 1

        if descendant:IsA("Beam") then
            descendant.Color = ColorSequence.new(p14)
        end

        if descendant:IsA("MeshPart") then
            descendant.Color = p15
            descendant.Transparency = 0.4
        end
    end
end

function self.checkIsInvalidPlacement(_, p17) -- line: 283
    -- upvalues: BlockEngine (copy), KnitClient (copy), ItemType (copy)
    if not p17 or KnitClient.Controllers.MapController:isInDenyRegion(p17) or BlockEngine:getStore():getBlockAt(p17) then
        return true
    end

    local v34 = BlockEngine:getStore():getBlockAt(p17 - Vector3.new(0, 1, 0))

    if not v34 then
        return true
    end

    local v35 = BlockEngine:getHandlerRegistry():getHandler(v34.Name)

    if v35 ~= nil then
        v35 = v35:getBlockMeta()
    end

    if v35 ~= nil then
        v35 = v35.denyPlaceOn
    end

    if v35 then
        return true
    end

    return v34.Name == ItemType.BED
end

function self.getSnappedPosition(_, p19, p20, p21, p22) -- line: 324
    -- upvalues: BlockEngine (copy), CollectionService (copy), SpiritGardenerKitBalance (copy)
    local v36 = RaycastParams.new()

    v36.FilterType = Enum.RaycastFilterType.Include
    v36.FilterDescendantsInstances = CollectionService:GetTagged("block")

    local v37 = BlockEngine:serverRaycast(p19, p20 * p21, v36)

    return if v37 and not ((p22 - v37.Position).Magnitude > SpiritGardenerKitBalance.DISTANCE_CAN_PLACE_FLOWERS) then BlockEngine:getWorldPosition(BlockEngine:snapPosition(BlockEngine:getBlockPosition(v37.Position))) else nil
end

function self.requestFlowerPlacement(p23) -- line: 344
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), SpiritGardenerKitBalance (copy), SpiritGardenerUtil (copy)
    if p23.targetPosition == nil then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character then
        return nil
    end

    if (p23.targetPosition - Character).Magnitude > SpiritGardenerKitBalance.DISTANCE_CAN_PLACE_FLOWERS then
        return false
    end

    if not p23.requestPlaceSpiritGardenerFlowerRemote:CallServer(p23.targetPosition, p23.currentItemType) then
        return
    end

    local v38 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.PLACE_BLOCK), {
        looped = false
    })

    if v38 ~= nil then
        v38:Play()
    end

    AudioManager:playAudio(SpiritGardenerUtil.CROP_PLANT_SOUNDS[math.random(0, #SpiritGardenerUtil.CROP_PLANT_SOUNDS - 1) + 1], {
        position = p23.targetPosition,
        category = AudioCategory.EFFECTS
    })
end

function self.onEnable(p24, p25, _) -- line: 374
    p24.currentItemType = p25.itemType
    p24:enableHandHighlight()
end

function self.onDisable(p27) -- line: 378
    p27.maid:DoCleaning()
end

function self.isRelevantItem(_, p29) -- line: 381
    -- upvalues: ItemType (copy)
    return not (p29.itemType ~= ItemType.SOULVINE_SEED and p29.itemType ~= ItemType.TEARBLOOM_SEED and p29.itemType ~= ItemType.CRYSTALHEART_SEED)
end

KnitClient.CreateController(self.new())

return nil
