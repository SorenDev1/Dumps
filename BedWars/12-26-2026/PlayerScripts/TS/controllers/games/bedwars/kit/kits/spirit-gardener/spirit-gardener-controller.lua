-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnimationUtil, AudioManager = out.AudioCategory, out.AbilityState, out.AnimationUtil, out.AudioManager
local WatchPlayerCharacter = out.WatchPlayerCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService = services.Players, services.ReplicatedStorage, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local SpiritGardenerEnergyAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").SpiritGardenerEnergyAttr
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "SpiritGardenerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SPIRIT_GARDENER, {
        sounds = {
            GameSound.SPIRIT_GARDENER_CHANNELING_LOOP,
            GameSound.SPIRIT_GARDENER_SPIRIT_ORB_COLLECTED,
            GameSound.SPIRIT_GARDENER_SPIRIT_ORB_START_COLLECT,
            GameSound.SPIRIT_GARDENER_BUFF_APPLIED
        },
        imageIds = {
            BedwarsImageId.SPIRIT_GARDENER_WATER_ICON,
            BedwarsImageId.SPIRIT_GARDENER_WATER_CANCEL_ICON,
            BedwarsImageId.CRYSTALHEART_SEED,
            BedwarsImageId.SOULVINE_SEED,
            BedwarsImageId.TEARBLOOM_SEED,
            BedwarsImageId.SOULVINE_FLOWER,
            BedwarsImageId.TEARBLOOM_FLOWER
        },
        animations = { AnimationType.SPIRIT_GARDENER_WATER }
    })
    p1.Name = "SpiritGardenerController"
    p1.chargeMaid = {}
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, p4) -- line: 61
    -- upvalues: WatchPlayerCharacter (copy), KnitClient2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
    local v3 = KnitClient2.Controllers.SpiritGardenerSeedController:listenToPickup()

    if v3 then
        p4:GiveTask(function() -- line: 64
            -- upvalues: v3 (copy)
            return v3.Destroy()
        end)
    end

    p4:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function() -- line: 68
        -- upvalues: KnitClient2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if isUsingKit(Players.LocalPlayer, BedwarsKit.SPIRIT_GARDENER) then
            KnitClient2.Controllers.SpiritGardenerEnergyUiController:mountSpiritEnergyUi()
        else
            KnitClient2.Controllers.SpiritGardenerEnergyUiController:unmountSpiritEnergyUi()
        end
    end))
    KnitClient2.Controllers.SpiritGardenerEnergyUiController:mountSpiritEnergyUi()
end

function self.onKitLocalDeactivated(_) -- line: 77
    -- upvalues: KnitClient2 (copy)
    KnitClient2.Controllers.SpiritGardenerEnergyUiController:unmountSpiritEnergyUi()
end

function self.onKitReplicationActivated(p6, p7) -- line: 80
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), SpiritGardenerEnergyAttr (copy), EntityUtil (copy), SpiritGardenerKitBalance (copy), default (copy), GetAttribute (copy)
    p7:GiveTask(default.Client:Get("SpiritGardenerStopChanneling"):Connect(function(p8) -- line: 81
        -- upvalues: p6 (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy)
        if p6:stopChannelEffects(p8.entityInstance) and p8.entityInstance == Players.LocalPlayer.Character then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.SPIRIT_GARDENER_WATER_CANCEL)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SPIRIT_GARDENER_WATER, AbilityMeta[AbilityId.SPIRIT_GARDENER_WATER].triggerConfig)
        end
    end))
    p7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(SpiritGardenerEnergyAttr.Name):Connect(function() -- line: 89
        -- upvalues: p6 (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), SpiritGardenerEnergyAttr (copy), EntityUtil (copy), SpiritGardenerKitBalance (copy), default (copy), GetAttribute (copy)
        local v4 = GetAttribute(Players.LocalPlayer, SpiritGardenerEnergyAttr)

        if v4 == nil then
            v4 = 0
        end

        if v4 < SpiritGardenerKitBalance.WATER_ENERGY_COST_PER_FLOWER_PER_SECOND then
            p6:disableWaterAbility(Players.LocalPlayer)
        else
            p6:enableWaterAbility(Players.LocalPlayer)
        end

        if not (v4 < SpiritGardenerKitBalance.WATER_ENERGY_COST_PER_FLOWER_PER_SECOND) then
            return
        end

        local v5 = EntityUtil:getEntity(Players.LocalPlayer)

        if v5 ~= nil then
            v5 = v5:getInstance()
        end

        if not v5 or not p6:stopChannelEffects(v5) or v5 ~= Players.LocalPlayer.Character then
            return
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.SPIRIT_GARDENER_WATER_CANCEL)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SPIRIT_GARDENER_WATER, AbilityMeta[AbilityId.SPIRIT_GARDENER_WATER].triggerConfig)
        p6:disableWaterAbility(Players.LocalPlayer)
        default.Client:Get("ClientSpiritGardenerStopChanneling"):SendToServer({
            entityInstance = v5
        })
    end))
end

function self.onKitReplicationDeactivated(p9) -- line: 120
    local chargeMaid = p9.chargeMaid

    local function v6(p10) -- line: 122
        return p10:DoCleaning()
    end

    for _, v7 in chargeMaid do
        v7:DoCleaning()
    end

    table.clear(p9.chargeMaid)
end

function self.onInnateAbilityEnabled(p11, _, _) -- line: 130
    -- upvalues: Players (copy)
    p11:disableWaterAbility(Players.LocalPlayer)
end

