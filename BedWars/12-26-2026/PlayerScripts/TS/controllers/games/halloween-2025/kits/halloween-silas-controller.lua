-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, GameQueryUtil = out.AudioCategory, out.AudioManager, out.GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local AuraType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "rebellion-leader", "rebellion-leader-util").AuraType
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local HalloweenUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-util").HalloweenUpgradeUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    heal = GameSound.REBELLION_HEAL,
    attack = GameSound.REBELLION_ATTACK,
    shield = GameSound.REBELLION_SHIELD,
    gainStack = GameSound.REBELLION_GAIN_STACK,
    halloweenHex = GameSound.SILAS_HALLOWEEN_HEX,
    halloweenBuff = GameSound.SILAS_HALLOWEEN_BUFF
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "HalloweenSilasController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenSilasController"
    p1.abilityMounted = false
    p1.auraMap = {}
    p1.halloweenRadiusStackMap = {}
    p1.inited = false
end

function self.KnitStart(p2) -- line: 69
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 72
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AuraType (copy), HalloweenBalanceConfig (copy), HalloweenKit (copy), HalloweenUpgradeType (copy), HalloweenUpgradeUtil (copy), default2 (copy), StatusEffectType (copy), WeldUtil (copy)
    default2.Client:Get("HalloweenSetKit"):Connect(function(p4) -- line: 73
        -- upvalues: p3 (copy), HalloweenKit (copy)
        if not p3.inited then
            if p4.kit == HalloweenKit.REBELLION_LEADER then
                p3:mountABilityButton()
            end

            p3.inited = true
        end
    end)
    default2.Client:Get("UpdateRebellionAura"):Connect(function(p5) -- line: 81
        -- upvalues: p3 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AuraType (copy), WeldUtil (copy)
        local v3 = if p5.player.Character then KnitClient2.Controllers.KitController:getKitSkin(p5.player.Character) else BedwarsKitSkin.DEFAULT
        local v4 = p3:getRebellionLeaderSoundConfig(p5.player.Character)

        if p5.player == Players.LocalPlayer and p5.player.Character and p5.newAura then
            local rebellion_leader = BedwarsKitSkinMeta[v3].rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.flagModel
            end

            if rebellion_leader == nil then
                rebellion_leader = ReplicatedStorage.Assets.Effects.RebellionFlag
            end

            local clone = rebellion_leader:Clone()

            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REBELLION_WAVE_FLAG)
            clone.Parent = p5.player.Character
            WeldUtil:weldAccessory(p5.player.Character, clone)
            task.delay(1, function() -- line: 97
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end

        if p5.player.Team ~= Players.LocalPlayer.Team then
            return nil
        end

        p3:mountAuraEffect(p5.player)

        local Character = p5.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            if p5.newAura == AuraType.HEALING then
                AudioManager:playAudio(v4.heal, {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 0.5,
                    parent = Character
                })
            elseif p5.newAura == AuraType.DAMAGE then
                AudioManager:playAudio(v4.attack, {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 0.5,
                    parent = Character,
                    category = AudioCategory.EFFECTS
                })
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 126
        -- upvalues: p3 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p6.ability ~= AbilityId.REBELLION_SHIELD then
            return
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p6.userCharacter)
        local PrimaryPart = p6.userCharacter.PrimaryPart

        if PrimaryPart then
            AudioManager:playAudio(p3:getRebellionLeaderSoundConfig(p6.userCharacter).shield, {
                rollOffMaxDistance = 220,
                parent = PrimaryPart,
                category = AudioCategory.EFFECTS
            })
        end

        if PlayerFromCharacter then
            if PlayerFromCharacter == Players.LocalPlayer then
                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REBELLION_POINT_SWORD)
            end

            p3:releasePulse(PlayerFromCharacter)
        end
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p7) -- line: 145
        -- upvalues: p3 (copy), AudioCategory (copy), AudioManager (copy), EntityUtil (copy), StatusEffectType (copy)
        if p7.statusEffect ~= StatusEffectType.TRIUMPH then
            return nil
        end

        local v5 = EntityUtil:getPlayerFromEntityInstance(p7.entityInstance)

        if not (if v5 == nil then v5 else v5.Character) then
            return nil
        end

        AudioManager:playAudio(p3:getRebellionLeaderSoundConfig(v5.Character).gainStack, {
            volumeMultiplier = 0.5,
            category = AudioCategory.EFFECTS
        })
    end)
    default2.Client:Get("RebellionBuffAllyEffect"):Connect(function(p8) -- line: 162
        -- upvalues: ReplicatedStorage (copy), AuraType (copy)
        local v6 = if p8.auraType == AuraType.HEALING then Color3.new(0.22, 0.91, 0.05) else Color3.new(0.82, 0.91, 0.05)
        local players = p8.players

        local function v7(p9) -- line: 165
            -- upvalues: v6 (copy), ReplicatedStorage (copy)
            local clone = ReplicatedStorage.Assets.Effects.AuraParticle:Clone()
            local v8 = clone:WaitForChild("Specs", 1)
            local Character = p9.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not (Character and v8) then
                return nil
            end

            v8.Color = ColorSequence.new(v6)
            v8.Parent = Character
            v8:Emit(3)
            task.delay(1, function() -- line: 179
                -- upvalues: clone (copy), v8 (copy)
                v8:Destroy()
                clone:Destroy()
            end)
        end

        for v9, v10 in players do
            v7(v10, v9 - 1, players)
        end
    end)
    default2.Client:GetNamespace("Halloween2025Remotes"):Get("GiveSkillUpgrade"):Connect(function(p10) -- line: 189
        -- upvalues: p3 (copy), EntityUtil (copy), HalloweenBalanceConfig (copy), HalloweenUpgradeType (copy), HalloweenUpgradeUtil (copy)
        if p10.halloweenUpgradeType ~= HalloweenUpgradeType.SILAS_AURA_RADIUS then
            return
        end

        local v11 = EntityUtil:getEntity(p10.player)

        if not v11 then
            return nil
        end

        local v12 = v11:getPlayer()

        if not v12 then
            return nil
        end

        local v13 = HalloweenUpgradeUtil:getAbilityStacks(v12, p10.halloweenUpgradeType)

        p3.halloweenRadiusStackMap[p10.player] = v13

        local v14 = 1 + v13 * HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT / 100

        if p3.currentEffect then
            p3.currentEffect.Size = Vector3.new(v14 * p3.currentEffect.Size.X, p3.currentEffect.Size.Y, v14 * p3.currentEffect.Size.Z)
        end
    end)
    default2.Client:GetNamespace("Halloween2025Remotes"):Get("SilasHexActivate"):Connect(function(p11) -- line: 210
        -- upvalues: p3 (copy), AudioManager (copy), Players (copy), EntityUtil (copy)
        local v17 = Players.LocalPlayer == p11.player
        local v18 = EntityUtil:getEntity(p11.player)

        if v18 ~= nil then
            v18 = v18:getInstance()
        end

        local halloweenHex = p3:getRebellionLeaderSoundConfig(p11.player.Character).halloweenHex
        local PrimaryPart

        if not v17 then
            if v18 ~= nil then
                PrimaryPart = v18.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            else
                PrimaryPart = v18
            end
        end

        AudioManager:playAudio(halloweenHex, {
            position = PrimaryPart
        })
    end)
    default2.Client:GetNamespace("Halloween2025Remotes"):Get("SilasBuffActivate"):Connect(function(p12) -- line: 237
        -- upvalues: p3 (copy), AudioManager (copy), Players (copy), EntityUtil (copy)
        local v19 = Players.LocalPlayer == p12.player
        local v20 = EntityUtil:getEntity(p12.player)

        if v20 ~= nil then
            v20 = v20:getInstance()
        end

        local halloweenBuff = p3:getRebellionLeaderSoundConfig(p12.player.Character).halloweenBuff
        local PrimaryPart

        if not v19 then
            if v20 ~= nil then
                PrimaryPart = v20.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            else
                PrimaryPart = v20
            end
        end

        AudioManager:playAudio(halloweenBuff, {
            position = PrimaryPart
        })
    end)
    default2.Client:GetNamespace("Halloween2025Remotes"):Get("SilasEnemyHexed"):Connect(function(p13) -- line: 265
        -- upvalues: p3 (copy)
        task.delay(0.2, function() -- line: 266
            -- upvalues: p13 (copy), p3 (copy)
            p3:mountSilasHexedEffect(p13.entityInstance)
        end)
    end)
    default2.Client:GetNamespace("Halloween2025Remotes"):Get("SilasAllyBuffed"):Connect(function(p14) -- line: 270
        -- upvalues: p3 (copy)
        task.delay(0.2, function() -- line: 271
            -- upvalues: p14 (copy), p3 (copy)
            p3:mountSilasAllyBuffEffect(p14.entityInstance, p14.auraType)
        end)
    end)
