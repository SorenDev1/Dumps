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
    p4:GiveTask(ClientSyncEvents.CooldownExpired:connect(function(p8) -- line: 134
        -- upvalues: p3 (copy), Players (copy), CooldownId (copy)
        if p8.cooldownId ~= CooldownId.SUMMONER_START_CHARGING then
            return nil
        end

        if not p3:isPlayerCastingSpell(Players.LocalPlayer) then
            p3.awaitingSummonStart = false
        end

        p3:updateActivateIndicatorAbilityState()
    end))
    p4:GiveTask(WatchCharacter(function(p9, _, _) -- line: 144
        -- upvalues: p3 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if p9 ~= Players.LocalPlayer or not isUsingKit(p9, BedwarsKit.SUMMONER) then
            return nil
        end

        p3:initializePlayer()
    end))
end

function self.onKitLocalDeactivated(p12) -- line: 154
    -- upvalues: Players (copy)
    p12.levelUpUiMaid:DoCleaning()

    local v9 = p12.playerCastingDataMap[Players.LocalPlayer]

    if v9 then
        v9.castingMaid:DoCleaning()
        v9.summonMaid:DoCleaning()
        v9.circleParent:Destroy()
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

function self.onKitReplicationActivated(p13, p14) -- line: 179
    -- upvalues: default (copy)
    p14:GiveTask(default.Client:Get("SummonerStartSummonSpellFromServer"):Connect(function(p15) -- line: 181
        -- upvalues: p13 (copy)
        p13:startChargingSummon(p15.player, p15.startTime, p15.targetPosition)
    end))
    p14:GiveTask(default.Client:Get("SummonerFinishSummonSpellFromServer"):Connect(function(p16) -- line: 185
        -- upvalues: p13 (copy)
        p13:finishChargingSummon(p16.player, p16.tier, p16.targetPosition, p16.radius)
    end))

    local connection = default.Client:Get("SummonerDeath"):Connect(function(p17) -- line: 189
        -- upvalues: p13 (copy)
        return p13:cancelSummon(p17.player)
    end)

    p14:GiveTask(function() -- line: 192
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
    p14:GiveTask(default.Client:Get("SummonerCancelSummon"):Connect(function(p18) -- line: 196
        -- upvalues: p13 (copy)
        return p13:cancelSummon(p18.player)
    end))
end

function self.onKitReplicationDeactivated(p19) -- line: 200
    local playerCastingDataMap = p19.playerCastingDataMap

    local function v10(p20) -- line: 202
        p20.castingMaid:DoCleaning()
        p20.summonMaid:DoCleaning()
        p20.circleParent:Destroy()
    end

    for _, v11 in playerCastingDataMap do
        v11.castingMaid:DoCleaning()
        v11.summonMaid:DoCleaning()
        v11.circleParent:Destroy()
    end

    table.clear(p19.playerCastingDataMap)
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 212
end

function self.onAbilityUsed(_, _, _) -- line: 214
end

function self.handleLocalAbilityUsed(p27, p28) -- line: 216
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

function self.initializePlayer(p29) -- line: 231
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

function self.startChargingSummon(p30, p31, p32, p33) -- line: 242
    -- upvalues: Flamework (copy), src2 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SummonerKitBalance (copy), summoner_getPlayerSpellLevel (copy), summoner_getTotalCastTimeRequired (copy), SummonerKitCastBarUI (copy)
    if p31 == Players.LocalPlayer then
        p30.awaitingSummonStart = false
        p30:disableTargeting()
        p30:updateActivateIndicatorAbilityState()

        if p33 then
            p30:createCastRangeIndicator(p33, p30.localChargingMaid)
        end

        local v13 = math.max(p32 + ClientSyncEvents.CastTimeModifierCheck:fire(SummonerKitBalance.SPELL_MINIMUM_CAST_TIME).castTime - Workspace:GetServerTimeNow(), 0)

        p30.localChargingMaid:GiveTask(task.delay(v13, function() -- line: 253
            -- upvalues: p30 (copy), p31 (copy)
            if p30:isPlayerCastingSpell(p31) then
                p30:enableFinishChargingAbility()
            end
        end))

        local v14 = summoner_getPlayerSpellLevel(p31)

        if v14 == nil then
            v14 = 1
        end

        local v15 = summoner_getTotalCastTimeRequired(v14)
        local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v15).castTime
        local v16 = v14 / 4
        local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SummonerKitCastBarUI, {
            HideOnComplete = true,
            Size = UDim2.fromScale(v16, 0.03),
            StartTime = p32,
            EndTime = p32 + castTime,
            ProgressBarConfig = {
                Flip = false,
                GradientRotation = 0,
                BarGradient = ColorSequence.new(Color3.fromRGB(74, 20, 92), Color3.fromRGB(140, 36, 120))
            },
            PlayerSpellLevel = v14
        }))

        p30.localChargingMaid:GiveTask(v17)
    end

    p30:createExpandingMagicCircle(p31, p32, p33)
