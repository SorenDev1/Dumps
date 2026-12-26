-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, DeviceUtil = out.CircularSpinner, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local ArmorItemSkinUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "armor-item-skin-util").ArmorItemSkinUtil
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local getKitSkinMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").getKitSkinMetadata
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local LockerKitSkinPreviewGui = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerKitSkinPreviewGui
local MountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").MountMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "KitPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KitPreviewController"
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.cloneDefaultR15Rig(_) -- line: 54
    -- upvalues: default (copy), ReplicatedStorage (copy)
    local Assets = ReplicatedStorage:FindFirstChild("Assets")
    local v3 = if Assets == nil then Assets else Assets:FindFirstChild("BaseR15Rig")

    if not v3 then
        local Villagers

        if Assets ~= nil then
            Villagers = Assets:FindFirstChild("Villagers")

            if Villagers ~= nil then
                Villagers = Villagers:FindFirstChild("BaseR15Rig")
            end
        else
            Villagers = Assets
        end

        v3 = Villagers
    end

    if v3 then
        return v3:Clone()
    end

    default.Warn("KitPreviewController: BaseR15Rig not found under ReplicatedStorage.Assets.")

    return nil
end

function self.setupLockerKitPreviewScene(_, p5) -- line: 77
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.LockerPreviewController:setPreviewAngle(CFrame.Angles(0, 3.141592653589793, 0))

    if KnitClient.Controllers.LockerPreviewController.isFullscreen then
        KnitClient.Controllers.CameraController:setMaxZoom(8)
        KnitClient.Controllers.CameraController:setMinZoom(8)
        KnitClient.Controllers.CameraController:setZoom(8)
    end

    KnitClient.Controllers.LockerPreviewController:toggleLighting(true)
    p5:GiveTask(function() -- line: 85
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.LockerPreviewController:toggleLighting(false)
    end)
end

function self.unanchorRigParts(_, p7) -- line: 89
    local Descendants = p7:GetDescendants()

    local function v4(p8) -- line: 91
        if p8:IsA("BasePart") then
            p8.Anchored = false
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") then
            v6.Anchored = false
        end
    end
end

function self.spawnPreviewRig(p9, p10) -- line: 100
    local v7 = p9:cloneDefaultR15Rig()

    if v7 then
        p9:unanchorRigParts(v7)
    else
        v7 = p10:Clone()
    end

    return v7
end

function self.applyArmorTrimToRig(_, p12, p13) -- line: 108
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), ArmorTrimUtil (copy), BedwarsArmorSet (copy), AccessoryUtil (copy), WeldUtil (copy)
    local Assets = ReplicatedStorage:FindFirstChild("Assets")

    if Assets ~= nil then
        Assets = Assets:FindFirstChild("Armor")
    end

    local v8 = BedwarsArmorSet[p13.armorSet or "LEATHER"] or BedwarsArmorSet.LEATHER

    if Assets then
        for _, v9 in v8 do
            local v10 = Assets:FindFirstChild(v9)

            if v10 then
                for _, child in v10:GetChildren() do
                    if child:IsA("Accessory") then
                        AccessoryUtil:addAccessory(p12, child:Clone())
                    end
                end
            end
        end
    end

    for v11, v12 in (ArmorTrimUtil.createArmorTrims(p13.type, p13.color, p13.effectRank)) do
        local _ = v11 - 1

        AccessoryUtil:addAccessory(p12, v12)
    end

    WeldUtil:weldCharacterAccessories(p12)
    KnitClient.Controllers.ArmorTrimController:attachArmorTrimEffects(p12, p13.type, p13.color, p13.effectRank, p13.effectType)
end

function self.playIdleOnRig(_, p15) -- line: 138
    -- upvalues: GameAnimationUtil (copy)
    local idle = GameAnimationUtil:getAnimationFromCharacter(p15, "idle")

    if not idle then
        return
    end

    local Humanoid = p15:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    if Humanoid ~= nil then
        Humanoid = Humanoid:LoadAnimation(idle)
    end

    if Humanoid ~= nil then
        Humanoid:Play()
    end
end