end

function self.mountABilityButton(_) -- line: 276
    -- upvalues: Flamework (copy), AbilityId (copy), images (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.REBELLION_AURA_SWAP, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.rebellion_leader.abilities.rebellion_aura_swap_icon
        }
    }):expect()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.REBELLION_SHIELD, {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.rebellion_leader.abilities.rebellion_shield_icon
        }
    }):expect()
end

function self.mountSilasAllyBuffEffect(_, p17, p18) -- line: 290
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), AuraType (copy), WeldUtil (copy)
    if not p17 then
        return nil
    end

    local clone, clone2

    if p18 == AuraType.HEALING then
        clone2 = ReplicatedStorage.Assets.Effects.SilasHealBuffEffect:Clone()
        clone = clone2
    end

    if p18 == AuraType.DAMAGE then
        clone2 = ReplicatedStorage.Assets.Effects.SilasDamageBuffEffect:Clone()
        clone = clone2
    end

    if not clone2 then
        return nil
    end

    clone2.Parent = Workspace
    clone2.Massless = true
    clone2.CFrame = p17.HumanoidRootPart.CFrame
    WeldUtil:weldParts(p17.HumanoidRootPart, clone2)
    task.delay(2, function() -- line: 308
        -- upvalues: clone (ref)
        if clone then
            clone:Destroy()
        end
    end)
