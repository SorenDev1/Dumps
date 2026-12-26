-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnimationUtil, DeviceUtil = out.AudioCategory, out.AbilityState, out.AnimationUtil, out.DeviceUtil
local MathExtras, MobileTouchType, AudioManager, WatchCharacter = out.MathExtras, out.MobileTouchType, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local AbilityIndicatorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "ability-indicator", "ability-indicator-util").AbilityIndicatorUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-util")
local summoner_getPlayerSpellData, summoner_getPlayerSpellLevel, summoner_getSpellRadius, summoner_getTotalCastTimeRequired = v1.summoner_getPlayerSpellData, v1.summoner_getPlayerSpellLevel, v1.summoner_getSpellRadius, v1.summoner_getTotalCastTimeRequired
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SummonerKitCastBarUI = RuntimeLib.import(script, script.Parent, "ui", "summoner-kit-cast-bar-ui").SummonerKitCastBarUI
local SummonerKitLevelUI = RuntimeLib.import(script, script.Parent, "ui", "summoner-kit-level-ui").SummonerKitLevelUI
local v2 = Color3.fromRGB(155, 89, 255)
local v3 = Color3.fromRGB(4, 175, 236)
local v4 = Color3.fromRGB(219, 97, 99)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 65
        return "SummonerKitController"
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
    -- upvalues: Maid (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SUMMONER, {
        sounds = {
            GameSound.SUMMONER_SUMMON_CHANNEL_LOOP,
            GameSound.SUMMONER_SUMMON_FINISH,
            GameSound.SUMMONER_CLAW_ATTACK_1,
            GameSound.SUMMONER_CLAW_ATTACK_2,
            GameSound.SUMMONER_CLAW_ATTACK_3,
            GameSound.SUMMONER_CLAW_ATTACK_4
        }
    })
    p1.Name = "SummonerKitController"
    p1.localChargingMaid = Maid.new()
    p1.targetingMaid = Maid.new()
    p1.finishAbilityRequestId = 0
    p1.targetInRange = false
    p1.awaitingSummonStart = false
    p1.levelUpUiMaid = Maid.new()
    p1.initializedUI = false
    p1.playerCastingDataMap = {}
    p1.debugging = false
end

function self.KnitStart(p2) -- line: 90
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 93
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), CooldownId (copy), EntityUtil (copy), BedwarsKit (copy), MatchState (copy), isUsingKit (copy)
    p4:GiveTask(p3.targetingMaid)
    p4:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 95
        -- upvalues: p3 (copy)
        p3:handleLocalAbilityUsed(p5)
    end))
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 98
        -- upvalues: KnitClient (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), MatchState (copy), isUsingKit (copy)
        if p6.ability ~= AbilityId.SUMMONER_ACTIVATE_INDICATOR and p6.ability ~= AbilityId.SUMMONER_START_CHARGING and p6.ability ~= AbilityId.SUMMONER_FINISH_CHARGING then
            return
        end

        local v7 = EntityUtil:getPlayerFromEntityInstance(p6.userCharacter)

        if v7 and isUsingKit(v7, BedwarsKit.SUMMONER) then
            local v8 = EntityUtil:getEntity(p6.userCharacter)

            if v8 and v8:isAlive() and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                return
            end
        end

        p6:setCancelled(true)

        return nil
    end))
    p4:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p7) -- line: 128
        -- upvalues: p3 (copy), CooldownId (copy)
        if p7.cooldownId ~= CooldownId.SUMMONER_START_CHARGING then
            return nil
        end

        p3:updateActivateIndicatorAbilityState()
    end))

    local function v9(p8) -- line: 134
        -- upvalues: p3 (copy), Players (copy), CooldownId (copy)
        if p8.cooldownId ~= CooldownId.SUMMONER_START_CHARGING then
            return nil
        end

        if not p3:isPlayerCastingSpell(Players.LocalPlayer) then
            p3.awaitingSummonStart = false
        end

        p3:updateActivateIndicatorAbilityState()
    end

    p4:GiveTask(ClientSyncEvents.CooldownExpired:connect(v9))
    p4:GiveTask(ClientSyncEvents.CooldownCancelled:connect(v9))
    p4:GiveTask(WatchCharacter(function(p9, _, _) -- line: 146
        -- upvalues: p3 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if p9 ~= Players.LocalPlayer or not isUsingKit(p9, BedwarsKit.SUMMONER) then
            return nil
        end

        p3:initializePlayer()
    end))