end

function self.createCastRangeIndicator(_, p35, p36) -- line: 285
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), SummonerKitBalance (copy), EffectUtil (copy), v2 (copy)
    local v18 = SummonerKitBalance.SPELL_CAST_RANGE * 2
    local clone = ReplicatedStorage.Assets.Effects.CircleRing:Clone()
    local v19 = math.max(clone.Size.X, clone.Size.Z)
    local v20 = if v19 > 0 then v18 / v19 else 1

    clone.Name = "KaidaSummonCastRangeIndicator"
    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.CastShadow = false
    clone.Transparency = 1
    clone.Size = Vector3.new(v18, 0.1, v18)

    local Descendants = clone:GetDescendants()

    local function v21(p37) -- line: 299
        -- upvalues: v2 (copy)
        if p37:IsA("ImageLabel") then
            p37.ImageColor3 = v2
            p37.ImageTransparency = p37.Name == "SolidCircle" and 0.9 or 0.65
        elseif p37:IsA("ParticleEmitter") or p37:IsA("Light") then
            p37.Enabled = false
        end
    end

    for v22, v23 in Descendants do
        local _ = v22 - 1

        if v23:IsA("ImageLabel") then
            v23.ImageColor3 = v2
            v23.ImageTransparency = v23.Name == "SolidCircle" and 0.9 or 0.65
        elseif v23:IsA("ParticleEmitter") or v23:IsA("Light") then
            v23.Enabled = false
        end
    end

    EffectUtil:scaleEffect({
        clone
    }, v20)
    clone:PivotTo(CFrame.new(p35 + Vector3.new(0, 0.15, 0)))
    clone.Parent = Workspace
    p36:GiveTask(clone)

    return clone
end

