-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager, WatchCollectionTag = out.AudioCategory, out.AnimationUtil, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v1.SorcererBalance, v1.SorcererTier
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-util").HalloweenUpgradeUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local SorcererKit = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "kit", "kits", "sorcerer", "ui", "spell-tracker").SorcererKit
local t1 = {
    ExplosionType.SORCERER_EXPLOSION_1,
    ExplosionType.SORCERER_EXPLOSION_2,
    ExplosionType.SORCERER_EXPLOSION_3
}
local v2 = Color3.fromRGB(89, 149, 182)
local t2 = {
    UPGRADE_1 = GameSound.SORCERER_SPELL_UPGRADES,
    UPGRADE_2 = GameSound.SORCERER_SPELL_UPGRADES,
    UPGRADE_3 = GameSound.SORCERER_SPELL_UPGRADES,
    SHOT = GameSound.SORCERER_PROJECTILE_SHOOT,
    HIT = GameSound.SORCERER_PROJECTILE_HIT,
    CHARGE_LOOP = GameSound.SORCERER_SPELL_CHARGING_LOOP
}
local t3 = {
    UPGRADE_1 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_1,
    UPGRADE_2 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_2,
    UPGRADE_3 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_3,
    SHOT = GameSound.SORCERER_ICE_PROJECTILE_SHOT,
    HIT = GameSound.SORCERER_ICE_PROJECTILE_HIT,
    CHARGE_LOOP = GameSound.SORCERER_ICE_CHARGE_LOOP
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 62
        return "HalloweenDeathAdarController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 68
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 72
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenDeathAdarController"
    p1.spellEffectMaidMap = {}
    p1.inited = false
end

function self.KnitStart(p2) -- line: 78
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 81
    -- upvalues: Players (copy), ClientSyncEvents (copy), AbilityId (copy), HalloweenKit (copy), default2 (copy)
    default2.Client:Get("HalloweenSetKit"):Connect(function(p4) -- line: 82
        -- upvalues: p3 (copy), HalloweenKit (copy)
        if not p3.inited then
            if p4.kit == HalloweenKit.SORCERER then
                p3:initKit()
            end

            p3.inited = true
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 90
        -- upvalues: p3 (copy), Players (copy), AbilityId (copy)
        if p5.ability ~= AbilityId.SORCERER_PROJECTILE_FIRE and p5.ability ~= AbilityId.SORCERER_PROJECTILE_CANCEL then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.userCharacter)

        if not PlayerFromCharacter then
            return nil
        end

        p3:endSpellCastEffects(PlayerFromCharacter)
    end)
end