function self.getPreviewLobbyDisplayAnimation(_, p17) -- line: 157
    -- upvalues: BedwarsKit (copy), getBedwarsKitMeta (copy), getItemMeta (copy)
    if p17 == nil or p17 == BedwarsKit.NONE then
        return nil
    end

    local v13 = getBedwarsKitMeta(p17)
    local previewLobbyDisplayConfig = v13.previewLobbyDisplayConfig

    if previewLobbyDisplayConfig ~= nil then
        previewLobbyDisplayConfig = previewLobbyDisplayConfig.poseAnimation
    end

    if previewLobbyDisplayConfig ~= nil then
        return v13.previewLobbyDisplayConfig.poseAnimation
    end

    local kitItems = v13.kitItems

    if kitItems then
        for _, v14 in kitItems do
            if v14.previewOnLobbyDisplayModel then
                local v15 = getItemMeta(v14.itemType)
                local thirdPerson = v15.thirdPerson

                if thirdPerson ~= nil then
                    thirdPerson = thirdPerson.holdAnimation
                end

                if thirdPerson == nil then
                    thirdPerson = v15.projectileSource

                    if thirdPerson ~= nil then
                        thirdPerson = thirdPerson.thirdPerson

                        if thirdPerson ~= nil then
                            thirdPerson = thirdPerson.idleAnimation
                        end
                    end

                    if thirdPerson == nil then
                        thirdPerson = v15.sword

                        if thirdPerson ~= nil then
                            thirdPerson = thirdPerson.idleAnimation
                        end
                    end
                end

                if thirdPerson ~= nil then
                    return thirdPerson
                end
            end
        end
    end

    return nil
end

function self.getPreviewLobbyDisplayMount(_, p19) -- line: 207
    -- upvalues: BedwarsKit (copy), getBedwarsKitMeta (copy)
    if p19 == nil or p19 == BedwarsKit.NONE then
        return nil
    end

    local previewLobbyDisplayConfig = getBedwarsKitMeta(p19).previewLobbyDisplayConfig

    if previewLobbyDisplayConfig ~= nil then
        previewLobbyDisplayConfig = previewLobbyDisplayConfig.mount
    end

    return previewLobbyDisplayConfig
end

function self.getPreviewLobbyDisplayCharacterScaleMultiplier(_, p21) -- line: 217
    -- upvalues: BedwarsKit (copy), getBedwarsKitMeta (copy)
    if p21 == nil or p21 == BedwarsKit.NONE then
        return nil
    end

    local previewLobbyDisplayConfig = getBedwarsKitMeta(p21).previewLobbyDisplayConfig

    if previewLobbyDisplayConfig ~= nil then
        previewLobbyDisplayConfig = previewLobbyDisplayConfig.characterScaleMultiplier
    end

    return previewLobbyDisplayConfig
end

function self.mountPreviewRig(p22, p23, p24, p25) -- line: 227
    -- upvalues: KnitClient (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), MountMeta (copy)
    local v16 = p22:getPreviewLobbyDisplayMount(p25)

    if v16 == nil then
        return false
    end

    local v17 = MountMeta[v16]
    local v18 = p22:getPreviewLobbyDisplayCharacterScaleMultiplier(p25)

    if v18 ~= nil then
        p24:ScaleTo(p24:GetScale() * v18)
    end

    local v19 = KnitClient.Controllers.MountController:weldMountToCharacter(v16, p24)

    if not v19 then
        return false
    end

    p23:GiveTask(RunService.Stepped:Connect(function() -- line: 241
        -- upvalues: p24 (copy), v17 (copy), v19 (copy), KnitClient (copy)
        KnitClient.Controllers.MountSittingController:performStep(v19, v17, p24)
    end))

    local v20 = GameAnimationUtil:playAnimation(p24, AnimationType.SIT_ON_DODO_BIRD, {
        looped = true
    })

    if v20 then
        v20.Priority = Enum.AnimationPriority.Movement
        p23:GiveTask(function() -- line: 249
            -- upvalues: v20 (copy)
            v20:Stop()
            v20:Destroy()
        end)
    end

    local v21 = KnitClient.Controllers.MountAnimationController:playAnimationInMount(v19, v17.animations.idle, 1, true)

    if v21 then
        v21.Priority = Enum.AnimationPriority.Idle
        p23:GiveTask(function() -- line: 257
            -- upvalues: v21 (copy)
            v21:Stop()
            v21:Destroy()
        end)
    end

    return true