function self.createExpandingMagicCircle(p38, p39, p40, p41) -- line: 316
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
    local v24 = Summoner_SummonCircle

    if Character2 then
        local v26 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)]
        local kaida = v26.kaida

        if kaida ~= nil then
            kaida = kaida.summon_circle
        end

        if kaida then
            local kaida = v26.kaida

            if kaida ~= nil then
                kaida = kaida.summon_circle
            end

            v24 = kaida
        end
    end

    local clone = v24:Clone()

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

    local v27 = p38.playerCastingDataMap[p39]

    if v27 then
        v27.castingMaid:DoCleaning()
        v27.summonMaid:DoCleaning()
        p38.playerCastingDataMap[p39] = nil
    end

    local v28 = if p41 then p41 + Vector3.new(0, 0.05, 0) else Character.Position - Vector3.new(0, 3, 0)
    local v29 = CFrame.new(v28)

    clone:PivotTo(v29)

    local v30 = summoner_getPlayerSpellData(p39)
    local v31 = summoner_getPlayerSpellLevel(p39)

    if v31 == nil then
        v31 = 1
    end

    local v32 = summoner_getTotalCastTimeRequired(v31)
    local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v32).castTime
    local maxRadius = v30.maxRadius
    local v33 = Maid.new()
    local v34 = Maid.new()

    v34:GiveTask(clone)

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p42) -- line: 407
        -- upvalues: p39 (copy), p40 (copy), clone (copy), Pivot (ref), v29 (copy), castTime (copy), maxRadius (copy), n1 (ref), connection (ref), Workspace (copy), EntityUtil (copy), summoner_getSpellRadius (copy)
        local v35 = clone

        if clone ~= nil then
            v35 = clone.Parent
        end

        local v36 = v35 == nil

        if not v36 then
            local v37 = EntityUtil:getEntity(p39)

            if v37 ~= nil then
                v37 = v37:isDead()
            end

            v36 = v37
        end

        if v36 then
            connection:Disconnect()

            return nil
        end

        clone:ScaleTo(summoner_getSpellRadius(Workspace:GetServerTimeNow() - p40, castTime, maxRadius) * 2)
        n1 += p42

        local v40 = Pivot

        if Pivot ~= nil then
            v40 = Pivot.Parent
        end

        if v40 == nil then
            return
        end

        local v42 = CFrame.Angles(0, math.rad(n1 * 60), 0)

        Pivot.Ring1.CFrame = v29 * v42

        local v44 = CFrame.Angles(0, math.rad(n1 * 10), 0)

        Pivot.Ring2.CFrame = v29 * v44

        local v46 = CFrame.Angles(0, math.rad(-n1 * 80), 0)

        Pivot.Ring3.CFrame = v29 * v46

        local v48 = CFrame.Angles(0, math.rad(n1 * 30), 0)

        Pivot.PortalBottom.CFrame = v29 * v48

        local v50 = CFrame.Angles(0, math.rad(n1 * -30), 0)

        Pivot.PortalTop.CFrame = v29 * v50
    end)
    v33:GiveTask(connection)

    local t4 = {
        finishedCasting = false,
        castingMaid = v33,
        summonMaid = v34,
        circleParent = clone
    }

    p38.playerCastingDataMap[p39] = t4
    v33:GiveTask(function() -- line: 456
        -- upvalues: p38 (copy), p39 (copy), clone (copy)
        local v51 = p38.playerCastingDataMap[p39]

        if v51 and not v51.finishedCasting and clone then
            clone:Destroy()
        end
    end)

    local SUMMONER_SUMMON_CHANNEL_LOOP = GameSound.SUMMONER_SUMMON_CHANNEL_LOOP
    local v52 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p39)
    local kaida

    if v52 ~= nil then
        kaida = v52.kaida

        if kaida ~= nil then
            kaida = kaida.summonChannelLoopSound
        end
    else
        kaida = v52
    end

    if kaida ~= "" and kaida then
        SUMMONER_SUMMON_CHANNEL_LOOP = v52.kaida.summonChannelLoopSound
    end

    local t5 = {
        looped = true,
        parent = clone.PrimaryPart
    }
    local PrimaryPart = clone.PrimaryPart

    t5.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
    t5.category = AudioCategory.EFFECTS
    v33:GiveTask((AudioManager:playAudio(SUMMONER_SUMMON_CHANNEL_LOOP, t5)))

    local v53 = summoner_getTotalCastTimeRequired(v31)
    local castTime2 = ClientSyncEvents.CastTimeModifierCheck:fire(v53).castTime

    task.delay(castTime2 + 1, function() -- line: 514
        -- upvalues: p38 (copy), p39 (copy), v33 (copy), v34 (copy), t4 (copy), Players (copy)
        if p38.playerCastingDataMap[p39] ~= t4 or t4.finishedCasting then
            return nil
        end

        v33:DoCleaning()
        v34:DoCleaning()
        p38.playerCastingDataMap[p39] = nil

        if p39 == Players.LocalPlayer then
            p38.localChargingMaid:DoCleaning()
            p38:restoreActivateIndicatorAbility()
        end
    end)
end