end

function self.mountSilasHexedEffect(_, p20) -- line: 314
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), WeldUtil (copy)
    if not p20 then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.SilasHexedEffect:Clone()

    clone.Parent = Workspace
    clone.Massless = true
    clone.CFrame = p20.HumanoidRootPart.CFrame
    WeldUtil:weldParts(p20.HumanoidRootPart, clone)
    task.delay(2, function() -- line: 323
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.mountAuraEffect(p21, p22) -- line: 327
    -- upvalues: GameQueryUtil (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), AuraType (copy), HalloweenBalanceConfig (copy)
    local v21 = p21.auraMap[p22]

    if v21 ~= nil then
        v21.maid:DoCleaning()
    end

    local LeaderAuraType = p22:GetAttribute("LeaderAuraType")
    local Character = p22.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local Character2 = Character

    if not Character then
        return nil
    end

    local v22 = 0

    if p21.halloweenRadiusStackMap[p22] ~= nil then
        local v23 = p21.halloweenRadiusStackMap[p22]

        if v23 == 0 or v23 ~= v23 or not v23 then
            return nil
        end

        v22 = 1 + v23 * HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT / 100
    end

    local clone

    if LeaderAuraType == AuraType.HEALING then
        local RebellionHealingAura = ReplicatedStorage.Assets.Effects.RebellionHealingAura
        local v24 = p21:getSkin(p22)

        if v24 then
            local v25 = BedwarsKitSkinMeta[v24]
            local rebellion_leader = v25.rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.auraEffect

                if rebellion_leader ~= nil then
                    rebellion_leader = rebellion_leader.healingAura
                end
            end

            if rebellion_leader then
                RebellionHealingAura = v25.rebellion_leader.auraEffect.healingAura
            end
        end

        clone = RebellionHealingAura:Clone()
    else
        if LeaderAuraType ~= AuraType.DAMAGE then
            return nil
        end

        local RebellionDamageAura = ReplicatedStorage.Assets.Effects.RebellionDamageAura
        local v26 = p21:getSkin(p22)

        if v26 then
            local v27 = BedwarsKitSkinMeta[v26]
            local rebellion_leader = v27.rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.auraEffect

                if rebellion_leader ~= nil then
                    rebellion_leader = rebellion_leader.damageAura
                end
            end

            if rebellion_leader then
                RebellionDamageAura = v27.rebellion_leader.auraEffect.damageAura
            end
        end

        clone = RebellionDamageAura:Clone()
    end

    local t7 = {
        clone
    }
    local v28 = #t7
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v28 + 1, t7)

    local function v29(p23) -- line: 400
        return p23:GetAttribute("FirstPersonVisible") == false
    end

    local v30 = false

    for v31, v32 in t7 do
        local _ = v31 - 1

        if v32:GetAttribute("FirstPersonVisible") == false then
            v30 = true
            break
        end
    end

    if p22 == Players.LocalPlayer and v30 then
        local Descendants = clone:GetDescendants()

        local function v33(p24) -- line: 415
            -- upvalues: CollectionService (copy)
            if p24:IsA("Beam") or p24:IsA("Trail") or p24:IsA("ParticleEmitter") or p24:IsA("BillboardGui") or p24:IsA("SurfaceGui") then
                p24:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p24, "FirstPersonHidden")
            end
        end

        for v34, v35 in Descendants do
            v33(v35, v34 - 1, Descendants)
        end
    end

    if v22 > 0 then
        local v36 = v22 * clone.Size.X
        local Y = clone.Size.Y
        local v37 = v22 * clone.Size.Z

        clone.Size = Vector3.new(v36, Y, v37)
    end

    clone.CanCollide = false
    clone.CanTouch = false
    clone.CanQuery = false
    GameQueryUtil:setQueryIgnored(clone, true)

    local v38 = Maid.new()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(Character.Position))
    v38:GiveTask(clone)
    v38:GiveTask(function() -- line: 436
        -- upvalues: p21 (copy)
        p21.currentEffect = nil
    end)

    local n1 = 0

    p21.auraMap[p22] = {
        maid = v38,
        effect = clone
    }

    if p22 == Players.LocalPlayer then
        local v39 = clone:WaitForChild("UI", 1)

        if v39 ~= nil then
            v39 = v39:WaitForChild("Logo", 1)
        end

        if v39 then
            v39.ImageTransparency = 0.5
        end
    end

    v38:GiveTask(RunService.Heartbeat:Connect(function(p25) -- line: 457
        -- upvalues: p21 (copy), p22 (copy), Character2 (ref), clone (ref), v38 (copy), n1 (ref)
        local Character = p22.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame
            end
        end

        Character2 = Character

        if not (Character2 and clone) then
            v38:DoCleaning()
            p21.auraMap[p22] = nil

            return nil
        end

        n1 += p25

        local Position = Character2.Position

        clone.Position = Position - Vector3.new(0, 3, 0)

        local _CFrame = clone.CFrame
        local v40 = CFrame.Angles(0, 0.006135923151542565, 0)

        clone.CFrame = _CFrame * v40
    end))
