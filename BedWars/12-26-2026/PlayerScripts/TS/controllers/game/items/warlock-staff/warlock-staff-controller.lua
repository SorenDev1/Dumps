-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ExpireMap, MobileTouchType = out.AudioCategory, out.AnimationUtil, out.ExpireMap, out.MobileTouchType
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local WarlockBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").WarlockBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent, "target-selector", "target-selector-util")
local TargetSelector, TargetType = v1.TargetSelector, v1.TargetType
local WarlockStaffDisplay = RuntimeLib.import(script, script.Parent, "ui", "warlock-staff-ui").WarlockStaffDisplay
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "WarlockStaffController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: ExpireMap (copy), Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "WarlockStaffController"
    p1.maid = Maid.new()
    p1.animationMaid = Maid.new()
    p1.linkMap = {}
    p1.linkStartSoundCooldowns = ExpireMap.new(1)
    p1.settingUpStackTree = false
    p1.energyStackUiMaid = Maid.new()
    p1.energyStackUiSession = 0
    p1.energyStack = 0
    p1.warning = false
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), EntityUtil (copy), BedwarsKit (copy), BedwarsImageId (copy), ItemType (copy), default (copy), SharedSyncEvents (copy), TargetSelector (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.WARLOCK_IDLE,
            AnimationType.WARLOCK_WALK,
            AnimationType.HALLOWEEN_BOSS_CAST
        },
        imageIds = { BedwarsImageId.WHITE_BEAM_ARROW }
    })
    SharedSyncEvents.HandItemRendered:connect(function(p3) -- line: 75
        -- upvalues: p2 (copy), Players (copy), ItemType (copy)
        if p3.itemType ~= ItemType.WARLOCK_STAFF then
            return
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entity)

        if not PlayerFromCharacter then
            return nil
        end

        task.delay(1, function() -- line: 81
            -- upvalues: PlayerFromCharacter (copy), p2 (copy)
            p2:updateSoulStack(PlayerFromCharacter)
        end)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p4) -- line: 86
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), default (copy), TargetSelector (copy)
        if p4.userCharacter == Players.LocalPlayer.Character and p4.ability == AbilityId.WARLOCK_LINK then
            local v4 = TargetSelector:getTargetEntity()

            if not v4 or v4 == p2.target then
                return nil
            end

            default.Client:Get("WarlockLinkTarget"):CallServer({
                target = v4:getInstance()
            })
        end
    end)
    default.Client:Get("CreateWarlockLink"):Connect(function(p5) -- line: 100
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), EntityUtil (copy)
        local v5 = type(p5) ~= "table"
        local v6

        if v5 then
            v6 = v5
        else
            local v7 = typeof(p5.user) ~= "Instance"

            if v7 then
                v6 = v7
            else
                local v8 = not p5.user:IsA("Player") or p5.user.Parent ~= Players

                if v8 then
                    v6 = v8
                else
                    local v9 = typeof(p5.target) ~= "Instance"

                    if v9 then
                        v6 = v9
                    else
                        local v10 = not p5.target:IsA("Model") or not p5.target:IsDescendantOf(Workspace)

                        v6 = v10 or type(p5.isAlly) ~= "boolean"
                    end
                end
            end
        end

        if v6 then
            return nil
        end

        local v11 = EntityUtil:getEntity(p5.user)
        local v12 = EntityUtil:getEntity(p5.target)

        if v11 ~= nil then
            v11 = v11:isAlive()
        end

        local v13 = not v11

        if not v13 then
            v13 = not (if v12 == nil then v12 else v12:isAlive())
        end

        if v13 then
            return nil
        end

        p2:createLink(p5.user, v12, p5.isAlly)
    end)
    default.Client:Get("WarlockLinkRemove"):Connect(function(p6) -- line: 143
        -- upvalues: p2 (copy)
        local v14 = type(p6) ~= "table"

        if not v14 then
            v14 = typeof(p6.user) ~= "Instance" or not p6.user:IsA("Player")
        end

        if v14 then
            return nil
        end

        p2:removeLink(p6.user)
    end)
    Players.PlayerRemoving:Connect(function(p7) -- line: 158
        -- upvalues: p2 (copy)
        return p2:removeLink(p7)
    end)
    ClientSyncEvents.KitEquip:connect(function(p8) -- line: 168
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        if p8.player == Players.LocalPlayer and p8.kit == BedwarsKit.WARLOCK then
            if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARLOCK) then
                p2:mountStacksUI()
            else
                p2:unmountStacksUI()
            end
        end
    end)
    ClientSyncEvents.KitUnequip:connect(function(p9) -- line: 173
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        if p9.player == Players.LocalPlayer and p9.kit == BedwarsKit.WARLOCK then
            if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARLOCK) then
                p2:mountStacksUI()
            else
                p2:unmountStacksUI()
            end
        end
    end)

    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARLOCK) then
        p2:mountStacksUI()
    else
        p2:unmountStacksUI()
    end

    default.Client:Get("WarlockGainStack"):Connect(function(p10) -- line: 179
        -- upvalues: p2 (copy), KnitClient (copy), ReplicatedStorage (copy), EntityUtil (copy), ItemType (copy)
        local clone = ReplicatedStorage.Assets.Effects.WarlockSoul:Clone()
        local v15 = EntityUtil:getEntity(p10.warlock)

        if v15 ~= nil then
            v15 = v15:getHandItemInstanceFromCharacter()
        end

        if (if v15 == nil then v15 else v15.Name) ~= ItemType.WARLOCK_STAFF or not v15 then
            return nil
        end

        local Handle = v15:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("1")
        end

        if not Handle then
            return
        end

        KnitClient.Controllers.ReceiveItemEffectController:playEffect(clone, p10.fromPosition, function() -- line: 204
            -- upvalues: Handle (ref)
            return Handle.WorldCFrame
        end, 1)
        task.delay(1, function() -- line: 207
            -- upvalues: p10 (copy), p2 (copy)
            p2:updateSoulStack(p10.warlock)
        end)
    end)
