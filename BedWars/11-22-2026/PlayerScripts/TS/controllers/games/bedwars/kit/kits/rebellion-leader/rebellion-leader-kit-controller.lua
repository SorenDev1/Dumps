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
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local AuraType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "rebellion-leader", "rebellion-leader-util").AuraType
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local HalloweenAbilityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-util").HalloweenAbilityUtil
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local t1 = {
    heal = GameSound.REBELLION_HEAL,
    attack = GameSound.REBELLION_ATTACK,
    shield = GameSound.REBELLION_SHIELD,
    gainStack = GameSound.REBELLION_GAIN_STACK,
    halloweenHex = GameSound.SILAS_HALLOWEEN_HEX,
    halloweenBuff = GameSound.SILAS_HALLOWEEN_BUFF
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "RebellionLeaderKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.REBELLION_LEADER)
    p1.Name = "RebellionLeaderKitController"
    p1.abilityMounted = false
    p1.auraMap = {}
    p1.halloweenRadiusStackMap = {}
    p1.abilityMaid = Maid.new()
end

function self.onKitLocalActivated(p2, _) -- line: 68
    if p2.abilityMounted then
        return nil
    end

    p2.abilityMounted = true
    p2:mountABilityButton()
end

function self.onKitLocalDeactivated(p4) -- line: 75
    p4.abilityMaid:DoCleaning()
    p4.abilityMounted = false
end

function self.onKitReplicationActivated(p5, p6) -- line: 79
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AuraType (copy), HalloweenAbilityType (copy), HalloweenAbilityUtil (copy), HalloweenBalanceConfig (copy), default2 (copy), StatusEffectType (copy), WeldUtil (copy)
    p6:GiveTask(default2.Client:Get("UpdateRebellionAura"):Connect(function(p7) -- line: 80
        -- upvalues: p5 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AuraType (copy), WeldUtil (copy)
        local v3 = if p7.player.Character then KnitClient2.Controllers.KitController:getKitSkin(p7.player.Character) else BedwarsKitSkin.DEFAULT
        local v4 = p5:getRebellionLeaderSoundConfig(p7.player.Character)

        if p7.player == Players.LocalPlayer and p7.player.Character and p7.newAura then
            local rebellion_leader = BedwarsKitSkinMeta[v3].rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.flagModel
            end

            if rebellion_leader == nil then
                rebellion_leader = ReplicatedStorage.Assets.Effects.RebellionFlag
            end

            local clone = rebellion_leader:Clone()

            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REBELLION_WAVE_FLAG)
            clone.Parent = p7.player.Character
            WeldUtil:weldAccessory(p7.player.Character, clone)
            task.delay(1, function() -- line: 96
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end

        if p7.player.Team ~= Players.LocalPlayer.Team then
            return nil
        end

        p5:mountAuraEffect(p7.player)

        local Character = p7.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            if p7.newAura == AuraType.HEALING then
                AudioManager:playAudio(v4.heal, {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 0.5,
                    parent = Character
                })
            elseif p7.newAura == AuraType.DAMAGE then
                AudioManager:playAudio(v4.attack, {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 0.5,
                    parent = Character,
                    category = AudioCategory.EFFECTS
                })
            end
        end
    end))
    p6:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p8) -- line: 125
        -- upvalues: p5 (copy), AudioCategory (copy), AudioManager (copy), EntityUtil (copy), StatusEffectType (copy)
        if p8.statusEffect ~= StatusEffectType.TRIUMPH then
            return nil
        end

        local v5 = EntityUtil:getPlayerFromEntityInstance(p8.entityInstance)

        if not (if v5 == nil then v5 else v5.Character) then
            return nil
        end

        AudioManager:playAudio(p5:getRebellionLeaderSoundConfig(v5.Character).gainStack, {
            volumeMultiplier = 0.5,
            parent = v5.Character.PrimaryPart,
            category = AudioCategory.EFFECTS
        })
    end))
    p6:GiveTask(default2.Client:Get("RebellionBuffAllyEffect"):Connect(function(p9) -- line: 143
        -- upvalues: ReplicatedStorage (copy), AuraType (copy)
        local v6 = if p9.auraType == AuraType.HEALING then Color3.new(0.22, 0.91, 0.05) else Color3.new(0.82, 0.91, 0.05)
        local players = p9.players

        local function v7(p10) -- line: 146
            -- upvalues: v6 (copy), ReplicatedStorage (copy)
            local clone = ReplicatedStorage.Assets.Effects.AuraParticle:Clone()
            local v8 = clone:WaitForChild("Specs", 1)
            local Character = p10.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not (Character and v8) then
                return nil
            end

            v8.Color = ColorSequence.new(v6)
            v8.Parent = Character
            v8:Emit(3)
            task.delay(1, function() -- line: 160
                -- upvalues: clone (copy), v8 (copy)
                v8:Destroy()
                clone:Destroy()
            end)
        end

        for v9, v10 in players do
            v7(v10, v9 - 1, players)
        end
    end))
    p6:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("GiveSkillUpgrade"):Connect(function(p11) -- line: 169
        -- upvalues: p5 (copy), EntityUtil (copy), HalloweenAbilityType (copy), HalloweenAbilityUtil (copy), HalloweenBalanceConfig (copy)
        if p11.halloweenAbilityType ~= HalloweenAbilityType.SILAS_AURA_RADIUS then
            return
        end

        local v11 = EntityUtil:getEntity(p11.player)

        if not v11 then
            return nil
        end

        local v12 = v11:getPlayer()

        if not v12 then
            return nil
        end

        local v13 = HalloweenAbilityUtil:getAbilityStacks(v12, p11.halloweenAbilityType)

        p5.halloweenRadiusStackMap[p11.player] = v13

        local v14 = 1 + v13 * HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT / 100

        if p5.currentEffect then
            p5.currentEffect.Size = Vector3.new(v14 * p5.currentEffect.Size.X, p5.currentEffect.Size.Y, v14 * p5.currentEffect.Size.Z)
        end
    end))
    p6:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("SilasHexActivate"):Connect(function(p12) -- line: 189
        -- upvalues: p5 (copy), AudioManager (copy), Players (copy), EntityUtil (copy)
        local v17 = Players.LocalPlayer == p12.player
        local v18 = EntityUtil:getEntity(p12.player)

        if v18 ~= nil then
            v18 = v18:getInstance()
        end

        local halloweenHex = p5:getRebellionLeaderSoundConfig(p12.player.Character).halloweenHex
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
    end))
    p6:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("SilasBuffActivate"):Connect(function(p13) -- line: 216
        -- upvalues: p5 (copy), AudioManager (copy), Players (copy), EntityUtil (copy)
        local v19 = Players.LocalPlayer == p13.player
        local v20 = EntityUtil:getEntity(p13.player)

        if v20 ~= nil then
            v20 = v20:getInstance()
        end

        local halloweenBuff = p5:getRebellionLeaderSoundConfig(p13.player.Character).halloweenBuff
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
    end))
    p6:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("SilasEnemyHexed"):Connect(function(p14) -- line: 243
        -- upvalues: p5 (copy)
        task.delay(0.2, function() -- line: 244
            -- upvalues: p14 (copy), p5 (copy)
            p5:mountSilasHexedEffect(p14.entityInstance)
        end)
    end))
    p6:GiveTask(default2.Client:GetNamespace("Halloween2024Remotes"):Get("SilasAllyBuffed"):Connect(function(p15) -- line: 248
        -- upvalues: p5 (copy)
        task.delay(0.2, function() -- line: 249
            -- upvalues: p15 (copy), p5 (copy)
            p5:mountSilasAllyBuffEffect(p15.entityInstance, p15.auraType)
        end)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 254
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 256
end

function self.onAbilityUsed(p20, _, p22) -- line: 258
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p22.ability ~= AbilityId.REBELLION_SHIELD then
        return
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p22.userCharacter)
    local PrimaryPart = p22.userCharacter.PrimaryPart

    if PrimaryPart then
        AudioManager:playAudio(p20:getRebellionLeaderSoundConfig(p22.userCharacter).shield, {
            rollOffMaxDistance = 220,
            parent = PrimaryPart,
            category = AudioCategory.EFFECTS
        })
    end

    if PlayerFromCharacter then
        if PlayerFromCharacter == Players.LocalPlayer then
            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REBELLION_POINT_SWORD)
        end

        p20:releasePulse(PlayerFromCharacter)
    end