end

function self.onKitLocalDeactivated(p12) -- line: 156
    -- upvalues: Players (copy)
    p12.levelUpUiMaid:DoCleaning()

    local v10 = p12.playerCastingDataMap[Players.LocalPlayer]

    if v10 then
        v10.castingMaid:DoCleaning()
        v10.summonMaid:DoCleaning()
        v10.circleParent:Destroy()
        p12.playerCastingDataMap[Players.LocalPlayer] = nil
    end

    p12.finishAbilityRequestId += 1

    local abilityRef = p12.abilityRef

    if abilityRef ~= nil then
        abilityRef.Destroy()
    end

    p12.abilityRef = nil
    p12.activateIndicatorAbility = nil
    p12.awaitingSummonStart = false
    p12:disableTargeting()
    p12.localChargingMaid:DoCleaning()
    p12.initializedUI = false
end

function self.onKitReplicationActivated(p13, p14) -- line: 181
    -- upvalues: default (copy)
    p14:GiveTask(default.Client:Get("SummonerStartSummonSpellFromServer"):Connect(function(p15) -- line: 183
        -- upvalues: p13 (copy)
        p13:startChargingSummon(p15.player, p15.startTime, p15.targetPosition)
    end))
    p14:GiveTask(default.Client:Get("SummonerFinishSummonSpellFromServer"):Connect(function(p16) -- line: 187
        -- upvalues: p13 (copy)
        p13:finishChargingSummon(p16.player, p16.tier, p16.targetPosition, p16.radius)
    end))

    local connection = default.Client:Get("SummonerDeath"):Connect(function(p17) -- line: 191
        -- upvalues: p13 (copy)
        return p13:cancelSummon(p17.player)
    end)

    p14:GiveTask(function() -- line: 194
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
    p14:GiveTask(default.Client:Get("SummonerCancelSummon"):Connect(function(p18) -- line: 198
        -- upvalues: p13 (copy)
        return p13:cancelSummon(p18.player)
    end))
end

function self.onKitReplicationDeactivated(p19) -- line: 202
    local playerCastingDataMap = p19.playerCastingDataMap

    local function v11(p20) -- line: 204
        p20.castingMaid:DoCleaning()
        p20.summonMaid:DoCleaning()
        p20.circleParent:Destroy()
    end

    for _, v12 in playerCastingDataMap do
        v12.castingMaid:DoCleaning()
        v12.summonMaid:DoCleaning()
        v12.circleParent:Destroy()
    end

    table.clear(p19.playerCastingDataMap)
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 214
end

function self.onAbilityUsed(_, _, _) -- line: 216
end

function self.handleLocalAbilityUsed(p27, p28) -- line: 218
    -- upvalues: Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy)
    if p28.userCharacter ~= Players.LocalPlayer.Character or p28:isCancelled() or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
        return nil
    end

    if p28.ability == AbilityId.SUMMONER_ACTIVATE_INDICATOR then
        if p27.targetIndicator then
            p27:disableTargeting()
        elseif p27:canActivateTargeting() then
            p27:enableTargeting()
        end
    end
end

function self.initializePlayer(p29) -- line: 233
    -- upvalues: Flamework (copy), src2 (copy), SummonerKitLevelUI (copy)
    p29:disableTargeting()
    p29.localChargingMaid:DoCleaning()
    p29.awaitingSummonStart = false
    p29:restoreActivateIndicatorAbility()

    if p29.initializedUI then
        return
    end

    p29.initializedUI = true
    p29.levelUpUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SummonerKitLevelUI)))
end