function self.onAbilityUsed(p14, p15, p16) -- line: 133
    -- upvalues: Maid (copy), AbilityId (copy)
    if p16.ability == AbilityId.SPIRIT_GARDENER_WATER then
        if p14.chargeMaid[p15] ~= nil then
            return nil
        end

        local v8 = Maid.new()

        p14.chargeMaid[p15] = v8
        p14:disableActionsOnCharge(v8, p15)
        p14:playChannelEffects(p15)
    end

    if p16.ability == AbilityId.SPIRIT_GARDENER_WATER_CANCEL then
        p14:stopChannelEffects(p15)
    end
end

function self.stopChannelEffects(p17, p18) -- line: 151
    local v9 = p17.chargeMaid[p18]

    if not v9 then
        return false
    end

    v9:DoCleaning()
    p17.chargeMaid[p18] = nil

    return true
end

function self.disableActionsOnCharge(_, p20, p21) -- line: 164
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy)
    if p21 ~= Players.LocalPlayer.Character then
        return
    end

    local v10 = KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = 0
    })

    KnitClient.Controllers.SwordController:toggleSwordSwing(true)
    KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()

    local v11 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p22) -- line: 171
        p22:setCancelled(true)

        return nil
    end)

    p20:GiveTask(function() -- line: 175
        -- upvalues: v10 (copy), v11 (copy), KnitClient (copy)
        KnitClient.Controllers.SwordController:toggleSwordSwing(false)
        KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
        v11:Destroy()
        v10.Destroy()
    end)
end

function self.playChannelEffects(p23, p24) -- line: 183
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), SpiritGardenerKitBalance (copy), default (copy), GameSound (copy), WeldUtil (copy)
    local SPIRIT_GARDENER_CHANNELING_LOOP = GameSound.SPIRIT_GARDENER_CHANNELING_LOOP
    local grove = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p24)].grove
    local clone, clone2

    if grove then
        clone = grove.channelEffect:Clone()
        clone2 = clone
        SPIRIT_GARDENER_CHANNELING_LOOP = grove.channelLoopSound
    else
        clone = ReplicatedStorage.Assets.Effects.SpiritGardenerChannelEffect:Clone()
        clone2 = clone
    end

    if not p24 then
        return nil
    end

    local t4 = {
        clone
    }
    local v13 = #t4
    local Descendants = clone:GetDescendants()

    table.move(Descendants, 1, #Descendants, v13 + 1, t4)

    for _, v14 in t4 do
        if v14:IsA("BasePart") then
            v14.CanCollide = false
            v14.CanTouch = false
            v14.CanQuery = false
            v14.Massless = true
        end
    end

    clone.Parent = p24
    clone.CFrame = p24.HumanoidRootPart.CFrame

    local v15 = WeldUtil:weldParts(p24.HumanoidRootPart, clone)
    local Descendants2 = clone:GetDescendants()

    local function v16(p25) -- line: 215
        -- upvalues: clone2 (ref), WeldUtil (copy)
        if p25:IsA("ParticleEmitter") then
            p25.Enabled = true
            p25:Emit(1)
        end

        if not (clone2 and p25:IsA("Part")) then
            return
        end

        p25.CFrame = clone2.CFrame - Vector3.new(0, 3, 0)
        WeldUtil:weldParts(clone2, p25)
    end

    for v17, v18 in Descendants2 do
        v16(v18, v17 - 1, Descendants2)
    end

    local v19 = AnimationUtil:playAnimation(p24, GameAnimationUtil:getAssetId(AnimationType.SPIRIT_GARDENER_WATER), {
        looped = true
    })

    if Players.LocalPlayer.Character == p24 then
        local v20 = AudioManager:playAudio(SPIRIT_GARDENER_CHANNELING_LOOP, {
            volumeMultiplier = 0.5,
            looped = true,
            category = AudioCategory.EFFECTS
        })

        p23.chargeMaid[p24]:GiveTask(function() -- line: 241
            -- upvalues: v20 (copy)
            v20:Stop()
        end)
    end

    v19.Priority = Enum.AnimationPriority.Action4
    p23.chargeMaid[p24]:GiveTask(function() -- line: 248
        -- upvalues: clone2 (ref), v15 (copy), v19 (copy)
        if v15 ~= nil then
            v15:Destroy()
        end

        if v19 ~= nil then
            v19:Stop()
        end

        local clone = clone2

        if clone ~= nil then
            clone:Destroy()
        end
    end)

    local PrimaryPart = p24.PrimaryPart

    if not PrimaryPart or Players.LocalPlayer.Character ~= p24 then
        return nil
    end

    local PrimaryPartPosition = PrimaryPart.Position
    local n1 = 0

    p23.chargeMaid[p24]:GiveTask(RunService.Heartbeat:Connect(function() -- line: 273
        -- upvalues: p24 (copy), PrimaryPart (copy), PrimaryPartPosition (copy), n1 (ref), SpiritGardenerKitBalance (copy), default (copy)
        if os.clock() - n1 < 0.5 then
            return nil
        end

        if not PrimaryPartPosition or (PrimaryPart.Position - PrimaryPartPosition).Magnitude > SpiritGardenerKitBalance.WATER_ABILITY_MAX_MOVEMENT then
            n1 = os.clock()
            default.Client:Get("ClientSpiritGardenerStopChanneling"):SendToServer({
                entityInstance = p24
            })
        end
    end))
end

function self.disableWaterAbility(p26, p27) -- line: 285
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy)
    if p27 ~= Players.LocalPlayer then
        return nil
    end

    p26.waterAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SPIRIT_GARDENER_WATER)

    if not p26.waterAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p26.waterAbility, AbilityState.DISABLED)
end

function self.enableWaterAbility(p28, p29) -- line: 295
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy)
    if p29 ~= Players.LocalPlayer or not p28.waterAbility then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p28.waterAbility, AbilityState.READY)
end

KnitClient.CreateController(self.new())

return nil