end

function self.mountABilityButton(p23) -- line: 277
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local abilityMaid = p23.abilityMaid
    local v21 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local REBELLION_AURA_SWAP = AbilityId.REBELLION_AURA_SWAP
    local t7 = {}

    for v22, v23 in AbilityMeta[AbilityId.REBELLION_AURA_SWAP].triggerConfig do
        t7[v22] = v23
    end

    abilityMaid:GiveTask(v21:enableAbility(REBELLION_AURA_SWAP, t7):expect())

    local abilityMaid2 = p23.abilityMaid
    local v24 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local REBELLION_SHIELD = AbilityId.REBELLION_SHIELD
    local t8 = {}

    for v25, v26 in AbilityMeta[AbilityId.REBELLION_SHIELD].triggerConfig do
        t8[v25] = v26
    end

    abilityMaid2:GiveTask(v24:enableAbility(REBELLION_SHIELD, t8):expect())
end

function self.mountSilasAllyBuffEffect(_, p25, p26) -- line: 295
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), AuraType (copy), WeldUtil (copy)
    if not p25 then
        return nil
    end

    local clone, clone2

    if p26 == AuraType.HEALING then
        clone2 = ReplicatedStorage.Assets.Effects.SilasHealBuffEffect:Clone()
        clone = clone2
    end

    if p26 == AuraType.DAMAGE then
        clone2 = ReplicatedStorage.Assets.Effects.SilasDamageBuffEffect:Clone()
        clone = clone2
    end

    if not clone2 then
        return nil
    end

    clone2.Parent = Workspace
    clone2.Massless = true
    clone2.CFrame = p25.HumanoidRootPart.CFrame
    WeldUtil:weldParts(p25.HumanoidRootPart, clone2)
    task.delay(2, function() -- line: 313
        -- upvalues: clone (ref)
        if clone then
            clone:Destroy()
        end
    end)