function self.startChargingSummon(p30, p31, p32, p33) -- line: 244
    -- upvalues: Flamework (copy), src2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SummonerKitBalance (copy), summoner_getPlayerSpellLevel (copy), summoner_getTotalCastTimeRequired (copy), SummonerKitCastBarUI (copy)
    if p31 == Players.LocalPlayer then
        p30.awaitingSummonStart = false
        p30:disableTargeting()
        p30:updateActivateIndicatorAbilityState()

        if p33 then
            p30:createCastRangeIndicator(p33, p30.localChargingMaid)
        end

        local v14 = math.max(p32 + ClientSyncEvents.CastTimeModifierCheck:fire(SummonerKitBalance.SPELL_MINIMUM_CAST_TIME).castTime - Workspace:GetServerTimeNow(), 0)

        p30.localChargingMaid:GiveTask(task.delay(v14, function() -- line: 255
            -- upvalues: p30 (copy), p31 (copy)
            if p30:isPlayerCastingSpell(p31) then
                p30:enableFinishChargingAbility()
            end
        end))

        local v15 = summoner_getPlayerSpellLevel(p31)

        if v15 == nil then
            v15 = 1
        end

        local v16 = summoner_getTotalCastTimeRequired(v15)
        local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v16).castTime
        local v17 = v15 / 4
        local v18 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SummonerKitCastBarUI, {
            HideOnComplete = true,
            Size = UDim2.fromScale(v17, 0.03),
            StartTime = p32,
            EndTime = p32 + castTime,
            ProgressBarConfig = {
                Flip = false,
                GradientRotation = 0,
                BarGradient = ColorSequence.new(Color3.fromRGB(74, 20, 92), Color3.fromRGB(140, 36, 120))
            },
            PlayerSpellLevel = v15
        }))

        p30.localChargingMaid:GiveTask(v18)
    end

    p30:createExpandingMagicCircle(p31, p32, p33)
end

function self.createCastRangeIndicator(_, p35, p36) -- line: 287
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), SummonerKitBalance (copy), EffectUtil (copy), v2 (copy)
    local v19 = SummonerKitBalance.SPELL_CAST_RANGE * 2
    local clone = ReplicatedStorage.Assets.Effects.CircleRing:Clone()
    local v20 = math.max(clone.Size.X, clone.Size.Z)
    local v21 = if v20 > 0 then v19 / v20 else 1

    clone.Name = "KaidaSummonCastRangeIndicator"
    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.CastShadow = false
    clone.Transparency = 1
    clone.Size = Vector3.new(v19, 0.1, v19)

    local Descendants = clone:GetDescendants()

    local function v22(p37) -- line: 301
        -- upvalues: v2 (copy)
        if p37:IsA("ImageLabel") then
            p37.ImageColor3 = v2
            p37.ImageTransparency = p37.Name == "SolidCircle" and 0.9 or 0.65
        elseif p37:IsA("ParticleEmitter") or p37:IsA("Light") then
            p37.Enabled = false
        end
    end

    for v23, v24 in Descendants do
        local _ = v23 - 1

        if v24:IsA("ImageLabel") then
            v24.ImageColor3 = v2
            v24.ImageTransparency = v24.Name == "SolidCircle" and 0.9 or 0.65
        elseif v24:IsA("ParticleEmitter") or v24:IsA("Light") then
            v24.Enabled = false
        end
    end

    EffectUtil:scaleEffect({
        clone
    }, v21)
    clone:PivotTo(CFrame.new(p35 + Vector3.new(0, 0.15, 0)))
    clone.Parent = Workspace
    p36:GiveTask(clone)

    return clone
end

