-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, MathExtras, AudioManager = out.AnimationUtil, out.MathExtras, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ActionUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "util", "action-util").ActionUtil
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-util")
local summoner_getPlayerSpellLevel, summoner_getTotalCastTimeRequired = v1.summoner_getPlayerSpellLevel, v1.summoner_getTotalCastTimeRequired
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType
local HalloweenUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-util").HalloweenUpgradeUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local SummonerKitCastBarUI = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "kit", "kits", "summoner", "ui", "summoner-kit-cast-bar-ui").SummonerKitCastBarUI
local SummonerKitLevelUI = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "kit", "kits", "summoner", "ui", "summoner-kit-level-ui").SummonerKitLevelUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "HalloweenKaidaController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenKaidaController"
    p1.localChargingMaid = Maid.new()
    p1.levelUpUiMaid = Maid.new()
    p1.initializedUI = false
    p1.inited = false
    p1.playerCastingDataMap = {}
    p1.debugging = false
end

function self.KnitStart(p2) -- line: 66
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 69
    -- upvalues: HalloweenKit (copy), default (copy)
    default.Client:Get("HalloweenSetKit"):Connect(function(p4) -- line: 70
        -- upvalues: p3 (copy), HalloweenKit (copy)
        if not p3.inited then
            if p4.kit == HalloweenKit.SUMMONER then
                p3:initializePlayer()
            end

            p3.inited = true
        end
    end)
    default.Client:Get("SummonerStartSummonSpellFromServer"):Connect(function(p5) -- line: 78
        -- upvalues: p3 (copy)
        p3:startChargingSummon(p5.player, p5.startTime)
    end)
    default.Client:Get("SummonerFinishSummonSpellFromServer"):Connect(function(p6) -- line: 81
        -- upvalues: p3 (copy)
        p3:finishChargingSummon(p6.player, p6.tier)
    end)
    default.Client:Get("SummonerDeath"):Connect(function(p7) -- line: 84
        -- upvalues: p3 (copy)
        return p3:cancelSummon(p7.player)
    end)
    default.Client:Get("SummonerCancelSummon"):Connect(function(p8) -- line: 87
        -- upvalues: p3 (copy)
        return p3:cancelSummon(p8.player)
    end)
end

function self.initializePlayer(p9) -- line: 91
    -- upvalues: Flamework (copy), src2 (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), SummonerKitLevelUI (copy)
    p9.localChargingMaid:DoCleaning()
    p9:enableStartChargingAbility()

    if not p9.initializedUI then
        p9.initializedUI = true
        p9.levelUpUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SummonerKitLevelUI)))
    end

    ClientSyncEvents.CanUseLocalAbility:connect(function(p10) -- line: 99
        -- upvalues: Players (copy), AbilityId (copy), EntityUtil (copy)
        if p10.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        if p10.ability ~= AbilityId.SUMMONER_START_CHARGING and p10.ability ~= AbilityId.SUMMONER_FINISH_CHARGING then
            return
        end

        if not EntityUtil:getPlayerFromEntityInstance(p10.userCharacter) then
            p10:setCancelled(true)

            return nil
        end

        local v4 = EntityUtil:getEntity(p10.userCharacter)

        if not v4 or not v4:isAlive() then
            p10:setCancelled(true)

            return nil
        end
    end)
end