end

function self.mountSilasHexedEffect(_, p28) -- line: 319
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), WeldUtil (copy)
    if not p28 then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.SilasHexedEffect:Clone()

    clone.Parent = Workspace
    clone.Massless = true
    clone.CFrame = p28.HumanoidRootPart.CFrame
    WeldUtil:weldParts(p28.HumanoidRootPart, clone)
    task.delay(2, function() -- line: 328
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.mountAuraEffect(p29, p30) -- line: 332
    -- upvalues: GameQueryUtil (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), AuraType (copy), HalloweenBalanceConfig (copy)
    local v27 = p29.auraMap[p30]

    if v27 ~= nil then
        v27.maid:DoCleaning()
    end

    local LeaderAuraType = p30:GetAttribute("LeaderAuraType")
    local Character = p30.Character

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

    local v28 = 0

    if p29.halloweenRadiusStackMap[p30] ~= nil then
        local v29 = p29.halloweenRadiusStackMap[p30]

        if v29 == 0 or v29 ~= v29 or not v29 then
            return nil
        end

        v28 = 1 + v29 * HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT / 100
    end

    local clone

    if LeaderAuraType == AuraType.HEALING then
        local RebellionHealingAura = ReplicatedStorage.Assets.Effects.RebellionHealingAura
        local v30 = p29:getSkin(p30)

        if v30 then
            local v31 = BedwarsKitSkinMeta[v30]
            local rebellion_leader = v31.rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.auraEffect

                if rebellion_leader ~= nil then
                    rebellion_leader = rebellion_leader.healingAura
                end
            end

            if rebellion_leader then
                RebellionHealingAura = v31.rebellion_leader.auraEffect.healingAura
            end
        end

        clone = RebellionHealingAura:Clone()
    else
        if LeaderAuraType ~= AuraType.DAMAGE then
            return nil
        end

        local RebellionDamageAura = ReplicatedStorage.Assets.Effects.RebellionDamageAura
        local v32 = p29:getSkin(p30)

        if v32 then
            local v33 = BedwarsKitSkinMeta[v32]
            local rebellion_leader = v33.rebellion_leader

            if rebellion_leader ~= nil then
                rebellion_leader = rebellion_leader.auraEffect

                if rebellion_leader ~= nil then
                    rebellion_leader = rebellion_leader.damageAura
                end
            end

            if rebellion_leader then
                RebellionDamageAura = v33.rebellion_leader.auraEffect.damageAura
            end
        end

        clone = RebellionDamageAura:Clone()
    end

    local t9 = {
        clone
    }
    local v34 = #t9
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v34 + 1, t9)

    local function v35(p31) -- line: 405
        return p31:GetAttribute("FirstPersonVisible") == false
    end

    local v36 = false

    for v37, v38 in t9 do
        local _ = v37 - 1

        if v38:GetAttribute("FirstPersonVisible") == false then
            v36 = true
            break
        end
    end

    if p30 == Players.LocalPlayer and v36 then
        local Descendants = clone:GetDescendants()

        local function v39(p32) -- line: 420
            -- upvalues: CollectionService (copy)
            if p32:IsA("Beam") or p32:IsA("Trail") or p32:IsA("ParticleEmitter") or p32:IsA("BillboardGui") or p32:IsA("SurfaceGui") then
                p32:SetAttribute("FirstPersonVisible", false)
                CollectionService:AddTag(p32, "FirstPersonHidden")
            end
        end

        for v40, v41 in Descendants do
            v39(v41, v40 - 1, Descendants)
        end
    end

    if v28 > 0 then
        local v42 = v28 * clone.Size.X
        local Y = clone.Size.Y
        local v43 = v28 * clone.Size.Z

        clone.Size = Vector3.new(v42, Y, v43)
    end

    clone.CanCollide = false
    clone.CanTouch = false
    clone.CanQuery = false
    GameQueryUtil:setQueryIgnored(clone, true)

    local v44 = Maid.new()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(Character.Position))
    v44:GiveTask(clone)
    v44:GiveTask(function() -- line: 441
        -- upvalues: p29 (copy)
        p29.currentEffect = nil
    end)

    local n1 = 0

    p29.auraMap[p30] = {
        maid = v44,
        effect = clone
    }

    if p30 == Players.LocalPlayer then
        local v45 = clone:WaitForChild("UI", 1)

        if v45 ~= nil then
            v45 = v45:WaitForChild("Logo", 1)
        end

        if v45 then
            v45.ImageTransparency = 0.5
        end
    end

    v44:GiveTask(RunService.Heartbeat:Connect(function(p33) -- line: 462
        -- upvalues: p29 (copy), p30 (copy), Character2 (ref), clone (ref), v44 (copy), n1 (ref)
        local Character = p30.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame
            end
        end

        Character2 = Character

        if not (Character2 and clone) then
            v44:DoCleaning()
            p29.auraMap[p30] = nil

            return nil
        end

        n1 += p33

        local Position = Character2.Position

        clone.Position = Position - Vector3.new(0, 3, 0)

        local _CFrame = clone.CFrame
        local v46 = CFrame.Angles(0, 0.006135923151542565, 0)

        clone.CFrame = _CFrame * v46
    end))