function self.createExpandingMagicCircle(p38, p39, p40, p41) -- line: 318
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), summoner_getPlayerSpellData (copy), summoner_getPlayerSpellLevel (copy), summoner_getSpellRadius (copy), summoner_getTotalCastTimeRequired (copy), GameSound (copy)
    local Character = p39.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Summoner_SummonCircle = ReplicatedStorage.Assets.Misc.Kaida.Summoner_SummonCircle
    local Character2 = p39.Character
    local v25 = Summoner_SummonCircle

    if Character2 then
        local v27 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)]
        local kaida = v27.kaida

        if kaida ~= nil then
            kaida = kaida.summon_circle
        end

        if kaida then
            local kaida = v27.kaida

            if kaida ~= nil then
                kaida = kaida.summon_circle
            end

            v25 = kaida
        end
    end

    local clone = v25:Clone()

    clone.Parent = Workspace

    local Pivot = clone:FindFirstChild("Pivot")

    if not (if Pivot == nil then Pivot else Pivot:IsA("BasePart")) then
        Pivot = nil
    end

    if KnitClient2.Controllers.SummonerKitSkinController:isPrismaticSkin(p39) then
        KnitClient.Controllers.SummonerKitSkinController:applyCircleRGB(clone)
    end

    if RunService:IsStudio() and p38.debugging and (if Pivot == nil then Pivot else Pivot.DebugCircle) then
        Pivot.DebugCircle.Transparency = 0
    end

    local v28 = p38.playerCastingDataMap[p39]

    if v28 then
        v28.castingMaid:DoCleaning()
        v28.summonMaid:DoCleaning()
        p38.playerCastingDataMap[p39] = nil
    end

    local v29 = if p41 then p41 + Vector3.new(0, 0.05, 0) else Character.Position - Vector3.new(0, 3, 0)
    local v30 = CFrame.new(v29)

    clone:PivotTo(v30)

    local v31 = summoner_getPlayerSpellData(p39)
    local v32 = summoner_getPlayerSpellLevel(p39)

    if v32 == nil then
        v32 = 1
    end

    local v33 = summoner_getTotalCastTimeRequired(v32)
    local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v33).castTime
    local maxRadius = v31.maxRadius
    local v34 = Maid.new()
    local v35 = Maid.new()

    v35:GiveTask(clone)

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p42) -- line: 409
        -- upvalues: p39 (copy), p40 (copy), clone (copy), Pivot (ref), v30 (copy), castTime (copy), maxRadius (copy), n1 (ref), connection (ref), Workspace (copy), EntityUtil (copy), summoner_getSpellRadius (copy)
        local v36 = clone

        if clone ~= nil then
            v36 = clone.Parent
        end

        local v37 = v36 == nil

        if not v37 then
            local v38 = EntityUtil:getEntity(p39)

            if v38 ~= nil then
                v38 = v38:isDead()
            end

            v37 = v38
        end

        if v37 then
            connection:Disconnect()

            return nil
        end

        clone:ScaleTo(summoner_getSpellRadius(Workspace:GetServerTimeNow() - p40, castTime, maxRadius) * 2)
        n1 += p42

        local v41 = Pivot

        if Pivot ~= nil then
            v41 = Pivot.Parent
        end

        if v41 == nil then
            return
        end

        local v43 = CFrame.Angles(0, math.rad(n1 * 60), 0)

        Pivot.Ring1.CFrame = v30 * v43

        local v45 = CFrame.Angles(0, math.rad(n1 * 10), 0)

        Pivot.Ring2.CFrame = v30 * v45

        local v47 = CFrame.Angles(0, math.rad(-n1 * 80), 0)

        Pivot.Ring3.CFrame = v30 * v47

        local v49 = CFrame.Angles(0, math.rad(n1 * 30), 0)

        Pivot.PortalBottom.CFrame = v30 * v49

        local v51 = CFrame.Angles(0, math.rad(n1 * -30), 0)

        Pivot.PortalTop.CFrame = v30 * v51
    end)
    v34:GiveTask(connection)

    local t4 = {
        finishedCasting = false,
        castingMaid = v34,
        summonMaid = v35,
        circleParent = clone
    }

    p38.playerCastingDataMap[p39] = t4
    v34:GiveTask(function() -- line: 458
        -- upvalues: p38 (copy), p39 (copy), clone (copy)
        local v52 = p38.playerCastingDataMap[p39]

        if v52 and not v52.finishedCasting and clone then
            clone:Destroy()
        end
    end)

    local SUMMONER_SUMMON_CHANNEL_LOOP = GameSound.SUMMONER_SUMMON_CHANNEL_LOOP
    local v53 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p39)
    local kaida

    if v53 ~= nil then
        kaida = v53.kaida

        if kaida ~= nil then
            kaida = kaida.summonChannelLoopSound
        end
    else
        kaida = v53
    end

    if kaida ~= "" and kaida then
        SUMMONER_SUMMON_CHANNEL_LOOP = v53.kaida.summonChannelLoopSound
    end

    local t5 = {
        looped = true,
        parent = clone.PrimaryPart
    }
    local PrimaryPart = clone.PrimaryPart

    t5.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
    t5.category = AudioCategory.EFFECTS
    v34:GiveTask((AudioManager:playAudio(SUMMONER_SUMMON_CHANNEL_LOOP, t5)))

    local v54 = summoner_getTotalCastTimeRequired(v32)
    local castTime2 = ClientSyncEvents.CastTimeModifierCheck:fire(v54).castTime

    task.delay(castTime2 + 1, function() -- line: 516
        -- upvalues: p38 (copy), p39 (copy), v34 (copy), v35 (copy), t4 (copy), Players (copy)
        if p38.playerCastingDataMap[p39] ~= t4 or t4.finishedCasting then
            return nil
        end

        v34:DoCleaning()
        v35:DoCleaning()
        p38.playerCastingDataMap[p39] = nil

        if p39 == Players.LocalPlayer then
            p38.localChargingMaid:DoCleaning()
            p38:restoreActivateIndicatorAbility()
        end
    end)