function self.initKit(p6) -- line: 101
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), HalloweenKit (copy), HalloweenUpgradeUtil (copy), default2 (copy), EffectUtil (copy), SorcererKit (copy), t1 (copy), t2 (copy), t3 (copy)
    local v5 = Maid.new()
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v7 = src2.mount(src2.createElement(SorcererKit), v6)

    v5:GiveTask(function() -- line: 109
        -- upvalues: v7 (copy), src2 (copy)
        src2.unmount(v7)
    end)
    KnitClient.Controllers.HalloweenAbilityDeathAdderTreeController:enableHalloweenAbility()
    v5:GiveTask(WatchCollectionTag("alchemy_crystal", function(p7) -- line: 113
        -- upvalues: p6 (copy)
        p6:recolorCrystal(p7)
    end))

    for v8, v9 in (CollectionService:GetTagged("alchemy_crystal")) do
        local _ = v8 - 1

        p6:recolorCrystal(v9)
    end

    v5:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p8) -- line: 123
        -- upvalues: p6 (copy), Players (copy), HalloweenKit (copy), HalloweenUpgradeUtil (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.entityInstance)

        if not PlayerFromCharacter or not HalloweenUpgradeUtil:isHalloweenKit(PlayerFromCharacter, HalloweenKit.SORCERER) then
            return nil
        end

        p6:endSpellCastEffects(PlayerFromCharacter)
    end))
    v5:GiveTask(ClientSyncEvents.ExplosionEffect:connect(function(p9) -- line: 133
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy)
        local explosionType = p9.explosionType

        if table.find(t1, explosionType) == nil then
            return nil
        end

        local v10 = p9.extraData == "sorcererIceExplosion"

        AudioManager:playAudio(if v10 then t3.HIT else t2.HIT, {
            rollOffMaxDistance = 250,
            position = p9.position
        })

        local clone = if v10 then ReplicatedStorage.Assets.Effects.IceSorcererExplosion:Clone() else ReplicatedStorage.Assets.Effects.SorcererExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p9.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end))
    v5:GiveTask(default2.Client:Get("PlaySorcererSpellEffects"):Connect(function(p10) -- line: 151
        -- upvalues: p6 (copy)
        p6:playSpellCastEffects(p10.sorcerer)
    end))
    v5:GiveTask(default2.Client:Get("EndSorcererSpellEffects"):Connect(function(p11) -- line: 154
        -- upvalues: p6 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        p6:endSpellCastEffects(p11.sorcerer)

        if not p11.projectileFired then
            return nil
        end

        local Character = p11.sorcerer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if Character then
            AudioManager:playAudio(p6:getSounds(p11.sorcerer).SHOT, {
                position = Character,
                category = AudioCategory.EFFECTS
            })
        end

        if p11.sorcerer ~= Players.LocalPlayer then
            return nil
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame.LookVector
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:GetPivot()
        end

        if CurrentCamera and Character2 then
            local CharacterPosition, CharacterPosition2 = Character2.Position, Character2.Position
            local v11 = CurrentCamera * 10
            local v12 = CFrame.new(CharacterPosition, CharacterPosition2 + v11)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:PivotTo(v12)
            end
        end

        AnimationUtil:playAnimation(p11.sorcerer.Character.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.COMET_VOLLEY_COMET_FIRED), {
            looped = false
        })
    end))
end