function self.finishChargingSummon(p43, p44, _, p46, p47) -- line: 535
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), MathExtras (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    if p44 == Players.LocalPlayer then
        p43.localChargingMaid:DoCleaning()
        p43:restoreActivateIndicatorAbility()
    end

    local v54 = p43.playerCastingDataMap[p44]

    if not v54 then
        return nil
    end

    v54.finishedCasting = true
    v54.castingMaid:DoCleaning()

    local circleParent = v54.circleParent

    v54.summonMaid:GiveTask(task.delay(4, function() -- line: 556
        -- upvalues: p43 (copy), p44 (copy), v54 (copy)
        if p43.playerCastingDataMap[p44] == v54 then
            p43.playerCastingDataMap[p44] = nil
        end

        v54.summonMaid:DoCleaning()
    end))

    if p46 then
        circleParent:PivotTo(CFrame.new(p46 + Vector3.new(0, 0.05, 0)))
    end

    if p47 ~= nil then
        circleParent:ScaleTo(p47 * 2)
    end

    local SUMMONER_SUMMON_FINISH = GameSound.SUMMONER_SUMMON_FINISH
    local v55 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p44)
    local kaida

    if v55 ~= nil then
        kaida = v55.kaida

        if kaida ~= nil then
            kaida = kaida.summonFinishSound
        end
    else
        kaida = v55
    end

    if kaida ~= "" and kaida then
        SUMMONER_SUMMON_FINISH = v55.kaida.summonFinishSound
    end

    local Position = circleParent:GetPivot().Position

    AudioManager:playAudio(SUMMONER_SUMMON_FINISH, {
        position = Position,
        category = AudioCategory.EFFECTS
    })

    local kaida2

    if v55 ~= nil then
        kaida2 = v55.kaida

        if kaida2 ~= nil then
            kaida2 = kaida2.summonFinishOverlaySound
        end
    else
        kaida2 = v55
    end

    if kaida2 ~= "" and kaida2 then
        AudioManager:playAudio(v55.kaida.summonFinishOverlaySound, {
            position = Position,
            category = AudioCategory.EFFECTS
        })
    end

    local Summoner_DragonHead = ReplicatedStorage.Assets.Misc.Kaida.Summoner_DragonHead
    local Character = p44.Character
    local v56 = Summoner_DragonHead

    if Character then
        local v58 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)]
        local kaida = v58.kaida

        if kaida ~= nil then
            kaida = kaida.dragon_head
        end

        if kaida then
            local kaida = v58.kaida

            if kaida ~= nil then
                kaida = kaida.dragon_head
            end

            v56 = kaida
        end
    end

    local clone = v56:Clone()

    v54.summonMaid:GiveTask(clone)

    if KnitClient2.Controllers.SummonerKitSkinController:isPrismaticSkin(p44) then
        KnitClient2.Controllers.SummonerKitSkinController:applyDragonHeadRGB(clone)
    end

    clone.Parent = Workspace

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        local Children = clone:GetChildren()

        local function v59(p48) -- line: 632
            if p48:IsA("MeshPart") then
                p48.Transparency = 0.6
            end
        end

        for v60, v61 in Children do
            local _ = v60 - 1

            if v61:IsA("MeshPart") then
                v61.Transparency = 0.6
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

    local v62 = AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_DRAGON_ATTACK), {
        looped = false,
        speed = 1.2
    })

    if v62 then
        local v63 = false
        local connection = RunService.Heartbeat:Connect(function() -- line: 668
            -- upvalues: circleParent (copy), clone (copy), v62 (copy), v63 (ref)
            if not (v62.TimePosition > 0.1) or v63 then
                return
            end

            local Position = circleParent:GetPivot().Position

            clone:PivotTo((CFrame.new(Position - Vector3.new(0, 0, 0))))
            v63 = true
        end)

        v54.summonMaid:GiveTask(connection)
        v54.summonMaid:GiveTask(v62.Stopped:Connect(function() -- line: 678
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

        local function v65(p49) -- line: 702
            p49.Enabled = true
        end

        for v66, v67 in t6 do
            local _ = v66 - 1

            v67.Enabled = true
        end

        task.delay(0.3, function() -- line: 708
            -- upvalues: t6 (copy)
            local function v68(p50) -- line: 709
                p50.Enabled = false
            end

            for v69, v70 in t6 do
                local _ = v69 - 1

                v70.Enabled = false
            end
        end)
    end

    if if v62 == nil then v62 else v62.IsPlaying then
        v62.Stopped:Wait()
    end

    if v54.circleParent then
        local Scale = v54.circleParent:GetScale()
        local n2 = 0
        local connection

        connection = RunService.Heartbeat:Connect(function(p51) -- line: 732
            -- upvalues: v54 (copy), circleParent (copy), clone (copy), Scale (copy), n2 (ref), connection (ref), MathExtras (copy)
            n2 += p51

            local v72 = math.clamp(n2 / 0.75, 0, 1)
            local v73 = MathExtras:lerp(Scale, 0.01, v72)

            if v54 ~= nil then
                v54.circleParent:ScaleTo(v73)
            end

            if not (v72 >= 1) then
                return
            end

            connection:Disconnect()

            if v54 ~= nil then
                v54.castingMaid:DoCleaning()
            end

            if v54 ~= nil then
                v54.summonMaid:DoCleaning()
            end

            if circleParent ~= nil then
                circleParent:Destroy()
            end

            if clone ~= nil then
                clone:Destroy()
            end
        end)
        v54.summonMaid:GiveTask(connection)
    end

    p43.playerCastingDataMap[p44] = nil
end

function self.enableTargeting(p52) -- line: 767
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), AbilityId (copy), CooldownId (copy), AbilityIndicatorUtil (copy), SummonerKitBalance (copy), summoner_getPlayerSpellData (copy), v3 (copy), v4 (copy)
    local Character, v74

    if p52.targetIndicator then
        v74 = true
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

        v74 = false
    else
        v74 = true
    end

    if v74 then
        return nil
    end

    local v75 = if Character then p52:createCastRangeIndicator(Character - Vector3.new(0, 3, 0), p52.targetingMaid) else nil
    local maxRadius = summoner_getPlayerSpellData(Players.LocalPlayer).maxRadius
    local v78 = make("Part", {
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

    p52.targetIndicator = v78
    p52.targetingMaid:GiveTask(v78)

    local function v79(p53) -- line: 809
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
        p52.targetingMaid:GiveTask(task.delay(1, function() -- line: 823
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
        boundFunction = function(_, p55, p56) -- boundFunction | line: 834
            -- upvalues: v79 (copy)
            if p55 ~= Enum.UserInputState.Begin then
                return nil
            end

            v79(p56)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 842
                -- upvalues: v79 (copy)
                return v79()
            end
        }
    }))
    p52.targetingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 847
        -- upvalues: p52 (copy), v75 (copy), DeviceUtil (copy), Players (copy), Workspace (copy), AbilityIndicatorUtil (copy), SummonerKitBalance (copy), v3 (copy), v4 (copy)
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
        local v81, v82

        if DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls() then
            v82 = CurrentCamera.CFrame.LookVector
            v81 = CurrentCamera.CFrame.Position
        else
            v82 = UnitRay.Direction
            v81 = UnitRay.Origin
        end

        local v83 = AbilityIndicatorUtil:calculateBlockTargetPoint(v81, v82, 300, nil, {
            allowArenaBarrierTarget = false
        })

        p52.targetPosition = v83

        if v75 then
            local v84 = if v83 == nil then v83 else v83.Y

            if v84 == nil then
                v84 = Character.Y - 3
            end

            v75:PivotTo(CFrame.new(Vector3.new(Character.X, v84, Character.Z) + Vector3.new(0, 0.15, 0)))
        end

        p52.targetInRange = v83 ~= nil and (v83 - Character).Magnitude <= SummonerKitBalance.SPELL_CAST_RANGE
        p52.targetIndicator.Transparency = v83 == nil and 1 or 0.65

        if not v83 then
            return nil
        end

        local targetIndicator = p52.targetIndicator

        if p52.targetInRange then
            targetIndicator.Color = v3
        else
            targetIndicator.Color = v4
        end

        local v86 = CFrame.new(v83 + Vector3.new(0, 0.05, 0))
        local v87 = CFrame.Angles(0, 0, 1.5707963267948966)

        p52.targetIndicator.CFrame = v86 * v87
    end))