end

function self.releasePulse(p34, p35) -- line: 487
    -- upvalues: HalloweenAbilityType (copy), HalloweenAbilityUtil (copy)
    p34:SwordCrossEffect(p35)

    local v47 = p34.auraMap[p35]

    if v47 ~= nil then
        v47 = v47.effect
    end

    if not v47 then
        return
    end

    local v48 = v47:FindFirstChild("pulsing", true)

    if if v48 == nil then v48 else v48:IsA("ParticleEmitter") then
        v48:Emit(1)
    end

    if HalloweenAbilityUtil:isActive(p35, HalloweenAbilityType.SILAS_AURA_DEBUFF) then
        local v49 = v47:FindFirstChild("hexPulse", true)

        task.delay(0.2, function() -- line: 507
            -- upvalues: v49 (copy)
            local v50 = v49

            if v49 ~= nil then
                v50 = v49:IsA("ParticleEmitter")
            end

            if v50 then
                v49:Emit(1)
            end
        end)
    end

    local Children = v47:GetChildren()

    local function v51(p36) -- line: 518
        if not p36:IsA("ParticleEmitter") then
            return
        end

        p36.Enabled = true
        task.delay(6.5, function() -- line: 521
            -- upvalues: p36 (copy)
            p36.Enabled = false
        end)
    end

    for v52, v53 in Children do
        local _ = v52 - 1

        if v53:IsA("ParticleEmitter") then
            v53.Enabled = true
            task.delay(6.5, function() -- line: 521
                -- upvalues: v53 (copy)
                v53.Enabled = false
            end)
        end
    end