end

function self.releasePulse(p26, p27) -- line: 482
    -- upvalues: HalloweenUpgradeType (copy), HalloweenUpgradeUtil (copy)
    p26:SwordCrossEffect(p27)

    local v41 = p26.auraMap[p27]

    if v41 ~= nil then
        v41 = v41.effect
    end

    if not v41 then
        return
    end

    local v42 = v41:FindFirstChild("pulsing", true)

    if if v42 == nil then v42 else v42:IsA("ParticleEmitter") then
        v42:Emit(1)
    end

    if HalloweenUpgradeUtil:isActive(p27, HalloweenUpgradeType.SILAS_AURA_DEBUFF) then
        local v43 = v41:FindFirstChild("hexPulse", true)

        task.delay(0.2, function() -- line: 502
            -- upvalues: v43 (copy)
            local v44 = v43

            if v43 ~= nil then
                v44 = v43:IsA("ParticleEmitter")
            end

            if v44 then
                v43:Emit(1)
            end
        end)
    end

    local Children = v41:GetChildren()

    local function v45(p28) -- line: 513
        if not p28:IsA("ParticleEmitter") then
            return
        end

        p28.Enabled = true
        task.delay(6.5, function() -- line: 516
            -- upvalues: p28 (copy)
            p28.Enabled = false
        end)
    end

    for v46, v47 in Children do
        local _ = v46 - 1

        if v47:IsA("ParticleEmitter") then
            v47.Enabled = true
            task.delay(6.5, function() -- line: 516
                -- upvalues: v47 (copy)
                v47.Enabled = false
            end)
        end
    end