function self.startChargingSummon(p11, p12, p13) -- line: 124
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), ActionUtil (copy), AbilityId (copy), SummonerKitBalance (copy), summoner_getPlayerSpellLevel (copy), summoner_getTotalCastTimeRequired (copy), SummonerKitCastBarUI (copy)
    if p12 == Players.LocalPlayer then
        local v5 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = false,
            moveSpeedMultiplier = SummonerKitBalance.CASTING_MOVE_SPEED_MULTIPLIER
        })
        local v6 = KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier({
            jumpHeightMultiplier = 0
        })

        p11.localChargingMaid:GiveTask(function() -- line: 136
            -- upvalues: v5 (copy), v6 (copy)
            v5.Destroy()
            v6.Destroy()
        end)
        p11.localChargingMaid:GiveTask(ActionUtil:disableActions({
            disableSword = true,
            disableAbilities = true,
            disableBlockPlacement = true,
            disableBlockBreaking = true,
            disableAiming = true,
            disableConsumingItems = true,
            player = p12,
            enabledAbilityOverrides = { AbilityId.SUMMONER_FINISH_CHARGING }
        }))
        task.delay(0.25, function() -- line: 152
            -- upvalues: p11 (copy)
            p11:enableFinishChargingAbility()
        end)

        local v7 = summoner_getPlayerSpellLevel(p12)

        if v7 == nil then
            v7 = 1
        end

        local v8 = v7 / 4
        local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SummonerKitCastBarUI, {
            HideOnComplete = true,
            Size = UDim2.fromScale(v8, 0.03),
            StartTime = p13,
            EndTime = p13 + summoner_getTotalCastTimeRequired(v7),
            ProgressBarConfig = {
                Flip = false,
                GradientRotation = 0,
                BarGradient = ColorSequence.new(Color3.fromRGB(74, 20, 92), Color3.fromRGB(140, 36, 120))
            },
            PlayerSpellLevel = v7
        }))

        p11.localChargingMaid:GiveTask(v9)
    end

    p11:createExpandingMagicCircle(p12, p13)
end

function self.createExpandingMagicCircle(p14, p15, p16) -- line: 180
    -- upvalues: MathExtras (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), SummonerKitBalance (copy), summoner_getPlayerSpellLevel (copy), summoner_getTotalCastTimeRequired (copy), HalloweenBalanceConfig (copy), HalloweenUpgradeType (copy), HalloweenUpgradeUtil (copy), GameSound (copy)
    local Character = p15.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.Kaida.Summoner_SummonCircle:Clone()

    clone.Parent = Workspace

    if RunService:IsStudio() and p14.debugging and clone.Pivot.DebugCircle then
        clone.Pivot.DebugCircle.Transparency = 0
    end

    local v10 = p14.playerCastingDataMap[p15]

    if v10 then
        v10.castingMaid:DoCleaning()
        p14.playerCastingDataMap[p15] = nil
    end

    local CharacterPosition = Character.Position
    local v11 = CFrame.new(CharacterPosition - Vector3.new(0, 3, 0))
    local v12 = v11

    clone:PivotTo(v11)

    local v13 = summoner_getPlayerSpellLevel(p15)

    if v13 == nil then
        v13 = 1
    end

    local v14 = summoner_getTotalCastTimeRequired(v13)
    local CIRCLE_MIN_RADIUS = SummonerKitBalance.CIRCLE_MIN_RADIUS
    local v15 = HalloweenBalanceConfig.KAIDA_SPELL_MAX_RADIUS_BY_LEVEL[v13 - 1 + 1]

    if v15 == nil then
        v15 = HalloweenBalanceConfig.KAIDA_SPELL_MAX_RADIUS_BY_LEVEL[1]
    end

    local v16 = v15
    local v17 = HalloweenUpgradeUtil:getAbilityStacks(p15, HalloweenUpgradeType.KAIDA_RADIUS)

    if v17 > 0 then
        v16 = v15 + HalloweenBalanceConfig.KAIDA_SPELL_MAX_RADIUS_BY_LEVEL[1] * (v17 * HalloweenBalanceConfig.KAIDA_EXPANSION_PERCENT / 100)
    end

    local v18 = Maid.new()
    local v19 = Maid.new()
    local n1 = 0
    local v20 = true
    local connection

    connection = RunService.Heartbeat:Connect(function(p17) -- line: 238
        -- upvalues: p15 (copy), p16 (copy), Character (ref), clone (copy), v12 (ref), v14 (copy), CIRCLE_MIN_RADIUS (copy), v16 (ref), n1 (ref), v20 (ref), connection (ref), MathExtras (copy), Workspace (copy), EntityUtil (copy)
        local v21 = clone

        if clone ~= nil then
            v21 = clone.Parent
        end

        local v22 = v21 == nil

        if not v22 then
            local v23 = EntityUtil:getEntity(p15)

            if v23 ~= nil then
                v23 = v23:isDead()
            end

            v22 = v23
        end

        if v22 then
            connection:Disconnect()

            return nil
        end

        if v20 then
            local v25 = math.clamp((Workspace:GetServerTimeNow() - p16) / v14, 0, 1)
            local v26 = MathExtras:lerp(CIRCLE_MIN_RADIUS, v16, v25) * 2
            local CharacterPosition = Character.Position

            v12 = CFrame.new(CharacterPosition - Vector3.new(0, 3, 0))
            clone:PivotTo(v12)
            clone:ScaleTo(v26)
        end

        n1 += p17

        local v28 = clone

        if clone ~= nil then
            v28 = clone.Pivot
        end

        if not v28 then
            return
        end

        local v29 = v12
        local v31 = CFrame.Angles(0, math.rad(n1 * 60), 0)

        clone.Pivot.Ring1.CFrame = v29 * v31

        local v32 = v12
        local v34 = CFrame.Angles(0, math.rad(n1 * 10), 0)

        clone.Pivot.Ring2.CFrame = v32 * v34

        local v35 = v12
        local v37 = CFrame.Angles(0, math.rad(-n1 * 80), 0)

        clone.Pivot.Ring3.CFrame = v35 * v37

        local v38 = v12
        local v40 = CFrame.Angles(0, math.rad(n1 * 30), 0)

        clone.Pivot.PortalBottom.CFrame = v38 * v40

        local v41 = v12
        local v43 = CFrame.Angles(0, math.rad(n1 * -30), 0)

        clone.Pivot.PortalTop.CFrame = v41 * v43
    end)
    v19:GiveTask(connection)
    p14.playerCastingDataMap[p15] = {
        finishedCasting = false,
        castingMaid = v18,
        summonMaid = v19,
        circleParent = clone
    }
    v18:GiveTask(function() -- line: 300
        -- upvalues: p14 (copy), p15 (copy), clone (copy), v20 (ref)
        v20 = false

        local v44 = p14.playerCastingDataMap[p15]

        if v44 and not v44.finishedCasting and clone then
            clone:Destroy()
        end
    end)

    local SUMMONER_SUMMON_CHANNEL_LOOP = GameSound.SUMMONER_SUMMON_CHANNEL_LOOP
    local t4 = {
        looped = true,
        parent = clone.PrimaryPart
    }
    local PrimaryPart = clone.PrimaryPart

    t4.position = if PrimaryPart ~= nil then PrimaryPart.Position else PrimaryPart
    v18:GiveTask((AudioManager:playAudio(SUMMONER_SUMMON_CHANNEL_LOOP, t4)))

    local v45 = summoner_getTotalCastTimeRequired(v13)

    task.delay(v45 + 0.1, function() -- line: 346
        -- upvalues: v18 (copy)
        v18:DoCleaning()
    end)