end

function self.finishChargingSummon(p43, p44, _, p46, p47) -- line: 537
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), MathExtras (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    if p44 == Players.LocalPlayer then
        p43.localChargingMaid:DoCleaning()
        p43:restoreActivateIndicatorAbility()
    end

    local v55 = p43.playerCastingDataMap[p44]

    if not v55 then
        return nil
    end

    v55.finishedCasting = true
    v55.castingMaid:DoCleaning()

    local circleParent = v55.circleParent

    v55.summonMaid:GiveTask(task.delay(4, function() -- line: 558
        -- upvalues: p43 (copy), p44 (copy), v55 (copy)
        if p43.playerCastingDataMap[p44] == v55 then
            p43.playerCastingDataMap[p44] = nil
        end

        v55.summonMaid:DoCleaning()
    end))

    if p46 then
        circleParent:PivotTo(CFrame.new(p46 + Vector3.new(0, 0.05, 0)))
    end

    if p47 ~= nil then
        circleParent:ScaleTo(p47 * 2)
    end

    local SUMMONER_SUMMON_FINISH = GameSound.SUMMONER_SUMMON_FINISH
    local v56 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p44)
    local kaida

    if v56 ~= nil then
        kaida = v56.kaida

        if kaida ~= nil then
            kaida = kaida.summonFinishSound
        end
    else
        kaida = v56
    end

    if kaida ~= "" and kaida then
        SUMMONER_SUMMON_FINISH = v56.kaida.summonFinishSound
    end

    local Position = circleParent:GetPivot().Position

    AudioManager:playAudio(SUMMONER_SUMMON_FINISH, {
        position = Position,
        category = AudioCategory.EFFECTS
    })

    local kaida2

    if v56 ~= nil then
        kaida2 = v56.kaida

        if kaida2 ~= nil then
            kaida2 = kaida2.summonFinishOverlaySound
        end
    else
        kaida2 = v56
    end

    if kaida2 ~= "" and kaida2 then
        AudioManager:playAudio(v56.kaida.summonFinishOverlaySound, {
            position = Position,
            category = AudioCategory.EFFECTS
        })
    end

    local Summoner_DragonHead = ReplicatedStorage.Assets.Misc.Kaida.Summoner_DragonHead
    local Character = p44.Character
    local v57 = Summoner_DragonHead

    if Character then
        local v59 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]
        local kaida = v59.kaida

        if kaida ~= nil then
            kaida = kaida.dragon_head
        end

        if kaida then
            local kaida = v59.kaida

            if kaida ~= nil then
                kaida = kaida.dragon_head
            end

            v57 = kaida
        end
    end

    local clone = v57:Clone()

    v55.summonMaid:GiveTask(clone)

    if KnitClient2.Controllers.SummonerKitSkinController:isPrismaticSkin(p44) then
        KnitClient2.Controllers.SummonerKitSkinController:applyDragonHeadRGB(clone)
    end

    clone.Parent = Workspace

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        local Children = clone:GetChildren()

        local function v60(p48) -- line: 634
            if p48:IsA("MeshPart") then
                p48.Transparency = 0.6
            end
        end

        for v61, v62 in Children do
            local _ = v61 - 1

            if v62:IsA("MeshPart") then
                v62.Transparency = 0.6
            end
        end
    end

    local LookVector = clone.PrimaryPart.CFrame.LookVector

    if p44.Character then
        LookVector = Vector3.new(p44.Character.PrimaryPart.CFrame.LookVector.X, 0, p44.Character.PrimaryPart.CFrame.LookVector.Z).Unit
    end

    math.atan2(LookVector.X, LookVector.Z)

    local Position2 = circleParent:GetPivot().Position

    clone:PivotTo((CFrame.new(Position2 - Vector3.new(0, 13, 0))))

    local v63 = AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_DRAGON_ATTACK), {
        looped = false,
        speed = 1.2
    })

    if v63 then
        local v64 = false
        local connection = RunService.Heartbeat:Connect(function() -- line: 670
            -- upvalues: circleParent (copy), clone (copy), v63 (copy), v64 (ref)
            if not (v63.TimePosition > 0.1) or v64 then
                return
            end

            local Position = circleParent:GetPivot().Position

            clone:PivotTo((CFrame.new(Position - Vector3.new(0, 0, 0))))
            v64 = true
        end)

        v55.summonMaid:GiveTask(connection)
        v55.summonMaid:GiveTask(v63.Stopped:Connect(function() -- line: 680
            -- upvalues: clone (copy), connection (copy)
            connection:Disconnect()
            clone:Destroy()
        end))
    end

    local Pivot = circleParent:FindFirstChild("Pivot")

    if not (if Pivot == nil then Pivot else Pivot:IsA("BasePart")) then
        Pivot = nil
    end

    if Pivot ~= nil then
        Pivot = Pivot:FindFirstChild("ParticleCircle")
    end

    if not (if Pivot == nil then Pivot else Pivot:IsA("BasePart")) then
        Pivot = nil
    end

    if Pivot then
        local t6 = {
            Pivot.Fire1,
            Pivot.Fire2,
            Pivot.Fire3
        }

        local function v66(p49) -- line: 704
            p49.Enabled = true
        end

        for v67, v68 in t6 do
            local _ = v67 - 1

            v68.Enabled = true
        end

        task.delay(0.3, function() -- line: 710
            -- upvalues: t6 (copy)
            local function v69(p50) -- line: 711
                p50.Enabled = false
            end

            for v70, v71 in t6 do
                local _ = v70 - 1

                v71.Enabled = false
            end
        end)
    end

    if if v63 == nil then v63 else v63.IsPlaying then
        v63.Stopped:Wait()
    end

    if v55.circleParent then
        local Scale = v55.circleParent:GetScale()
        local n2 = 0
        local connection

        connection = RunService.Heartbeat:Connect(function(p51) -- line: 734
            -- upvalues: v55 (copy), circleParent (copy), clone (copy), Scale (copy), n2 (ref), connection (ref), MathExtras (copy)
            n2 += p51

            local v73 = math.clamp(n2 / 0.75, 0, 1)
            local v74 = MathExtras:lerp(Scale, 0.01, v73)

            if v55 ~= nil then
                v55.circleParent:ScaleTo(v74)
            end

            if not (v73 >= 1) then
                return
            end

            connection:Disconnect()

            if v55 ~= nil then
                v55.castingMaid:DoCleaning()
            end

            if v55 ~= nil then
                v55.summonMaid:DoCleaning()
            end

            if circleParent ~= nil then
                circleParent:Destroy()
            end

            if clone ~= nil then
                clone:Destroy()
            end
        end)
        v55.summonMaid:GiveTask(connection)
    end

    p43.playerCastingDataMap[p44] = nil