function self.playSpellCastEffects(p12, p13) -- line: 200
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SorcererBalance (copy), SorcererTier (copy), BedwarsKitSkin (copy)
    local Character = p13.Character

    if not Character then
        return nil
    end

    local Character2 = p13.Character

    if Character2 ~= nil then
        Character2 = Character2:GetPivot().LookVector.Unit
    end

    if not Character2 then
        return nil
    end

    local Character3 = p13.Character

    if Character3 ~= nil then
        Character3 = Character3:GetPivot().Position
    end

    if not Character3 then
        return nil
    end

    local v13 = Character2 * 3
    local v14 = CFrame.new(Character3 + v13, Character3 + Character2)
    local clone = if KnitClient2.Controllers.KitController:getKitSkin(Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then ReplicatedStorage.Assets.Effects.IceSorcererSpellCast:Clone() else ReplicatedStorage.Assets.Effects.SorcererSpellCast:Clone()

    clone.Parent = Workspace
    clone.CFrame = v14
    make("WeldConstraint", {
        Part0 = Character.PrimaryPart,
        Part1 = clone,
        Parent = clone
    })

    local v15 = p12.spellEffectMaidMap[p13] or Maid.new()

    v15:GiveTask(clone)
    p12.spellEffectMaidMap[p13] = v15

    local CHARGE_LOOP = p12:getSounds(p13).CHARGE_LOOP
    local Character4 = p13.Character

    if Character4 ~= nil then
        Character4 = Character4.PrimaryPart
    end

    v15:GiveTask(AudioManager:playAudio(CHARGE_LOOP, {
        parent = Character4,
        position = Character3,
        looped = true,
        category = AudioCategory.EFFECTS
    }))

    local Specs, EnergyPull1, EnergyPull2 = clone.ChargeUpParticles.Specs, clone.ChargeUpParticles.EnergyPull1, clone.ChargeUpParticles.EnergyPull2
    local MagicCircle = clone.MagicCircle1.MagicCircle
    local MagicCircle2 = clone.MagicCircle2.MagicCircle
    local MagicCircle3 = clone.MagicCircle3.MagicCircle

    if p13 == Players.LocalPlayer then
        CollectionService:AddTag(Specs, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull1, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle3, "FirstPersonHidden")
    end

    local UPGRADE_1 = p12:getSounds(p13).UPGRADE_1
    local Character5 = p13.Character

    if Character5 ~= nil then
        Character5 = Character5.PrimaryPart
    end

    local t8 = {
        parent = Character5,
        position = Character3
    }

    t8.category = AudioCategory.EFFECTS

    local v16 = AudioManager:playAudioPlayer(UPGRADE_1, t8)

    v16:Stop()
    v15:GiveTask(v16)

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local CrystalsCollected = p13:GetAttribute("CrystalsCollected")

    if CrystalsCollected == 0 or CrystalsCollected ~= CrystalsCollected or not CrystalsCollected then
    end

    local v17 = true
    local v18 = false
    local v19 = false
    local n1 = 3.5
    local v20 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
    local v21 = SorcererBalance.getSorcererTierData(v20)

    if v20 == SorcererTier.TIER_5 then
        v19 = true
        v18 = true
        MagicCircle3.Lifetime = NumberRange.new(120)
        MagicCircle3.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
    elseif v20 == SorcererTier.TIER_4 or v20 == SorcererTier.TIER_3 then
        v18 = true
        MagicCircle2.Lifetime = NumberRange.new(120)
        MagicCircle2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
        n1 = 2.5
    else
        MagicCircle.Lifetime = NumberRange.new(120)
        MagicCircle.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
        n1 = 1.5
    end

    local v22 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    v15:GiveTask((RunService.Heartbeat:Connect(function() -- line: 315
        -- upvalues: Specs (copy), EnergyPull1 (copy), EnergyPull2 (copy), MagicCircle (copy), MagicCircle2 (copy), MagicCircle3 (copy), v16 (copy), ServerTimeNow (copy), v17 (ref), v18 (ref), v19 (ref), n1 (ref), v21 (copy), v22 (ref), KnitClient (copy), Workspace (copy)
        local v23 = Workspace:GetServerTimeNow() - ServerTimeNow

        if v21.secCharge < v23 and v17 then
            v22 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v22 == 1 then
                MagicCircle:Emit(1)
            end

            v17 = false
            Specs.Rate += 10
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
            v16:Play()
        end

        if v21.secCharge < v23 and v18 then
            v22 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v22 == 1 then
                MagicCircle2:Emit(1)
            end

            v18 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if v21.secCharge < v23 and v19 then
            v22 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v22 == 1 then
                MagicCircle3:Emit(1)
            end

            v19 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if n1 < v23 then
            v16:Stop()
        end
    end)))
end

function self.endSpellCastEffects(p14, p15) -- line: 356
    local v24 = p14.spellEffectMaidMap[p15]

    if v24 ~= nil then
        v24:DoCleaning()
    end
end

function self.getSounds(_, p17) -- line: 365
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), t2 (copy), t3 (copy)
    if p17.Character and KnitClient.Controllers.KitController:getKitSkin(p17.Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return t3
    end

    return t2
end

function self.recolorCrystal(_, p19) -- line: 375
    -- upvalues: KnitClient2 (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy), v2 (copy)
    if not Players.LocalPlayer.Character or not isUsingKit(Players.LocalPlayer, BedwarsKit.SORCERER) then
        return nil
    end

    if KnitClient2.Controllers.KitController:getKitSkin(Players.LocalPlayer.Character) ~= BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return
    end

    local Descendants = p19:GetDescendants()

    local function v25(p20) -- line: 385
        -- upvalues: v2 (copy)
        if p20:IsA("MeshPart") or p20:IsA("PointLight") then
            p20.Color = v2
        end
    end

    for v26, v27 in Descendants do
        local _ = v26 - 1

        if v27:IsA("MeshPart") or v27:IsA("PointLight") then
            v27.Color = v2
        end
    end
end

KnitClient.CreateController(self.new())

return nil