end

function self.isRelevantItem(_, p12) -- line: 213
    -- upvalues: ItemType (copy)
    return p12.itemType == ItemType.WARLOCK_STAFF
end

function self.onEnable(p13, _, p15) -- line: 216
    -- upvalues: Flamework (copy), MobileTouchType (copy), KnitClient (copy), AbilityId (copy), WarlockBalance (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), TargetSelector (copy), TargetType (copy), images (copy)
    TargetSelector:enableTargetSelector(TargetType.ALL, {
        requireSight = true,
        distance = WarlockBalance.SELECTOR_RANGE + math.min(p13.energyStack * WarlockBalance.BOUNS_RANGE_PER_STACK, 21)
    })
    task.spawn(function() -- line: 221
        -- upvalues: p13 (copy), p15 (copy)
        return p13:setUpAnimation(p15)
    end)

    local warlock_staff_image = images.kits.warlock.warlock_staff_image
    local v17 = EntityUtil:getLocalPlayerEntity()

    if v17 then
        local v19 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v17:getInstance())]

        if v19.eldric then
            warlock_staff_image = v19.eldric.staffIcon
        end
    end

    p13.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.WARLOCK_LINK, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = warlock_staff_image
        }
    }):expect())

    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "WARLOCK",
        boundFunction = function(_, p17, _) -- boundFunction | line: 243
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p17 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.WARLOCK_LINK)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 251
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.WARLOCK_LINK)
            end
        }
    })

    p13.maid:GiveTask(v20)
end

function self.onDisable(p19) -- line: 258
    -- upvalues: ContextActionService (copy), TargetSelector (copy)
    TargetSelector:disableTargetSelector()
    p19.maid:DoCleaning()
    ContextActionService:UnbindAction("WARLOCK")
    p19:cleanUpAnimation()
end