end

function self.disableTargeting(p57) -- line: 892
    p57.targetingMaid:DoCleaning()
    p57.targetIndicator = nil
    p57.targetPosition = nil
    p57.targetInRange = false
    p57.awaitingSummonStart = false
    p57:updateActivateIndicatorAbilityState()
end

function self.canActivateTargeting(p58) -- line: 900
    -- upvalues: Flamework (copy), Players (copy), CooldownId (copy)
    return not p58.awaitingSummonStart and not p58:isPlayerCastingSpell(Players.LocalPlayer) and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUMMONER_START_CHARGING) <= 0
end

function self.restoreActivateIndicatorAbility(p59) -- line: 903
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

    task.defer(function() -- line: 915
        -- upvalues: p59 (copy), finishAbilityRequestId (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
        if finishAbilityRequestId ~= p59.finishAbilityRequestId or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
            return nil
        end

        local v88 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_ACTIVATE_INDICATOR = AbilityId.SUMMONER_ACTIVATE_INDICATOR
        local t10 = {}

        for v89, v90 in AbilityMeta[AbilityId.SUMMONER_ACTIVATE_INDICATOR].triggerConfig do
            t10[v89] = v90
        end

        local v91 = v88:enableAbility(SUMMONER_ACTIVATE_INDICATOR, t10)
        local v92 = v88:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR)

        v91:andThen(function(p60) -- line: 928
            -- upvalues: v88 (copy), v92 (copy), p59 (copy), finishAbilityRequestId (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy)
            if finishAbilityRequestId ~= p59.finishAbilityRequestId or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
                if v88:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR) == v92 then
                    p60.Destroy()
                end

                return nil
            end

            p59.abilityRef = p60
            p59.activateIndicatorAbility = v88:getEnabledAbility(AbilityId.SUMMONER_ACTIVATE_INDICATOR)
            p59:updateActivateIndicatorAbilityState()
        end)
    end)