end

function self.playPreviewAnimationOnRig(p26, p27, p28) -- line: 264
    -- upvalues: GameAnimationUtil (copy)
    local v22 = p26:getPreviewLobbyDisplayAnimation(p28)

    if v22 ~= nil then
        local v23 = GameAnimationUtil:playAnimation(p27, v22, {
            looped = true
        })

        if v23 then
            v23.Priority = Enum.AnimationPriority.Action

            return
        end
    end

    p26:playIdleOnRig(p27)

    return nil
end

function self.getKitSkinItemSkin(_, p30, p31) -- line: 279
    -- upvalues: getItemSkinMeta (copy), getKitSkinMetadata (copy)
    if p30 == nil then
        return nil
    end

    local itemSkins = getKitSkinMetadata(p30).itemSkins

    if itemSkins then
        for _, v24 in itemSkins do
            if getItemSkinMeta(v24).itemType == p31 then
                return v24
            end
        end
    end

    return nil
end

function self.mountKitSkinPreviewLoadingSpinner(_, p33) -- line: 294
    -- upvalues: CircularSpinner (copy), DeviceUtil (copy), src (copy)
    local v25 = if DeviceUtil.isSmallScreen() then 36 else 54
    local v26 = src.mount(src.createElement("ScreenGui", {
        Name = "KitSkinPreviewLoading",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1000,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, {
        src.createElement(CircularSpinner, {
            Size = UDim2.fromOffset(v25, v25),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    }), p33)

    return function() -- line: 307
        -- upvalues: v26 (copy), src (copy)
        src.unmount(v26)
    end
end

function self.applyPreviewArmorSetToRig(p34, p35, p36, p37) -- line: 311
    -- upvalues: ReplicatedStorage (copy), BedwarsArmorSet (copy), ArmorItemSkinUtil (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), getItemMeta (copy), AccessoryUtil (copy), WeldUtil (copy)
    if p36 == nil or p36 == BedwarsKit.NONE then
        return nil
    end

    local previewLobbyDisplayConfig = getBedwarsKitMeta(p36).previewLobbyDisplayConfig

    if previewLobbyDisplayConfig ~= nil then
        previewLobbyDisplayConfig = previewLobbyDisplayConfig.armorSet
    end

    if previewLobbyDisplayConfig == nil then
        return nil
    end

    local Assets = ReplicatedStorage:FindFirstChild("Assets")

    if Assets ~= nil then
        Assets = Assets:FindFirstChild("Armor")
    end

    local v27 = BedwarsArmorSet[previewLobbyDisplayConfig]

    if not Assets or v27 == nil then
        return nil
    end

    for _, v28 in v27 do
        local v29 = p34:getKitSkinItemSkin(p37, v28)
        local armor = getItemMeta(v28).armor

        if armor ~= nil then
            armor = armor.slot
        end

        local v30 = Assets:FindFirstChild(if armor == nil then v28 else ArmorItemSkinUtil.getArmorFolderName(v28, v29, armor))

        if v30 then
            for _, child in v30:GetChildren() do
                if child:IsA("Accessory") then
                    AccessoryUtil:addAccessory(p35, child:Clone())
                end
            end
        end
    end

    WeldUtil:weldCharacterAccessories(p35)
end

function self.attachPreviewKitItems(p38, p39, p40, p41) -- line: 352
    -- upvalues: BedwarsKit (copy), getBedwarsKitMeta (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
    if p40 == nil or p40 == BedwarsKit.NONE then
        return nil
    end

    local kitItems = getBedwarsKitMeta(p40).kitItems

    if not kitItems then
        return nil
    end

    for _, v31 in kitItems do
        if v31.previewOnLobbyDisplayModel and not getItemMeta(v31.itemType).block then
            local v32 = p38:getKitSkinItemSkin(p41, v31.itemType)

            WeldUtil:weldAccessory(p39, (ItemUtil.createItemInstance(v31.itemType, 1, v32)))
        end
    end
end

function self.previewArmorTrim(p42, p43) -- line: 372
    -- upvalues: KnitClient (copy), default (copy), Maid (copy), Workspace (copy)
    local v34 = Maid.new()

    p42:setupLockerKitPreviewScene(v34)

    local v35 = p42:cloneDefaultR15Rig()

    if not v35 then
        default.Warn("KitPreviewController.previewArmorTrim: no BaseR15Rig; cannot show armor trim preview.")

        return v34
    end

    p42:unanchorRigParts(v35)
    v35.Parent = Workspace
    v35:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
    v34:GiveTask(v35)
    p42:applyArmorTrimToRig(v35, p43)
    p42:playIdleOnRig(v35)

    return v34
end

function self.previewKit(p44, p45, p46) -- line: 388
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), getKitSkinMetadata (copy), BedwarsKit (copy), LockerKitSkinPreviewGui (copy), default2 (copy), PlaceUtil (copy)
    local v36 = Maid.new()

    p44:setupLockerKitPreviewScene(v36)

    local v37 = p45.kind == "kitSkin"
    local kitSkin = if v37 then p45.kitSkin else nil
    local v38 = if p45.kind == "kitSkin" then p45.kit or getKitSkinMetadata(p45.kitSkin).kit else nil

    if v37 then
        v37 = kitSkin ~= nil and v38 ~= nil and v38 ~= BedwarsKit.NONE and PlaceUtil.isLobbyServer()
    end

    if v37 then
        local v39 = Players.LocalPlayer:WaitForChild("PlayerGui", 10)
        local v40 = if v39 then p44:mountKitSkinPreviewLoadingSpinner(v39) else nil

        if default2.Client:Get("LockerKitSkinPreviewRequest"):CallServer({
            kit = v38,
            kitSkin = kitSkin
        }) then
            local v41

            if v39 then
                local n1 = 0
                local v43 = false
                local v42

                while true do
                    if v43 then
                        n1 += 1
                    else
                        v43 = true
                    end

                    if not (n1 < 50) then
                        v41 = v42
                        break
                    end

                    local v44 = v39:FindFirstChild(LockerKitSkinPreviewGui.FolderName)

                    if v44 ~= nil then
                        v44 = v44:FindFirstChild(LockerKitSkinPreviewGui.ModelName)
                    end

                    if v44 then
                        v41 = v44
                        break
                    end

                    v42 = v44
                    task.wait(0.1)
                end
            end

            if v40 ~= nil then
                v40()
            end

            v40 = nil

            if v41 then
                local clone = v41:Clone()

                clone.Name = "KitSkinLockerPreview"

                local Animate = clone:FindFirstChild("Animate")

                if if Animate == nil then Animate else Animate:IsA("LocalScript") then
                    Animate.Enabled = false
                end

                local HumanoidRootPart = clone:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart then
                    HumanoidRootPart.Anchored = true
                end

                clone.Parent = Workspace
                clone:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
                v36:GiveTask(clone)
                v36:GiveTask(function() -- line: 457
                    -- upvalues: default2 (copy)
                    default2.Client:Get("LockerKitSkinPreviewClear"):SendToServer()
                end)
                p44:applyPreviewArmorSetToRig(clone, v38, kitSkin)
                p44:attachPreviewKitItems(clone, v38, kitSkin)

                if not p44:mountPreviewRig(v36, clone, v38) then
                    p44:playPreviewAnimationOnRig(clone, v38)
                end

                return v36
            end

            default2.Client:Get("LockerKitSkinPreviewClear"):SendToServer()
        end

        if v40 ~= nil then
            v40()
        end
    end

    local v45 = p44:spawnPreviewRig(p46)

    v45.Parent = Workspace
    v45:PivotTo(CFrame.new(KnitClient.Controllers.LockerPreviewController:getPreviewDummyPosition()))
    v36:GiveTask(v45)

    if p45.kind == "kit" then
        v38 = p45.kit
    end

    p44:applyPreviewArmorSetToRig(v45, v38, kitSkin)
    p44:attachPreviewKitItems(v45, v38, kitSkin)

    if not p44:mountPreviewRig(v36, v45, v38) then
        p44:playPreviewAnimationOnRig(v45, v38)
    end

    return v36
end

KnitClient.CreateController(self.new())

return nil