function self.createLink(p20, p21, p22, p23) -- line: 264
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), Workspace (copy), bindFirstPersonAttachment (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), ItemType (copy)
    local v21 = p20.linkMap[p21]

    if not ((if v21 == nil then v21 else v21.target:getInstance()) == p22:getInstance() and v21.isAlly == p23 and v21.model.Parent ~= nil) then
        p20:removeLink(p21)

        local Character = p21.Character
        local v22 = p22:getInstance()

        if (if Character == nil then Character else Character:IsDescendantOf(Workspace)) and v22:IsDescendantOf(Workspace) then
            local v23 = EntityUtil:getEntity(p21)

            if v23 ~= nil then
                v23 = v23:getHandItemInstanceFromCharacter()
            end

            if (if v23 == nil then v23 else v23.Name) == ItemType.WARLOCK_STAFF then
                local Handle = v23:FindFirstChild("Handle")

                if Handle then
                    local v24 = Handle:FindFirstChild("1")

                    if if v24 == nil then v24 else v24:IsA("Attachment") then
                        local v25 = Maid.new()
                        local v26 = v22:FindFirstChild("BodyFrontAttachment", true)
                        local v27 = if v26 == nil then v26 else v26:IsA("Attachment")
                        local v28

                        if v27 then
                            v28 = v26
                        else
                            v26 = nil
                        end

                        if not v26 and v22.PrimaryPart then
                            v26 = make("Attachment", {
                                Parent = v22.PrimaryPart
                            })
                            v28 = v26
                            v25:GiveTask(v26)
                        end

                        if v26 then
                            local v29 = make("Model", {
                                Parent = if p21 == Players.LocalPlayer then Workspace else Character
                            })

                            v25:GiveTask(v29)

                            local Parts = Handle:FindFirstChild("Parts")

                            if Parts ~= nil then
                                Parts = Parts:GetChildren()
                            end

                            v25:GiveTask(function() -- line: 343
                                -- upvalues: Parts (ref)
                                if Parts == nil then
                                    return
                                end

                                local function v30(p24) -- line: 346
                                    if p24:IsA("BasePart") then
                                        p24.Material = Enum.Material.Plastic
                                    end
                                end

                                for v31, v32 in Parts do
                                    local _ = v31 - 1

                                    if v32:IsA("BasePart") then
                                        v32.Material = Enum.Material.Plastic
                                    end
                                end
                            end)
                            p20.linkMap[p21] = {
                                target = p22,
                                isAlly = p23,
                                model = v29,
                                maid = v25
                            }

                            local v33 = v24

                            if p21 == Players.LocalPlayer then
                                v25:GiveTask(bindFirstPersonAttachment(v24, function(p25) -- line: 367
                                    -- upvalues: ItemType (copy)
                                    if p25.Name ~= ItemType.WARLOCK_STAFF then
                                        return nil
                                    end

                                    local Handle = p25:FindFirstChild("Handle")

                                    if Handle ~= nil then
                                        Handle = Handle:FindFirstChild("1")
                                    end

                                    return if if Handle == nil then Handle else Handle:IsA("Attachment") then Handle else nil
                                end, function(p26) -- line: 381
                                    -- upvalues: v29 (copy), v33 (ref)
                                    v33 = p26

                                    for _, child in v29:GetChildren() do
                                        if child:IsA("Beam") then
                                            child.Attachment0 = p26
                                        end
                                    end
                                end))

                                for _, v35 in { Character, v22 } do
                                    v25:GiveTask(v35.AncestryChanged:Connect(function() -- line: 390
                                        -- upvalues: p20 (copy), p21 (copy), v35 (copy), Workspace (copy)
                                        if v35:IsDescendantOf(Workspace) then
                                            return
                                        end

                                        p20:removeLink(p21)
                                    end))
                                end
                            end

                            local v36 = AnimationUtil:playAnimation(p21, GameAnimationUtil:getAssetId(AnimationType.HALLOWEEN_BOSS_CAST))

                            if v36 ~= nil then
                                v36:AdjustSpeed(0.75)
                            end

                            if v36 then
                                v25:GiveTask(v36)
                            end

                            p20:setUpAudioTrack(p21, p23, v25)

                            if p21 == Players.LocalPlayer then
                                KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_TWIRLBLADE_ATTACK_2)

                                local PrimaryPart = Character.PrimaryPart

                                if PrimaryPart ~= nil then
                                    PrimaryPart = PrimaryPart.Position
                                end

                                local PrimaryPart2 = p22:getInstance().PrimaryPart

                                if PrimaryPart2 ~= nil then
                                    PrimaryPart2 = PrimaryPart2.Position
                                end

                                if PrimaryPart2 and PrimaryPart then
                                    Character:PivotTo(CFrame.new(PrimaryPart, PrimaryPart2))
                                end
                            end

                            local v37 = if p23 then 1 else -1

                            v25:GiveTask((task.spawn(function() -- line: 424
                                -- upvalues: p20 (copy), p21 (copy), v25 (copy), v28 (ref), v29 (copy), Parts (ref), v33 (ref), v37 (copy), make (copy), Players (copy), TweenService (copy), BedwarsImageId (copy)
                                local n1 = 0
                                local v38 = false

                                while true do
                                    if v38 then
                                        n1 += 1
                                    else
                                        v38 = true
                                    end

                                    if not (n1 < 5) or v29.Parent == nil then
                                        break
                                    elseif Parts and #Parts >= 10 then
                                        local v40 = Parts[n1 * 2 + 1]
                                        local v41 = Parts[n1 * 2 + 1 + 1]

                                        if v40:IsA("BasePart") then
                                            v40.Material = Enum.Material.Neon
                                        end

                                        if v41:IsA("BasePart") then
                                            v41.Material = Enum.Material.Neon
                                        end
                                    end

                                    local v42 = math.random(-1.5, 1.5)
                                    local v43 = ColorSequence.new(Color3.fromRGB(33, 247, 61))

                                    if p21 == Players.LocalPlayer then
                                        v43 = if p20.warning then ColorSequence.new(Color3.fromRGB(250, 163, 0)) else ColorSequence.new(Color3.fromRGB(33, 247, 61))
                                    elseif p21.Team ~= Players.LocalPlayer.Team then
                                        v43 = ColorSequence.new(Color3.fromRGB(250, 0, 0))
                                    end

                                    local v45 = TweenService:Create(make("Beam", {
                                        TextureSpeed = 0,
                                        Width0 = 0,
                                        Width1 = 0,
                                        FaceCamera = true,
                                        TextureLength = 0,
                                        Attachment0 = v33,
                                        Attachment1 = v28,
                                        Texture = BedwarsImageId.WHITE_BEAM_ARROW,
                                        Color = v43,
                                        Parent = v29,
                                        Transparency = NumberSequence.new(0, 0)
                                    }), TweenInfo.new(1.5), {
                                        TextureLength = 1,
                                        Width0 = 5,
                                        Width1 = 5,
                                        TextureSpeed = v37 * (math.random() + 0.5),
                                        CurveSize0 = v42,
                                        CurveSize1 = v42
                                    })

                                    v25:GiveTask(v45)
                                    v45:Play()
                                    task.wait(1.75)
                                end
                            end)))

                            if p21 == Players.LocalPlayer then
                                p20:initRangeIndicator(p22, v29, v25)
                            end

                            return
                        end

                        v25:DoCleaning()
                    end
                end
            end
        end
    end

    return nil
