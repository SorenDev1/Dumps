-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local lib = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "electric-arc", "lib")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "SpiritAssassinController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: Maid (copy), AnimationType (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SPIRIT_ASSASSIN, {
        animations = { AnimationType.DAGGER_CHARGE }
    })
    p1.Name = "SpiritAssassinController"
    p1.speedMaid = Maid.new()
    p1.spiritMap = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 69
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AbilityId (copy), EntityUtil (copy), QueueType (copy)
    Players.LocalPlayer:SetAttribute("UseKitAbility", true)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SPIRIT_ASSASSIN_TELEPORT, nil)

    local v4 = if KnitClient.Controllers.MatchController:getQueueType() == QueueType.SURVIVAL then "Penguins have soul?" else "Player's Soul"

    p3:GiveTask(KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionObjectText = "Teleport",
        interactionTag = "EvelynnSoul",
        instantActivation = true,
        maxActivationDistance = 120,
        interactionLabel = v4,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p4, p5, p6) -- onInteracted | line: 86
            -- upvalues: p2 (copy), Players (copy), EntityUtil (copy)
            if p4 ~= Players.LocalPlayer then
                return
            end

            local v5 = EntityUtil:getEntity(p4)

            if v5 ~= nil then
                v5 = v5:isAlive()
            end

            if not v5 then
                return nil
            end

            if (if p5 == nil then p5 else p5:IsA("Model")) and p2:useSpirit(p4, p5) then
                p6:Destroy()
            end
        end
    }))
end

function self.onKitLocalDeactivated(_) -- line: 110
end

function self.onKitReplicationActivated(p8, _) -- line: 112
    -- upvalues: KnitClient (copy), Players (copy), AnimationType (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), default2 (copy)
    default2.Client:OnEvent("SpawnSpiritOrb", function(p10) -- line: 113
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy)
        local DEFAULT = BedwarsKitSkin.DEFAULT
        local Character = p10.assassin.Character

        if Character then
            DEFAULT = KnitClient.Controllers.KitController:getKitSkin(Character)
        end

        local v6 = BedwarsKitSkinMeta[DEFAULT]

        if p10.assassin == Players.LocalPlayer and p10.soulOfPlayer then
            p8:cooldownIndicator(p10.soulOfPlayer, v6)
        end

        p8:spawnSpirit(p10.position, p10.secret, p10.assassin, v6)
    end)
    default2.Client:Get("SpiritAssassinSpeedUpdate"):Connect(function(p11) -- line: 125
        -- upvalues: p8 (copy), Players (copy)
        if p11.multiplier ~= 1 then
            return
        end

        p8.speedMaid:DoCleaning()

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character:SetAttribute("SpiritSpeedBuffApplied", false)
        end
    end)
    default2.Client:Get("SpiritAssassinUseSpirit"):Connect(function(p12) -- line: 134
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), AnimationType (copy)
        local v7 = math.abs(p12.player.UserId)

        p8:playChargeAnimation(AnimationType.DAGGER_CHARGE, p12.player)

        if p12.player == Players.LocalPlayer then
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_DAGGER_CHARGE)
        end

        local v8 = p8.spiritMap[v7]

        p8.spiritMap[v7] = nil

        if v8 ~= nil then
            v8:Destroy()
        end
    end)
    default2.Client:Get("SpiritAssassinLanded"):Connect(function(p13) -- line: 147
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), AnimationType (copy)
        local Character = p13.player.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame().Position
        end

        if Character then
            p8:createTrail(p13.originalPosition, Character)
        end

        p8:playSlashAnimation(p13.player)

        if p13.player == Players.LocalPlayer then
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_DAGGER_SLASH)
        end
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 162
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 164
end

function self.onAbilityUsed(_, _, _) -- line: 166
end