end

function self.enableTargeting(p52) -- line: 769
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), AbilityId (copy), CooldownId (copy), AbilityIndicatorUtil (copy), SummonerKitBalance (copy), summoner_getPlayerSpellData (copy), v3 (copy), v4 (copy)
    local Character, v75

    if p52.targetIndicator then
        v75 = true
    elseif p52:canActivateTargeting() then
        p52.targetingMaid:DoCleaning()
        p52.targetPosition = nil
        p52.targetInRange = false
        p52.awaitingSummonStart = false
        Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        v75 = false
    else
        v75 = true
    end

    if v75 then
        return nil
    end

    local v76 = if Character then p52:createCastRangeIndicator(Character - Vector3.new(0, 3, 0), p52.targetingMaid) else nil
    local maxRadius = summoner_getPlayerSpellData(Players.LocalPlayer).maxRadius
    local v79 = make("Part", {
        Name = "KaidaSummonTargetIndicator",
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Transparency = 1,
        Size = Vector3.new(0.25, maxRadius * 2, maxRadius * 2),
        Material = Enum.Material.Neon,
        Shape = Enum.PartType.Cylinder,
        Color = v4,
        Parent = Workspace
    })

    p52.targetIndicator = v79
    p52.targetingMaid:GiveTask(v79)

    local function v80(p53) -- line: 811
        -- upvalues: p52 (copy), Flamework (copy), Players (copy), AbilityId (copy), CooldownId (copy)
        if not p52.targetInRange or not p52.targetPosition or p52.awaitingSummonStart or Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUMMONER_START_CHARGING) > 0 then
            return nil
        end

        local targetPosition = p52.targetPosition

        p52.awaitingSummonStart = true
        p52:updateActivateIndicatorAbilityState()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SUMMONER_START_CHARGING, p53, {
            targetPosition = targetPosition
        })
        p52.targetingMaid:GiveTask(task.delay(1, function() -- line: 825
            -- upvalues: p52 (copy), Players (copy)
            if not p52.targetIndicator or p52:isPlayerCastingSpell(Players.LocalPlayer) then
                return nil
            end

            p52.awaitingSummonStart = false
            p52:updateActivateIndicatorAbilityState()
        end))
    end

    p52.targetingMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Kaida Summon",
        boundFunction = function(_, p55, p56) -- boundFunction | line: 836
            -- upvalues: v80 (copy)
            if p55 ~= Enum.UserInputState.Begin then
                return nil
            end

            v80(p56)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 844
                -- upvalues: v80 (copy)
                return v80()
            end
        }
    }))
    p52.targetingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 849
        -- upvalues: p52 (copy), v76 (copy), DeviceUtil (copy), Players (copy), Workspace (copy), AbilityIndicatorUtil (copy), SummonerKitBalance (copy), v3 (copy), v4 (copy)
        local CurrentCamera = Workspace.CurrentCamera
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not (CurrentCamera and Character and p52.targetIndicator) then
            p52.targetInRange = false

            return nil
        end

        local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
        local v82, v83

        if DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls() then
            v83 = CurrentCamera.CFrame.LookVector
            v82 = CurrentCamera.CFrame.Position
        else
            v83 = UnitRay.Direction
            v82 = UnitRay.Origin
        end

        local v84 = AbilityIndicatorUtil:calculateBlockTargetPoint(v82, v83, 300, nil, {
            allowArenaBarrierTarget = false
        })

        p52.targetPosition = v84

        if v76 then
            local v85 = if v84 == nil then v84 else v84.Y

            if v85 == nil then
                v85 = Character.Y - 3
            end

            v76:PivotTo(CFrame.new(Vector3.new(Character.X, v85, Character.Z) + Vector3.new(0, 0.15, 0)))
        end

        p52.targetInRange = v84 ~= nil and (v84 - Character).Magnitude <= SummonerKitBalance.SPELL_CAST_RANGE
        p52.targetIndicator.Transparency = v84 == nil and 1 or 0.65

        if not v84 then
            return nil
        end

        local targetIndicator = p52.targetIndicator

        if p52.targetInRange then
            targetIndicator.Color = v3
        else
            targetIndicator.Color = v4
        end

        local v87 = CFrame.new(v84 + Vector3.new(0, 0.05, 0))
        local v88 = CFrame.Angles(0, 0, 1.5707963267948966)

        p52.targetIndicator.CFrame = v87 * v88
    end))