end

function self.removeLink(p27, p28) -- line: 489
    -- upvalues: Players (copy)
    local v46 = p27.linkMap[p28]

    p27.linkMap[p28] = nil

    if v46 ~= nil then
        v46.maid:DoCleaning()
    end

    if p28 == Players.LocalPlayer then
        p27.target = nil
        p27.warning = false
    end
end

function self.initRangeIndicator(p29, p30, p31, p32) -- line: 505
    -- upvalues: Players (copy), RunService (copy), WarlockBalance (copy)
    p29.target = p30
    p32:GiveTask(RunService.Heartbeat:Connect(function() -- line: 507
        -- upvalues: p29 (copy), p30 (copy), p31 (copy), Players (copy), WarlockBalance (copy)
        if not p29.target then
            return nil
        end

        local PrimaryPart = p30:getInstance().PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if PrimaryPart and Character then
            if (PrimaryPart - Character).Magnitude > WarlockBalance.SELECTOR_RANGE + p29.energyStack and not p29.warning then
                p29.warning = true
                p29:enableRangeWarning(p31)
            end

            if p29.warning and (PrimaryPart - Character).Magnitude < WarlockBalance.SELECTOR_RANGE + p29.energyStack then
                p29.warning = false
                p29:disableRangeWarning(p31)
            end

            return
        end

        p29:removeLink(Players.LocalPlayer)

        return nil
    end))