function self.playChargeAnimation(_, p22, p23) -- line: 168
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), InventoryUtil (copy), ItemType (copy), ItemUtil (copy), GameSound (copy), WeldUtil (copy)
    local v9 = EntityUtil:getEntity(p23)
    local v10 = if v9 == nil then v9 else v9:getInstance()
    local DEFAULT = BedwarsKitSkin.DEFAULT

    if v10 then
        DEFAULT = KnitClient.Controllers.KitController:getKitSkin(v10)
    end

    local spiritAssassin = BedwarsKitSkinMeta[DEFAULT].spiritAssassin
    local v11 = if spiritAssassin == nil then spiritAssassin else spiritAssassin.daggerChargeSound

    if v11 == nil then
        v11 = GameSound.SPIRIT_DAGGER_CHARGE
    end

    local Character = p23.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame().Position
    end

    AudioManager:playAudio(v11, {
        position = Character,
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        category = AudioCategory.EFFECTS
    })

    local v12 = AnimationUtil:playAnimation(p23, GameAnimationUtil:getAssetId(p22))

    if v12 ~= nil then
        v12:AdjustSpeed(0.8)
    end

    local v13 = if v9 == nil then v9 else v9:getInstance():GetAttribute("Dagger")

    if v13 ~= 0 and v13 == v13 and v13 ~= "" and v13 then
        return nil
    end

    if v9 ~= nil then
        v9:getInstance():SetAttribute("Dagger", true)
    end

    local v14 = InventoryUtil.getHandItem(p23)
    local SPIRIT_DAGGER = ItemType.SPIRIT_DAGGER
    local v15 = if spiritAssassin == nil then spiritAssassin else spiritAssassin.dagger
    local v16 = ItemUtil.createItemInstance(SPIRIT_DAGGER, 1, v15)
    local SPIRIT_DAGGER_LEFT = ItemType.SPIRIT_DAGGER_LEFT
    local v17 = if spiritAssassin == nil then spiritAssassin else spiritAssassin.daggerLeft
    local v18 = ItemUtil.createItemInstance(SPIRIT_DAGGER_LEFT, 1, v17)
    local SPIRIT_DAGGER2 = ItemType.SPIRIT_DAGGER

    if spiritAssassin ~= nil then
        spiritAssassin = spiritAssassin.dagger
    end

    local v19 = ItemUtil.createItemInstance(SPIRIT_DAGGER2, 1, spiritAssassin)

    if v9 ~= nil then
        local v20 = v9:getHandItemInstanceFromCharacter()

        if v20 ~= nil then
            v20:Destroy()
        end
    end

    if p23 == Players.LocalPlayer then
        KnitClient2.Controllers.ViewmodelController:setHeldItem(v19)
    end

    if v9 ~= nil then
        local v21 = v9:getHumanoid()

        if v21 ~= nil then
            v21:AddAccessory(v18)
        end
    end

    if v9 ~= nil then
        local v22 = v9:getHumanoid()

        if v22 ~= nil then
            v22:AddAccessory(v16)
        end
    end

    local v23 = false

    v16.Destroying:Connect(function() -- line: 264
        -- upvalues: v18 (copy), v23 (ref)
        if v23 then
            return nil
        end

        v23 = true
        v18:Destroy()
    end)
    v18.Destroying:Connect(function() -- line: 271
        -- upvalues: v16 (copy), v23 (ref)
        if v23 then
            return nil
        end

        v23 = true
        v16:Destroy()
    end)
    WeldUtil:weldCharacterAccessories(p23.Character)
    task.delay(1.5, function() -- line: 280
        -- upvalues: p23 (copy), v9 (copy), v14 (copy), v16 (copy), v18 (copy), KnitClient2 (copy), Players (copy), ItemUtil (copy), WeldUtil (copy)
        local v24 = v9

        if v9 ~= nil then
            v24 = v9:getHandItemInstanceFromCharacter()

            if v24 ~= nil then
                v24 = v24.Name
            end
        end

        if v24 ~= nil or not v14 then
            return
        end

        if v9 ~= nil then
            v9:getInstance():SetAttribute("Dagger", false)
        end

        v16:Destroy()
        v18:Destroy()

        local v25 = ItemUtil.createItemInstance(v14.itemType, 1, v14.itemSkin)
        local v26 = ItemUtil.createItemInstance(v14.itemType, 1, v14.itemSkin)

        if p23 == Players.LocalPlayer then
            KnitClient2.Controllers.ViewmodelController:setHeldItem(v26)
        end

        if v9 ~= nil then
            local v27 = v9:getHumanoid()

            if v27 ~= nil then
                v27:AddAccessory(v25)
            end
        end

        WeldUtil:weldCharacterAccessories(p23.Character)
    end)
end