end

function self.disableTargeting(p57) -- line: 894
    p57.targetingMaid:DoCleaning()
    p57.targetIndicator = nil
    p57.targetPosition = nil
    p57.targetInRange = false
    p57.awaitingSummonStart = false
    p57:updateActivateIndicatorAbilityState()
end

function self.canActivateTargeting(p58) -- line: 902
    -- upvalues: Flamework (copy), Players (copy), CooldownId (copy)
    return not p58.awaitingSummonStart and not p58:isPlayerCastingSpell(Players.LocalPlayer) and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUMMONER_START_CHARGING) <= 0
end

function self.restoreActivateIndicatorAbility(p59) -- line: 905
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
    p59.finishAbilityRequestId += 1

    local finishAbilityRequestId, abilityRef = p59.finishAbilityRequestId, p59.abilityRef

    if abilityRef ~= nil then
        abilityRef.Destroy()
    end

    p59.abilityRef = nil
    p59.activateIndicatorAbility = nil

    if not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
        return nil
    end

    task.defer(function() -- line: 917
        -- upvalues: p59 (copy), finishAbilityRequestId (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
        if finishAbilityRequestId ~= p59.finishAbilityRequestId or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
            return nil
        end

        local v89 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_ACTIVATE_INDICATOR = AbilityId.SUMMONER_ACTIVATE_INDICATOR
        local t10 = {}

        for v90, v91 in AbilityMeta[AbilityId.SUMMONER_ACTIVATE_INDICATOR].triggerConfig do
            t10[v90] = v91
        end

        local v92 = v89:enableAbility(SUMMONER_ACTIVATE_INDICATOR, t10)
        local v93 = v89:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR)

        v92:andThen(function(p60) -- line: 930
            -- upvalues: v89 (copy), v93 (copy), p59 (copy), finishAbilityRequestId (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy)
            if finishAbilityRequestId ~= p59.finishAbilityRequestId or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
                if v89:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR) == v93 then
                    p60.Destroy()
                end

                return nil
            end

            p59.abilityRef = p60
            p59.activateIndicatorAbility = v89:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR)
            p59:updateActivateIndicatorAbilityState()
        end)
    end)