end

function self.updateActivateIndicatorAbilityState(p61) -- line: 942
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

function self.enableFinishChargingAbility(p62) -- line: 957
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
    p62.finishAbilityRequestId += 1

    local finishAbilityRequestId, abilityRef = p62.finishAbilityRequestId, p62.abilityRef

    if abilityRef ~= nil then
        abilityRef.Destroy()
    end

    p62.abilityRef = nil
    p62.activateIndicatorAbility = nil
    task.defer(function() -- line: 966
        -- upvalues: p62 (copy), finishAbilityRequestId (copy), Flamework (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), BedwarsKit (copy), isUsingKit (copy)
        if finishAbilityRequestId ~= p62.finishAbilityRequestId or not p62:isPlayerCastingSpell(Players.LocalPlayer) then
            return nil
        end

        local v93 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_FINISH_CHARGING = AbilityId.SUMMONER_FINISH_CHARGING
        local t11 = {}

        for v94, v95 in AbilityMeta[AbilityId.SUMMONER_FINISH_CHARGING].triggerConfig do
            t11[v94] = v95
        end

        local v96 = v93:enableAbility(SUMMONER_FINISH_CHARGING, t11)
        local v97 = v93:getEnabledAbility(AbilityId.SUMMONER_FINISH_CHARGING)

        v96:andThen(function(p63) -- line: 979
            -- upvalues: v93 (copy), v97 (copy), p62 (copy), finishAbilityRequestId (copy), Players (copy), AbilityId (copy), BedwarsKit (copy), isUsingKit (copy)
            if finishAbilityRequestId ~= p62.finishAbilityRequestId or not p62:isPlayerCastingSpell(Players.LocalPlayer) or not isUsingKit(Players.LocalPlayer, BedwarsKit.SUMMONER) then
                if v93:getEnabledAbility(AbilityId.SUMMONER_FINISH_CHARGING) == v97 then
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

function self.isPlayerCastingSpell(p64, p65) -- line: 995
    local v98 = p64.playerCastingDataMap[p65]

    return v98 ~= nil and not v98.finishedCasting
end

function self.cancelSummon(p66, p67) -- line: 1007
    -- upvalues: Players (copy)
    local v99 = p66.playerCastingDataMap[p67]

    if v99 then
        v99.castingMaid:DoCleaning()
        v99.summonMaid:DoCleaning()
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