end

function self.enableRangeWarning(_, p34) -- line: 538
    local Children = p34:GetChildren()

    local function v47(p35) -- line: 540
        if p35:IsA("Beam") then
            p35.Transparency = NumberSequence.new(0.75, 0.75)
            p35.Color = ColorSequence.new(Color3.fromRGB(250, 163, 0))
        end
    end

    for v48, v49 in Children do
        v47(v49, v48 - 1, Children)
    end
end

function self.disableRangeWarning(_, p37) -- line: 550
    local Children = p37:GetChildren()

    local function v50(p38) -- line: 552
        if p38:IsA("Beam") then
            p38.Transparency = NumberSequence.new(0, 0)
            p38.Color = ColorSequence.new(Color3.fromRGB(33, 247, 61))
        end
    end

    for v51, v52 in Children do
        v50(v52, v51 - 1, Children)
    end
end

function self.updateStacksUI(p39) -- line: 562
    -- upvalues: src (copy), Players (copy), WarlockStaffDisplay (copy), images (copy)
    if p39.energyStackTree then
        local WarlockEnergy = Players.LocalPlayer:GetAttribute("WarlockEnergy")

        if WarlockEnergy == nil then
            WarlockEnergy = 0
        end

        p39.energyStack = WarlockEnergy

        local warlock_staff_image = images.kits.warlock.warlock_staff_image
        local Character = Players.LocalPlayer.Character

        if Character then
            local v53 = p39:getKitSkinData(Character)

            if v53 then
                warlock_staff_image = v53.staffIcon
            end
        end

        local energyStackTree = p39.energyStackTree

        if WarlockEnergy == nil then
            WarlockEnergy = 0
        end

        local t6 = {
            energyStacks = WarlockEnergy,
            icon = warlock_staff_image
        }

        src.update(energyStackTree, src.createElement(WarlockStaffDisplay, t6))
    end
end

function self.mountStacksUI(p40) -- line: 590
    -- upvalues: KnitClient (copy), src (copy), Players (copy), WarlockBalance (copy), BedwarsKit (copy), WarlockStaffDisplay (copy), images (copy)
    if p40.energyStackTree or p40.settingUpStackTree then
        return nil
    end

    p40.settingUpStackTree = true
    p40.energyStackUiSession += 1

    local energyStackUiSession = p40.energyStackUiSession

    task.spawn(function() -- line: 597
        -- upvalues: p40 (copy), energyStackUiSession (copy), KnitClient (copy), src (copy), Players (copy), WarlockBalance (copy), BedwarsKit (copy), WarlockStaffDisplay (copy), images (copy)
        local warlock_staff_image = images.kits.warlock.warlock_staff_image
        local Character = Players.LocalPlayer.Character

        if Character then
            local v54 = p40:getKitSkinData(Character)

            if v54 then
                warlock_staff_image = v54.staffIcon
            end
        end

        local WarlockEnergy = Players.LocalPlayer:GetAttribute("WarlockEnergy")

        if WarlockEnergy == nil then
            WarlockEnergy = 0
        end

        local v55 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(WarlockStaffDisplay, {
            energyStacks = math.clamp(WarlockEnergy, 0, WarlockBalance.MAX_ENERGY),
            icon = warlock_staff_image
        }))

        if energyStackUiSession ~= p40.energyStackUiSession or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARLOCK) then
            src.unmount(v55)

            if energyStackUiSession == p40.energyStackUiSession then
                p40.settingUpStackTree = false
            end

            return nil
        end

        p40.energyStackTree = v55
        p40.settingUpStackTree = false
        p40.energyStack = WarlockEnergy
        p40.energyStackUiMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("WarlockEnergy"):Connect(function() -- line: 625
            -- upvalues: p40 (copy)
            p40:updateStacksUI()
        end))
    end)
end