end

function self.updateActivateIndicatorAbilityState(p61) -- line: 944
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), CooldownId (copy)
    local activateIndicatorAbility = p61.activateIndicatorAbility

    if not activateIndicatorAbility then
        return nil
    end

    local READY = AbilityState.READY

    if p61.awaitingSummonStart or p61:isPlayerCastingSpell(Players.LocalPlayer) then
        READY = AbilityState.DISABLED
    elseif Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUMMONER_START_CHARGING) > 0 then
        READY = AbilityState.ON_COOLDOWN
    end

    if activateIndicatorAbility.abilityState ~= READY then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(activateIndicatorAbility, READY)
    end
end

function self.enableFinishChargingAbility(p62) -- line: 959
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
    p62.finishAbilityRequestId += 1

    local finishAbilityRequestId, abilityRef = p62.finishAbilityRequestId, p62.abilityRef

    if abilityRef ~= nil then
        abilityRef.Destroy()
    end

    p62.abilityRef = nil
    p62.activateIndicatorAbility = nil
    task.defer(function() -- line: 968
        -- upvalues: p62 (copy), finishAbilityRequestId (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
        if finishAbilityRequestId ~= p62.finishAbilityRequestId or not p62:isPlayerCastingSpell(Players.LocalPlayer) then
            return nil
        end

        local v94 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_FINISH_CHARGING = AbilityId.SUMMONER_FINISH_CHARGING
        local t11 = {}

        for v95, v96 in AbilityMeta[AbilityId.SUMMONER_FINISH_CHARGING].triggerConfig do
            t11[v95] = v96
        end

        local v97 = v94:enableAbility(SUMMONER_FINISH_CHARGING, t11)
        local v98 = v94:getEnabledAbility(AbilityId.SUMMONER_FINISH_CHARGING)

        v97:andThen(function(p63) -- line: 981
            -- upvalues: v94 (copy), v98 (copy), p62 (copy), finishAbilityRequestId (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy)
            if finishAbilityRequestId ~= p62.finishAbilityRequestId or not p62:isPlayerCastingSpell(Players.LocalPlayer) or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
                if v94:getEnabledAbility(AbilityId.SUMMONER_FINISH_CHARGING) == v98 then
                    p63.Destroy()
                end

                return nil
            end

            local abilityRef = p62.abilityRef

            if abilityRef ~= nil then
                abilityRef.Destroy()
            end

            p62.abilityRef = p63
        end)
    end)
end

function self.isPlayerCastingSpell(p64, p65) -- line: 997
    local v99 = p64.playerCastingDataMap[p65]

    return v99 ~= nil and not v99.finishedCasting
end

function self.cancelSummon(p66, p67) -- line: 1009
    -- upvalues: Players (copy)
    local v100 = p66.playerCastingDataMap[p67]

    if v100 then
        v100.castingMaid:DoCleaning()
        v100.summonMaid:DoCleaning()
        p66.playerCastingDataMap[p67] = nil
    end

    if p67 ~= Players.LocalPlayer then
        return
    end

    p66:disableTargeting()
    p66.localChargingMaid:DoCleaning()
    p66:restoreActivateIndicatorAbility()
end

KnitClient.CreateController(self.new())

return nil