end

function self.SwordCrossEffect(_, p38) -- line: 531
    -- upvalues: InQuad (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy)
    local clone = ReplicatedStorage.Assets.Effects.SwordCross:Clone()
    local Character = p38.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position + Vector3.new(0, 9, 0)
        end
    end

    local Character2 = Character
    local CurrentCamera = Workspace.CurrentCamera
    local v54 = clone:WaitForChild("Left", 1)
    local v55 = clone:WaitForChild("Right", 1)

    if not (v54 and v55 and CurrentCamera and Character) then
        return nil
    end

    local CFramePosition = CurrentCamera.CFrame.Position
    local v56 = Vector3.new(0, Character.Y, 0)

    clone:PivotTo(CFrame.new(Character, CFramePosition * Vector3.new(1, 0, 1) + v56) * CFrame.Angles(0, 0, 0))
    clone.Parent = Workspace

    local connection = RunService.Heartbeat:Connect(function(_) -- line: 558
        -- upvalues: p38 (copy), clone (copy), Character2 (ref), CurrentCamera (copy)
        local Character = p38.Character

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
        local v57 = Vector3.new(0, Character2.Y, 0)

        clone:PivotTo(CFrame.new(Character3, CFramePosition * Vector3.new(1, 0, 1) + v57) * CFrame.Angles(0, 0, 0))
    end)

    task.delay(0.2, function() -- line: 581
        -- upvalues: clone (copy)
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart == nil then
            return
        end

        local Children = PrimaryPart:GetChildren()

        local function v58(p40) -- line: 585
            if p40:IsA("ParticleEmitter") then
                p40:Emit(15)
            end
        end

        for v59, v60 in Children do
            local _ = v59 - 1

            if v60:IsA("ParticleEmitter") then
                v60:Emit(15)
            end
        end
    end)
    task.delay(0.8, function() -- line: 595
        -- upvalues: clone (copy), connection (copy)
        clone:Destroy()
        connection:Disconnect()
    end)
    default(0.2, InQuad, function(p41) -- line: 599
        -- upvalues: v54 (copy)
        v54.Position = p41
    end, v54.CFrame.Position, clone.PrimaryPart.CFrame.Position)
    default(0.2, InQuad, function(p42) -- line: 602
        -- upvalues: v55 (copy)
        v55.Position = p42
    end, v55.CFrame.Position, clone.PrimaryPart.CFrame.Position)
end

function self.getSkin(_, p44) -- line: 606
    -- upvalues: KnitClient (copy)
    return if p44.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p44.Character) else nil
end

function self.getRebellionLeaderSoundConfig(_, p46) -- line: 613
    -- upvalues: KnitClient2 (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), t1 (copy)
    local v61 = if p46 then KnitClient2.Controllers.KitController:getKitSkin(p46) else BedwarsKitSkin.DEFAULT
    local t10 = {}

    for v62, v63 in t1 do
        t10[v62] = v63
    end

    local rebellion_leader = BedwarsKitSkinMeta[v61].rebellion_leader

    if rebellion_leader ~= nil then
        rebellion_leader = rebellion_leader.sound
    end

    if type(rebellion_leader) == "table" then
        for v64, v65 in rebellion_leader do
            t10[v64] = v65
        end
    end

    return t10
end

KnitClient.CreateController(self.new())

return nil