end

function self.SwordCrossEffect(_, p30) -- line: 526
    -- upvalues: InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy)
    local clone = ReplicatedStorage.Assets.Effects.SwordCross:Clone()
    local Character = p30.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position + Vector3.new(0, 9, 0)
        end
    end

    local Character2 = Character
    local CurrentCamera = Workspace.CurrentCamera
    local v48 = clone:WaitForChild("Left", 1)
    local v49 = clone:WaitForChild("Right", 1)

    if not (v48 and v49 and CurrentCamera and Character) then
        return nil
    end

    local CFramePosition = CurrentCamera.CFrame.Position
    local v50 = Vector3.new(0, Character.Y, 0)

    clone:PivotTo(CFrame.new(Character, CFramePosition * Vector3.new(1, 0, 1) + v50) * CFrame.Angles(0, 0, 0))
    clone.Parent = Workspace

    local connection = RunService.Heartbeat:Connect(function(_) -- line: 553
        -- upvalues: p30 (copy), clone (copy), Character2 (ref), CurrentCamera (copy)
        local Character = p30.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position + Vector3.new(0, 9, 0)
            end
        end

        Character2 = Character

        if not Character2 then
            return nil
        end

        local Character3 = Character2
        local CFramePosition = CurrentCamera.CFrame.Position
        local v51 = Vector3.new(0, Character2.Y, 0)

        clone:PivotTo(CFrame.new(Character3, CFramePosition * Vector3.new(1, 0, 1) + v51) * CFrame.Angles(0, 0, 0))
    end)

    task.delay(0.2, function() -- line: 576
        -- upvalues: clone (copy)
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart == nil then
            return
        end

        local Children = PrimaryPart:GetChildren()

        local function v52(p32) -- line: 580
            if p32:IsA("ParticleEmitter") then
                p32:Emit(15)
            end
        end

        for v53, v54 in Children do
            local _ = v53 - 1

            if v54:IsA("ParticleEmitter") then
                v54:Emit(15)
            end
        end
    end)
    task.delay(0.8, function() -- line: 590
        -- upvalues: clone (copy), connection (copy)
        clone:Destroy()
        connection:Disconnect()
    end)
    default(0.2, InQuad, function(p33) -- line: 594
        -- upvalues: v48 (copy)
        v48.Position = p33
    end, v48.CFrame.Position, clone.PrimaryPart.CFrame.Position)
    default(0.2, InQuad, function(p34) -- line: 597
        -- upvalues: v49 (copy)
        v49.Position = p34
    end, v49.CFrame.Position, clone.PrimaryPart.CFrame.Position)
end

function self.getSkin(_, p36) -- line: 601
    -- upvalues: KnitClient (copy)
    return if p36.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p36.Character) else nil
end

function self.getRebellionLeaderSoundConfig(_, p38) -- line: 608
    -- upvalues: KnitClient2 (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), t1 (copy)
    local v55 = if p38 then KnitClient2.Controllers.KitController:getKitSkin(p38) else BedwarsKitSkin.DEFAULT
    local t8 = {}

    for v56, v57 in t1 do
        t8[v56] = v57
    end

    local rebellion_leader = BedwarsKitSkinMeta[v55].rebellion_leader

    if rebellion_leader ~= nil then
        rebellion_leader = rebellion_leader.sound
    end

    if type(rebellion_leader) == "table" then
        for v58, v59 in rebellion_leader do
            t8[v58] = v59
        end
    end

    return t8
end

KnitClient.CreateController(self.new())

return nil