function self.unmountStacksUI(p41) -- line: 630
    -- upvalues: src (copy)
    p41.energyStackUiSession += 1
    p41.settingUpStackTree = false
    p41.energyStackUiMaid:DoCleaning()

    if p41.energyStackTree then
        src.unmount(p41.energyStackTree)
        p41.energyStackTree = nil
    end
end

function self.getKitSkinData(_, p43) -- line: 639
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local v57 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p43)]

    if v57.eldric then
        return v57.eldric
    end
end

function self.setUpAnimation(p44, p45) -- line: 646
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local v58 = Character:WaitForChild("Humanoid", 5)

    if not (v58 and p45()) then
        return nil
    end

    local v59 = false
    local v60

    p44.animationMaid:GiveTask(function() -- line: 658
        -- upvalues: v60 (ref)
        local v61 = v60

        if v61 ~= nil then
            v61:Stop()
        end

        local v62 = v60

        if v62 ~= nil then
            v62:Destroy()
        end
    end)
    p44.animationMaid:GiveTask(v58:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 668
        -- upvalues: LocalPlayer (copy), v58 (copy), v59 (ref), v60 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v58.MoveDirection.Magnitude > 0 and v58:GetState() == Enum.HumanoidStateType.Running and not v59 then
            local v63 = v60

            if v63 ~= nil then
                v63:Stop()
            end

            local v64 = v60

            if v64 ~= nil then
                v64:Destroy()
            end

            v60 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WARLOCK_WALK))

            local v65 = v60

            if v65 ~= nil then
                v65:AdjustSpeed(2)
            end

            v59 = true
        end

        if v58.MoveDirection.Magnitude ~= 0 or v58:GetState() ~= Enum.HumanoidStateType.Running then
            return
        end

        v59 = false

        local v66 = v60

        if v66 ~= nil then
            v66:Stop()
        end

        local v67 = v60

        if v67 ~= nil then
            v67:Destroy()
        end

        v59 = false
        v60 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.WARLOCK_IDLE))
    end))
end

function self.cleanUpAnimation(p46) -- line: 700
    p46.animationMaid:DoCleaning()
end

function self.setUpAudioTrack(p47, p48, p49, p50) -- line: 703
    -- upvalues: AudioCategory (copy), AudioManager (copy), EntityUtil (copy), GameSound (copy)
    local v68 = if p49 then GameSound.WARLOCK_HEAL_START else GameSound.WARLOCK_SIPHON_START
    local v69 = if p49 then GameSound.WARLOCK_HEAL_LOOP else GameSound.WARLOCK_SIPHON_LOOP
    local Character = p48.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v70 = EntityUtil:getEntity(p48)

    if v70 then
        local v71 = p47:getKitSkinData(v70:getInstance())

        if v71 then
            v68 = v71.drainCastSound
            v69 = v71.drainLoopSound
        end
    end

    if not p47.linkStartSoundCooldowns:has(p48) then
        p47.linkStartSoundCooldowns:set(p48, nil)
        p50:GiveTask(AudioManager:playAudio(v68, {
            position = Character.Position,
            category = AudioCategory.EFFECTS
        }))
    end

    p50:GiveTask((AudioManager:createAudioPlayer(v69, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.5,
        play = true,
        looping = true,
        category = AudioCategory.EFFECTS,
        parent = Character
    })))
end

function self.updateSoulStack(_, p52) -- line: 741
    -- upvalues: EntityUtil (copy), ItemType (copy)
    local v72 = EntityUtil:getEntity(p52)

    if v72 ~= nil then
        v72 = v72:getHandItemInstanceFromCharacter()
    end

    if (if v72 == nil then v72 else v72.Name) ~= ItemType.WARLOCK_STAFF or not v72 then
        return nil
    end

    local v73 = v72:WaitForChild("Handle", 3)
    local v74 = if p52 == nil then p52 else p52:GetAttribute("WarlockEnergy")

    if v74 == nil then
        v74 = 0
    end

    if v73 ~= nil then
        v73 = v73:WaitForChild("StackIndicator", 3)
    end

    if v73 then
        v73.Rate = v74
    end
end

KnitClient.CreateController(self.new())

return nil