function self.playSlashAnimation(_, p25) -- line: 315
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InOutExpo (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), GameSound (copy), ModelUtil (copy)
    local v28 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.DAGGER_SLASH))

    if v28 ~= nil then
        v28:AdjustSpeed(0.8)
    end

    local v29 = EntityUtil:getEntity(p25)

    if not v29 then
        return nil
    end

    local v30 = if v29 == nil then v29 else v29:getInstance()
    local DEFAULT = BedwarsKitSkin.DEFAULT

    if v30 then
        DEFAULT = KnitClient.Controllers.KitController:getKitSkin(v30)
    end

    local spiritAssassin = BedwarsKitSkinMeta[DEFAULT].spiritAssassin
    local v31 = if spiritAssassin == nil then spiritAssassin else spiritAssassin.daggerSlashSound

    if v31 == nil then
        v31 = GameSound.SPIRIT_DAGGER_SLASH
    end

    local Character = p25.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame().Position
    end

    AudioManager:playAudio(v31, {
        position = Character,
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        category = AudioCategory.EFFECTS
    })

    local Effects = ReplicatedStorage.Assets.Effects

    if spiritAssassin ~= nil then
        spiritAssassin = spiritAssassin.spinEffect
    end

    if spiritAssassin == nil then
        spiritAssassin = "DaggerSpin"
    end

    local v32 = Effects:FindFirstChild(spiritAssassin)

    if not (if v32 == nil then v32 else v32:IsA("Model")) then
        v32 = Effects.DaggerSpin
    end

    local clone = v32:Clone()

    clone:PivotTo(v29:getInstance():GetPrimaryPartCFrame())
    scaleModel(clone, 0.04)
    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    ModelUtil.tweenModelSize(clone, 0, InOutExpo, 10)
    task.delay(0.3, function() -- line: 380
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.spawnSpirit(p26, p27, p28, p29, p30) -- line: 384
    -- upvalues: RuntimeLib (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BalanceFile (copy)
    if p29 ~= Players.LocalPlayer then
        return nil
    end

    local v33 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v33 then
        default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Assets")

        return nil
    end

    local v34 = v33:WaitForChild("Misc", 3)

    if not v34 then
        default.Warn("Timed out waiting for " .. v33:GetFullName() .. ".Misc")

        return nil
    end

    local spiritAssassin = p30.spiritAssassin

    if spiritAssassin ~= nil then
        spiritAssassin = spiritAssassin.orbModelName
    end

    if spiritAssassin == nil then
        spiritAssassin = "SpiritOrb"
    end

    local v35 = v34:WaitForChild(spiritAssassin, 10)

    if v35 then
        local clone = v35:Clone()

        clone:PivotTo(CFrame.new(p27))
        clone.Parent = Workspace

        if p28 == "" then
            local v36 = math.abs(p29.UserId)

            p26.spiritMap[v36] = clone
            RuntimeLib.Promise.delay(BalanceFile.SpiritAssassinKit.SPIRIT_ASSASSIN_ORB_LIFETIME):andThen(function() -- line: 429
                -- upvalues: clone (copy)
                if clone.Parent then
                    clone:Destroy()
                end
            end)

            return nil
        end

        clone:SetAttribute("SpiritSecret", p28)
        CollectionService:AddTag(clone, "EvelynnSoul")
        RuntimeLib.Promise.delay(BalanceFile.SpiritAssassinKit.SPIRIT_ASSASSIN_ORB_LIFETIME):andThen(function() -- line: 440
            -- upvalues: clone (copy)
            if clone.Parent then
                clone:Destroy()
            end
        end)

        return
    end

    local FullName = v34:GetFullName()
    local spiritAssassin2 = p30.spiritAssassin

    if spiritAssassin2 ~= nil then
        spiritAssassin2 = spiritAssassin2.orbModelName
    end

    if spiritAssassin2 == nil then
        spiritAssassin2 = "SpiritOrb"
    end

    default.Warn("Timed out waiting for " .. FullName .. "." .. spiritAssassin2)

    return nil
end

function self.useSpirit(p31, p32, p33) -- line: 447
    -- upvalues: KnitClient (copy), Players (copy), BalanceFile (copy), EntityUtil (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v37 = EntityUtil:getEntity(p32)

    if v37 ~= nil then
        v37 = v37:getInstance()
    end

    if v37 and StatusEffectUtil:isActive(v37, StatusEffectType.GROUNDED) or v37 and StatusEffectUtil:isActive(v37, StatusEffectType.FROSTED) then
        return false
    end

    local SpiritSecret = p33:GetAttribute("SpiritSecret")
    local v38 = default2.Client:Get("UseSpirit"):CallServer({
        secret = SpiritSecret
    })

    if v38 then
        local SpiritAssassinSpeedStart

        task.delay(0.7, function() -- line: 465
            -- upvalues: p31 (copy), p32 (copy), p33 (copy), SpiritAssassinSpeedStart (ref), KnitClient (copy), Players (copy), BalanceFile (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetAttribute("SpiritSpeedBuffApplied")
            end

            if Character == 0 or Character ~= Character or Character == "" or not Character then
                p31.speedMaid:DoCleaning()
                p31.speedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                    moveSpeedMultiplier = BalanceFile.SpiritAssassinKit.SPIRIT_ASSASSIN_SPEED_MODIFIER
                }))

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character:SetAttribute("SpiritSpeedBuffApplied", true)
                end
            end

            p33:Destroy()
            SpiritAssassinSpeedStart = p32:GetAttribute("SpiritAssassinSpeedStart")
        end)
        task.delay(BalanceFile.SpiritAssassinKit.SPIRIT_ASSASSIN_SPEED_DURATION + 0.7, function() -- line: 484
            -- upvalues: p31 (copy), p32 (copy), SpiritAssassinSpeedStart (ref), Players (copy)
            if p32:GetAttribute("SpiritAssassinSpeedStart") ~= SpiritAssassinSpeedStart then
                return
            end

            p31.speedMaid:DoCleaning()

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:SetAttribute("SpiritSpeedBuffApplied", false)
            end
        end)
    end

    if v38 == nil then
        v38 = false
    end

    return v38
end

function self.cooldownIndicator(_, p35, p36) -- line: 500
    -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    p35:SetAttribute("SpiritCooldown", true)

    local Effects = ReplicatedStorage.Assets.Effects
    local spiritAssassin = p36.spiritAssassin

    if spiritAssassin ~= nil then
        spiritAssassin = spiritAssassin.spiritDaggerIndicator
    end

    if spiritAssassin == nil then
        spiritAssassin = "SpiritDagger"
    end

    local clone = Effects[spiritAssassin]:Clone()

    clone.Parent = Workspace
    GameQueryUtil:setQueryIgnored(clone, true)
    task.delay(30, function() -- line: 514
        -- upvalues: p35 (copy), clone (copy)
        clone:Destroy()
        p35:SetAttribute("SpiritCooldown", false)
    end)

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p37) -- line: 520
        -- upvalues: p35 (copy), clone (copy), n1 (ref), connection (ref)
        n1 += p37

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart then
            local v39 = p35

            if p35 ~= nil then
                v39 = p35.Character
            end

            PrimaryPart = v39
        end

        if not PrimaryPart then
            clone:Destroy()
            connection:Disconnect()

            return
        end

        debug.profilebegin("spin-spirit-indicator")

        local PrimaryPart2 = p35.Character.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.CFrame.Position
        end

        if not PrimaryPart2 then
            return nil
        end

        local v40 = PrimaryPart2 + Vector3.new(0, 7, 0)

        clone:PivotTo(CFrame.new(v40) * CFrame.Angles(3.141592653589793, n1 * 3.141592653589793 / 2, 0))
        debug.profileend()
    end)
    p35:GetAttributeChangedSignal("SpiritCooldown"):Connect(function() -- line: 553
        -- upvalues: p35 (copy), clone (copy)
        local SpiritCooldown = p35:GetAttribute("SpiritCooldown")

        if SpiritCooldown == 0 or SpiritCooldown ~= SpiritCooldown or SpiritCooldown == "" or not SpiritCooldown then
            clone:Destroy()
        end
    end)
end

function self.createTrail(_, p39, p40) -- line: 560
    -- upvalues: lib (copy), Maid (copy), make (copy), Workspace (copy)
    local v43 = make("Attachment", {
        Parent = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Position = p39,
            Parent = Workspace
        })
    })
    local v45 = make("Attachment", {
        Parent = make("Part", {
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Position = p40,
            Parent = Workspace
        })
    })
    local v46 = lib.link(v45, v43, Color3.fromRGB(180, 128, 255))
    local v47 = Maid.new()

    v47:GiveTask(v46)
    task.delay(0.3, function() -- line: 588
        -- upvalues: v43 (copy), v45 (copy), v46 (copy), v47 (copy)
        v46:Destroy()
        v43:Destroy()
        v45:Destroy()
        v47:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