end

function self.finishChargingSummon(p18, p19, _) -- line: 351
    -- upvalues: AnimationUtil (copy), MathExtras (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), HalloweenBalanceConfig (copy), HalloweenUpgradeType (copy), HalloweenUpgradeUtil (copy), GameSound (copy)
    if p19 == Players.LocalPlayer then
        p18.localChargingMaid:DoCleaning()
        p18:enableStartChargingAbility()
    end

    local v46 = p18.playerCastingDataMap[p19]

    if not v46 then
        return nil
    end

    v46.finishedCasting = true
    v46.castingMaid:DoCleaning()

    local circleParent = v46.circleParent

    AudioManager:playAudio(GameSound.SUMMONER_SUMMON_FINISH, {
        position = circleParent.Pivot.Position
    })

    local clone = ReplicatedStorage.Assets.Misc.Kaida.Summoner_DragonHead:Clone()

    clone.Parent = Workspace

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        local Children = clone:GetChildren()

        local function v47(p21) -- line: 384
            if p21:IsA("MeshPart") then
                p21.Transparency = 0.6
            end
        end

        for v48, v49 in Children do
            local _ = v48 - 1

            if v49:IsA("MeshPart") then
                v49.Transparency = 0.6
            end
        end
    end

    v46.summonMaid:GiveTask(function() -- line: 395
    end)

    local LookVector = clone.PrimaryPart.CFrame.LookVector

    if p19.Character then
        LookVector = Vector3.new(p19.Character.PrimaryPart.CFrame.LookVector.X, 0, p19.Character.PrimaryPart.CFrame.LookVector.Z).Unit
    end

    math.atan2(LookVector.X, LookVector.Z)

    local Position = circleParent:GetPivot().Position

    clone:PivotTo((CFrame.new(Position - Vector3.new(0, 13, 0))))

    local v50 = AnimationUtil:playAnimation(clone.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SUMMONER_DRAGON_ATTACK), {
        looped = false,
        speed = 1.2
    })

    if v50 then
        local v51 = false
        local connection = RunService.Heartbeat:Connect(function() -- line: 416
            -- upvalues: circleParent (copy), clone (copy), v50 (copy), v51 (ref)
            if not (v50.TimePosition > 0.1) or v51 then
                return
            end

            local Position = circleParent:GetPivot().Position

            clone:PivotTo((CFrame.new(Position - Vector3.new(0, 0, 0))))
            v51 = true
        end)

        v50.Stopped:Connect(function() -- line: 425
            -- upvalues: clone (copy), connection (copy)
            connection:Disconnect()
            clone:Destroy()
        end)
    end

    task.delay(2, function() -- line: 430
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local v53 = not not HalloweenUpgradeUtil:isActive(p19, HalloweenUpgradeType.KAIDA_UNIQUE_FIRE)

    if circleParent.Pivot.ParticleCircle then
        local t5 = {
            circleParent.Pivot.ParticleCircle.Fire1,
            circleParent.Pivot.ParticleCircle.Fire2,
            circleParent.Pivot.ParticleCircle.Fire3
        }

        local function v54(p22) -- line: 440
            p22.Enabled = true
        end

        for v55, v56 in t5 do
            local _ = v55 - 1

            v56.Enabled = true
        end

        if not v53 then
            task.delay(0.3, function() -- line: 448
                -- upvalues: t5 (copy)
                local function v57(p23) -- line: 449
                    p23.Enabled = false
                end

                for v58, v59 in t5 do
                    local _ = v58 - 1

                    v59.Enabled = false
                end
            end)
        end
    end

    task.wait(2.2)

    if v53 then
        task.spawn(function() -- line: 464
            -- upvalues: v46 (copy), circleParent (copy), MathExtras (copy), RunService (copy), TweenService (copy), HalloweenBalanceConfig (copy)
            local v60 = Color3.fromRGB(117, 20, 23)
            local PortalRing1 = circleParent.Pivot.PortalBottom:FindFirstChild("PortalRing1")

            if PortalRing1 ~= nil then
                PortalRing1 = PortalRing1:FindFirstChild("UI")

                if PortalRing1 ~= nil then
                    PortalRing1 = PortalRing1:FindFirstChild("Logo")
                end
            end

            TweenService:Create(PortalRing1, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local UI = circleParent.Pivot.PortalBottom:FindFirstChild("UI")

            if UI ~= nil then
                UI = UI:FindFirstChild("Logo")
            end

            TweenService:Create(UI, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local PortalWhite = circleParent.Pivot.PortalTop:FindFirstChild("PortalWhite")

            if PortalWhite ~= nil then
                PortalWhite = PortalWhite:FindFirstChild("UI")

                if PortalWhite ~= nil then
                    PortalWhite = PortalWhite:FindFirstChild("Logo")
                end
            end

            TweenService:Create(PortalWhite, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local UI2 = circleParent.Pivot.PortalTop:FindFirstChild("UI")

            if UI2 ~= nil then
                UI2 = UI2:FindFirstChild("Logo")
            end

            TweenService:Create(UI2, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local UI3 = circleParent.Pivot.Ring1:FindFirstChild("UI")

            if UI3 ~= nil then
                UI3 = UI3:FindFirstChild("Logo")
            end

            TweenService:Create(UI3, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local UI4 = circleParent.Pivot.Ring2:FindFirstChild("UI")

            if UI4 ~= nil then
                UI4 = UI4:FindFirstChild("Logo")
            end

            TweenService:Create(UI4, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()

            local UI5 = circleParent.Pivot.Ring3:FindFirstChild("UI")

            if UI5 ~= nil then
                UI5 = UI5:FindFirstChild("Logo")
            end

            TweenService:Create(UI5, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                ImageColor3 = v60
            }):Play()
            task.wait(HalloweenBalanceConfig.KAIDA_UNIQUE_FIRE_DURATION)

            if v46 and v46.circleParent then
                local Scale = v46.circleParent:GetScale()
                local n2 = 0
                local connection

                connection = RunService.Heartbeat:Connect(function(p24) -- line: 539
                    -- upvalues: Scale (copy), n2 (ref), connection (ref), v46 (copy), circleParent (copy), MathExtras (copy)
                    n2 += p24

                    local v62 = math.clamp(n2 / 0.75, 0, 1)
                    local v63 = MathExtras:lerp(Scale, 0.01, v62)

                    if v46 ~= nil then
                        v46.circleParent:ScaleTo(v63)
                    end

                    if not (v62 >= 1) then
                        return
                    end

                    connection:Disconnect()

                    if v46 ~= nil then
                        v46.castingMaid:DoCleaning()
                    end

                    if v46 ~= nil then
                        v46.summonMaid:DoCleaning()
                    end

                    circleParent:Destroy()
                end)
            end
        end)
    elseif v46.circleParent then
        local Scale = v46.circleParent:GetScale()
        local n3 = 0
        local connection

        connection = RunService.Heartbeat:Connect(function(p25) -- line: 570
            -- upvalues: v46 (copy), circleParent (copy), Scale (copy), n3 (ref), connection (ref), MathExtras (copy)
            n3 += p25

            local v65 = math.clamp(n3 / 0.75, 0, 1)
            local v66 = MathExtras:lerp(Scale, 0.01, v65)

            if v46 ~= nil then
                v46.circleParent:ScaleTo(v66)
            end

            if not (v65 >= 1) then
                return
            end

            connection:Disconnect()

            if v46 ~= nil then
                v46.castingMaid:DoCleaning()
            end

            if v46 ~= nil then
                v46.summonMaid:DoCleaning()
            end

            circleParent:Destroy()
        end)
    end

    p18.playerCastingDataMap[p19] = nil
end

function self.enableStartChargingAbility(p26) -- line: 598
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    if p26.abilityRef ~= nil then
        p26.abilityRef.Destroy()
    end

    task.defer(function() -- line: 602
        -- upvalues: p26 (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy)
        local v67 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_START_CHARGING = AbilityId.SUMMONER_START_CHARGING
        local t6 = {}

        for v68, v69 in AbilityMeta[AbilityId.SUMMONER_ACTIVATE_INDICATOR].triggerConfig do
            t6[v68] = v69
        end

        v67:enableAbility(SUMMONER_START_CHARGING, t6):andThen(function(p27) -- line: 610
            -- upvalues: p26 (copy)
            p26.abilityRef = p27
        end)
    end)
end

function self.enableFinishChargingAbility(p28) -- line: 616
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    if p28.abilityRef ~= nil then
        p28.abilityRef.Destroy()
    end

    task.defer(function() -- line: 620
        -- upvalues: p28 (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy)
        local v70 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SUMMONER_FINISH_CHARGING = AbilityId.SUMMONER_FINISH_CHARGING
        local t7 = {}

        for v71, v72 in AbilityMeta[AbilityId.SUMMONER_FINISH_CHARGING].triggerConfig do
            t7[v71] = v72
        end

        v70:enableAbility(SUMMONER_FINISH_CHARGING, t7):andThen(function(p29) -- line: 628
            -- upvalues: p28 (copy)
            p28.abilityRef = p29
        end)
    end)
end

function self.isPlayerCastingSpell(p30, p31) -- line: 634
    local v73 = p30.playerCastingDataMap[p31]

    return v73 ~= nil and not v73.finishedCasting
end

function self.cancelSummon(p32, p33) -- line: 646
    -- upvalues: Players (copy), BedwarsKit (copy), isUsingKit (copy)
    if not isUsingKit(p33, BedwarsKit.SUMMONER) then
        return nil
    end

    local v74 = p32.playerCastingDataMap[p33]

    if v74 then
        v74.castingMaid:DoCleaning()
        p32.playerCastingDataMap[p33] = nil
    end

    if p33 == Players.LocalPlayer then
        p32.localChargingMaid:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
